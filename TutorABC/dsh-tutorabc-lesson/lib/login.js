// tutorabc_login：用环境变量里的凭据登录一次，把 sessionToken 写进 moli profile 的 cookie。
//
// 设计要点（都是实测结论，不要"优化"掉）：
// - 凭据只从 TUTORABC_EMAIL / TUTORABC_PASSWORD 读，不作为工具参数，不进对话。
// - 脚本经 stdin 喂给 `moli fetch --eval-file -`，凭据不落盘、不进 argv（argv 在 ps 里可见）。
// - 登录态存 cookie 而不是 localStorage：moli profile 只跨进程持久化 cookie。
// - 密码永不出现在 note / 返回值 / 日志里，失败只描述状态。
import { resolveMoli, resolveProfileDir, runEval, LOGIN_PAGE, SESSION_PAGE, SCHEDULE_PATH, API_ROOT, API_SALT } from './moli.js'
import { buildLoginScript, buildPersistScript } from './loginscript.js'
import { parseJson } from './pagestate.js'
import { classifyApi } from './upcoming.js'

const text = (value) => [{ type: 'text', text: value }]

const MISSING_ENV = '未设置 TUTORABC_EMAIL / TUTORABC_PASSWORD 环境变量'

// 只报告「设了没有」，绝不回显值，连遮蔽都不做
function readCredentials() {
  const email = (process.env.TUTORABC_EMAIL || '').trim()
  const password = process.env.TUTORABC_PASSWORD || ''
  return { email, password, present: email !== '' && password !== '' }
}

// 复用 upcoming 那套判断：打一次接口，看是不是 10502（登录过期）
async function probeLogin(moliPath) {
  const script = `(async () => {
  const out = { token: '', api: null, error: '' }
  try { out.token = localStorage.getItem('sessionToken') || '' } catch (e) { out.error = 'localStorage 不可读' }
  if (!out.token) {
    try {
      const hit = String(document.cookie || '').split(';').map((s) => s.trim()).find((s) => s.startsWith('sessionToken='))
      if (hit) out.token = decodeURIComponent(hit.slice('sessionToken='.length))
    } catch (e) {}
  }
  if (!out.token) return out
  try {
    // 用课表接口验证登录态：它确实需要鉴权，成功回包带 data 数组
    const pad = (n) => String(n).padStart(2, '0')
    const d = new Date()
    const ymd = d.getFullYear() + '/' + pad(d.getMonth() + 1) + '/' + pad(d.getDate())
    const res = await fetch(${JSON.stringify(API_ROOT + SCHEDULE_PATH)}, {
      method: 'POST', credentials: 'include',
      headers: { 'content-type': 'application/json', 'x-con-session-token': out.token },
      body: JSON.stringify({ queryDate: ymd + ' 00:00:00', token: ${JSON.stringify(API_SALT)} }),
    })
    out.api = { status: res.status, body: (await res.text()).slice(0, 200000) }
  } catch (e) { out.error = String((e && e.message) || e) }
  return out
})()`
  const result = await runEval(moliPath, script, { disablePageJs: true, wait: 'domcontentloaded', delayMs: 400 })
  if (!result.ok) return { ok: false, note: result.error, stderr: result.stderr }
  const page = parseJson(result.stdout)
  if (page === null) return { ok: false, note: 'moli 返回的不是 JSON，课表页可能没加载成功' }
  const token = typeof page.token === 'string' ? page.token : ''
  if (token === '') return { ok: false, note: 'profile 里没有 sessionToken' }
  if (!page.api) return { ok: false, note: '页面里没能发出课表请求' }
  const classified = classifyApi(page.api.status, page.api.body)
  if (classified.reason === 'login_required') return { ok: false, note: `登录态失效：${classified.detail}` }
  if (classified.ok) return { ok: true, note: '' }
  return { ok: false, note: `登录态存疑：${classified.detail}` }
}

// 登录态约 1 小时过期。但探测一次要跑一整次 moli fetch（约 16 秒），
// 而页面每次刷新都会调 ensureLogin —— 不缓存的话每个接口都白白多花一次探测。
// 探测成功后缓存一段时间：远短于 token 的 1 小时寿命，token 真过期了最多晚这么久才发现。
const PROBE_TTL_MS = 5 * 60 * 1000
let lastGoodProbe = 0

// 站点登录接口会限频/要求验证码（errorCode 6 验证码、errorCode 9 尝试过于频繁）。
// 撞到之后短时间内不要再自动重试——反复试只会让锁定更久，甚至直接把账号锁死。
// 冷却期只对「自动续期」生效；用户显式调用 tutorabc_login 仍会尝试（那是有意的动作）。
const LOGIN_COOLDOWN_MS = 10 * 60 * 1000
let loginBlockedUntil = 0
let loginBlockedReason = ''

