// 登录相关的页面脚本。
//
// 安全约束（写这个文件时最容易踩的坑，改之前先读一遍）：
// 1. 凭据只能经由 stdin 喂给 `moli fetch --eval-file -`，绝不能拼进命令行参数 —— 参数在 `ps` 里可见。
// 2. 脚本正文里内联凭据是刻意的：moli 进程退出后这段内存即释放，不落盘。
// 3. 返回值和任何 note 里都不能出现密码（本文件只回传 errorCode / 状态，不回传表单值）。
import { CONSULTANT_API_ROOT, API_SALT } from './moli.js'

// 填表脚本。
// 站点表单是 Vue 的，v-model 只认原生 setter + input/change 事件；直接赋 .value 不会同步到组件状态。
// 字段按 type / placeholder 找，不按下标硬编码 —— 登录页改版加了字段也不会错位。
//
// 登录走站点自己的 /api/login，而不是点按钮：
// 点按钮会触发站点后续跳转（redirectUrl），把求值上下文弄丢，反而拿不到结果；
// 直接打接口能拿到结构化 errorCode，失败原因更清楚。
export function buildLoginScript(email, password) {
  // JSON.stringify 负责转义引号/反斜杠/换行，凭据里出现怪字符也不会破坏脚本
  return `(async () => {
  const EMAIL = ${JSON.stringify(email)}
  const PASSWORD = ${JSON.stringify(password)}
  const out = { stage: 'start', token: '', errorCode: null, errorMsg: '', codeRequired: false, note: '' }

  const nativeValueSetter = (el, value) => {
    const proto = el instanceof HTMLTextAreaElement ? HTMLTextAreaElement.prototype : HTMLInputElement.prototype
    const setter = Object.getOwnPropertyDescriptor(proto, 'value').set
    setter.call(el, value)
    el.dispatchEvent(new Event('input', { bubbles: true }))
    el.dispatchEvent(new Event('change', { bubbles: true }))
  }

  // 按语义找输入框，不按下标
  const inputs = Array.from(document.querySelectorAll('input'))
  const emailEl = inputs.find((el) => {
    if (el.type === 'checkbox' || el.type === 'radio') return false
    const hint = ((el.getAttribute('placeholder') || '') + ' ' + (el.name || '') + ' ' + (el.id || '') + ' ' + (el.autocomplete || '')).toLowerCase()
    return el.type === 'email' || el.autocomplete === 'username' || hint.includes('email') || hint.includes('account') || hint.includes('mail')
  })
  const passwordEl = inputs.find((el) => el.type === 'password')
  if (!emailEl || !passwordEl) {
    out.stage = 'no-form'
    out.note = '登录页上找不到邮箱或密码输入框'
    return out
  }
  out.stage = 'form-found'

  // 勾选条款复选框（站点没勾时 Login 按钮是 disabled 的）
  const agree = inputs.find((el) => el.type === 'checkbox')
  if (agree && !agree.checked) {
    agree.click()
    if (!agree.checked) {
      // click 被拦时退回原生 checked setter + 事件
      try {
        Object.getOwnPropertyDescriptor(HTMLInputElement.prototype, 'checked').set.call(agree, true)
        agree.dispatchEvent(new Event('click', { bubbles: true }))
        agree.dispatchEvent(new Event('change', { bubbles: true }))
      } catch (e) {}
    }
  }

  nativeValueSetter(emailEl, EMAIL)
  nativeValueSetter(passwordEl, PASSWORD)
  out.stage = 'filled'

  // 给 Vue 一个 tick 把 v-model 同步进 formData
  await new Promise((resolve) => setTimeout(resolve, 250))

  try {
    const res = await fetch(${JSON.stringify(CONSULTANT_API_ROOT + '/api/login')}, {
      method: 'POST',
      credentials: 'include',
      headers: { 'content-type': 'application/json' },
      body: JSON.stringify({ email: EMAIL, password: PASSWORD, site: 'portal', token: ${JSON.stringify(API_SALT)} }),
    })
    const text = await res.text()
    let json = null
    try { json = JSON.parse(text) } catch (e) {}
    out.stage = 'posted'
    out.httpStatus = res.status
    if (!json || !json.data) {
      out.stage = 'bad-response'
      out.note = '登录接口没有返回预期结构（前 120 字：' + text.slice(0, 120) + '）'
      return out
    }
    const data = json.data
    out.errorCode = typeof data.errorCode === 'number' ? data.errorCode : null
    out.errorMsg = typeof data.errorMsg === 'string' ? data.errorMsg : ''
    if (out.errorCode === 0 && data.sessionToken) {
      out.token = String(data.sessionToken)
      out.stage = 'token'
    } else if (out.errorCode === 6) {
      out.codeRequired = true
      out.stage = 'captcha'
    } else {
      out.stage = 'rejected'
    }
    return out
  } catch (e) {
    out.stage = 'network'
    out.note = String((e && e.message) || e)
    return out
  }
})()`
}

// 把 token 同时写进 cookie 和 localStorage。
//
// 为什么要 cookie：moli 的 profile 只跨进程持久化 cookie，localStorage 不持久化
// （实测：写 localStorage，下一次独立 moli fetch 读回 null）。
// 为什么要 localStorage：站点自己的脚本从 localStorage 读 sessionToken 再塞进请求头，
// 少了它页面内的接口调用会失败。两边都要。
export function buildPersistScript(token) {
  return `(() => {
  const token = ${JSON.stringify(token)}
  const out = { ok: false, cookie: false, storage: false, readBack: '' }
  try {
    document.cookie = 'sessionToken=' + encodeURIComponent(token) + '; path=/; max-age=' + (60 * 60 * 24 * 30) + '; SameSite=Lax'
    out.cookie = String(document.cookie || '').includes('sessionToken=')
  } catch (e) {}
  try {
    localStorage.setItem('sessionToken', token)
    out.storage = localStorage.getItem('sessionToken') === token
  } catch (e) {}
  try {
    const hit = String(document.cookie || '').split(';').map((s) => s.trim()).find((s) => s.startsWith('sessionToken='))
    if (hit) out.readBack = decodeURIComponent(hit.slice('sessionToken='.length))
  } catch (e) {}
  out.ok = out.cookie
  return out
})()`
}