function setLoginBlocked(reason) {
  loginBlockedUntil = Date.now() + LOGIN_COOLDOWN_MS
  loginBlockedReason = reason
}

// 保证登录有效：先探测，过期就用环境变量凭据重新登录一次。
// 供需要登录态的工具（tutorabc_upcoming / material / report / 页面接口）在调用前统一调用，
// 这样登录态约 1 小时过期时能自动续期，而不是每次都要用户手动跑 tutorabc_login。
// 返回 { ok, note }：ok=false 表示探测失败且自动登录也没成功（缺凭据/验证码/站点改版等）。
export async function ensureLogin(moliPath, { force = false } = {}) {
  // 最近探测成功过就直接放行，省掉一次完整 moli 往返
  if (!force && Date.now() - lastGoodProbe < PROBE_TTL_MS) {
    return { ok: true, note: '', method: 'cached' }
  }

  // 登录被站点限频/要求验证码后，冷却期内别再自动重试（会加重锁定）
  if (!force && Date.now() < loginBlockedUntil) {
    return { ok: false, method: 'fresh', note: loginBlockedReason }
  }

  const probe = await probeLogin(moliPath)
  if (probe.ok) {
    lastGoodProbe = Date.now()
    return { ok: true, note: '', method: 'reused' }
  }

  const creds = readCredentials()
  if (!creds.present) {
    return {
      ok: false,
      method: 'fresh',
      note: `${MISSING_ENV}（当前登录态已失效，自动续期需要这两个环境变量）。`,
    }
  }

  const login = await performLogin(moliPath, creds)
  if (!login.ok) return { ok: false, method: 'fresh', note: login.note }
  lastGoodProbe = Date.now()
  return { ok: true, method: 'fresh', note: '登录态已过期，已用环境变量凭据自动续期。' }
}

const PARAMS = {
  type: 'object',
  additionalProperties: false,
  properties: {
    force: {
      type: 'boolean',
      default: false,
      description: 'true 时即使现有登录态仍有效也重新登录一次；默认复用有效登录态。',
    },
  },
}

export const loginTool = {
  name: 'tutorabc_login',
  description:
    '用环境变量 TUTORABC_EMAIL / TUTORABC_PASSWORD 里的凭据登录 TutorABC 讲师后台，把 sessionToken 存进本机 moli profile 的 cookie，供 tutorabc_upcoming 复用。已有有效登录态时直接复用、不重复登录（force: true 可强制重登）。凭据不经过对话，密码不会出现在任何输出里；需要验证码时会要求用户手动登录。',
  parameters: PARAMS,
  timeoutMs: 180_000,
  output: {
    schema: {
      type: 'object',
      additionalProperties: false,
      required: ['ok', 'method'],
      properties: {
        ok: { type: 'boolean' },
        method: { type: 'string', enum: ['reused', 'fresh'] },
        note: { type: 'string' },
      },
    },
    render: (_args, value) => text(renderText(value)),
  },

  async execute(args) {
    const force = args?.force === true

    const creds = readCredentials()
    // 凭据缺失时连 profile 都不碰：直接说清楚缺什么（只说缺，不说值）
    if (!creds.present) return { ok: false, method: 'fresh', note: MISSING_ENV }

    const moliPath = await resolveMoli()
    if (moliPath === null) {
      return {
        ok: false,
        method: 'fresh',
        note:
          '找不到 moli（headless 浏览器 CLI）。装好后重试：默认位置 ~/.local/bin/moli 或 ~/work/TutorABC/bin/moli；' +
          '也可以用环境变量 TUTORABC_MOLI=/绝对路径/moli 指定。',
      }
    }

    // 1. 先看现有登录态还能不能用
    if (!force) {
      const probe = await probeLogin(moliPath)
      if (probe.ok) return { ok: true, method: 'reused', note: '现有登录态仍然有效，没有重新登录。' }
    }

    // 2. 真正登录（填表 → 拿 token → 写 profile → 验证）
    const login = await performLogin(moliPath, creds)
    if (!login.ok) return { ok: false, method: 'fresh', note: login.note }
    return { ok: true, method: 'fresh', note: login.note }
  },
}

// 真正执行一次登录（填表 → 拿 token → 写 profile → 立即验证）。
// 供 loginTool 与 ensureLogin 复用。返回 { ok, note }。
async function performLogin(moliPath, creds) {
  // 打开登录页，注入填表脚本（凭据经 stdin，不落盘、不进 argv）
  const loginScript = buildLoginScript(creds.email, creds.password)
  const login = await runEval(moliPath, loginScript, {
    // 登录页要跑站点自己的 Vue，才能把 v-model 接上；所以这里不能 --disable-js
    disablePageJs: false,
    wait: 'domstable',
    delayMs: 2000,
    page: LOGIN_PAGE,
    timeoutMs: 120_000,
  })
  if (!login.ok) {
    return {
      ok: false,
      note: `打开登录页失败：${login.error}${login.stderr ? `（moli stderr 末尾：${redact(login.stderr, creds)}）` : ''}`,
    }
  }

  const result = parseJson(login.stdout)
  if (result === null) {
    return { ok: false, note: '登录页没有返回可解析的结果，页面结构可能变了。' }
  }

  if (result.stage === 'no-form') {
    return { ok: false, note: '登录页上找不到邮箱或密码输入框，页面可能改版了。' }
  }
  if (result.stage === 'network') {
    return { ok: false, note: `登录请求发不出去：${redact(result.note, creds)}` }
  }
  if (result.stage === 'bad-response') {
    return { ok: false, note: redact(result.note, creds) }
  }
  if (result.codeRequired || result.stage === 'captcha' || result.errorCode === 6) {
    const reason = '本次登录需要验证码，自动登录无法完成。请在浏览器里手动登录一次（把 cookie/token 导入 profile），或稍后再试。'
    setLoginBlocked(reason)
    return { ok: false, note: reason }
  }
  if (result.errorCode === 9) {
    const reason =
      '站点暂时限制了登录：尝试过于频繁，触发了验证码风控。' +
      '请等 15~30 分钟再试，或在你自己的浏览器里手动登录一次后导入 cookie/token。'
    setLoginBlocked(reason)
    return { ok: false, note: reason }
  }
  if (result.stage === 'rejected') {
    return { ok: false, note: describeRejection(result.errorCode, result.errorMsg) }
  }
  if (result.stage !== 'token' || !result.token) {
    return { ok: false, note: '登录没有拿到 sessionToken，但也没报告明确原因。' }
  }

  // 把 token 写进 cookie（跨进程持久化靠它）和 localStorage（站点自己要用）
  const persist = await runEval(moliPath, buildPersistScript(result.token), {
    disablePageJs: true,
    wait: 'domcontentloaded',
    delayMs: 300,
    page: SESSION_PAGE,
    timeoutMs: 90_000,
  })
  if (!persist.ok) {
    return {
      ok: false,
      note: `登录成功但写入 profile 失败：${persist.error}${persist.stderr ? `（moli stderr 末尾：${redact(persist.stderr, creds)}）` : ''}`,
    }
  }
  const persisted = parseJson(persist.stdout)
  if (persisted === null || persisted.ok !== true) {
    return {
      ok: false,
      note: '登录成功，但 sessionToken 没能写进 profile 的 cookie（站点可能改了 cookie 策略）。',
    }
  }

  // 立刻验一次：真能读课表才算登录成功
  const verify = await probeLogin(moliPath)
  if (!verify.ok) {
    return {
      ok: false,
      note:
        `登录已提交、token 也已写入 profile，但紧接着的课表请求仍然失败（${verify.note}）。` +
        '这通常是站点的设备验证（devicecheck）风控：换设备登录会被拦。' +
        '可以稍后重试一次，或在你自己的浏览器里登录一次后导入 cookie。',
    }
  }

  return {
    ok: true,
    note: `已登录并把 sessionToken 写入 profile（cookie + localStorage），课表接口验证通过。profile：${resolveProfileDir()}`,
  }
}

// 失败原因只说状态，不回显任何凭据
function describeRejection(errorCode, errorMsg) {
  const msg = typeof errorMsg === 'string' ? errorMsg.trim() : ''
  const known = {
    1: '账号不存在',
    2: '密码错误',
    3: '缺少必填参数',
    6: '需要验证码',
    9: '登录尝试过于频繁',
  }
  const label = Number.isFinite(errorCode) && known[errorCode] ? known[errorCode] : ''
  const detail = [label, msg].filter((part) => part !== '').join('：')
  const suffix = Number.isFinite(errorCode) ? `（errorCode ${errorCode}）` : ''
  if (detail === '') return `登录被拒绝，站点没有给出原因${suffix}。`
  return `登录被拒绝：${detail}${suffix}`
}

// 兜底：万一 moli 的 stderr 里带出了凭据（不该发生），替换掉再返回
function redact(value, creds) {
  let out = String(value == null ? '' : value)
  for (const secret of [creds?.password, creds?.email]) {
    if (typeof secret === 'string' && secret.length >= 4) out = out.split(secret).join('***')
  }
  return out
}

function renderText(value) {
  const head = value.method === 'reused' ? '已复用现有登录态。' : value.ok ? '已重新登录。' : '登录没有成功。'
  return value.note ? `${head}\n${value.note}` : head
}
