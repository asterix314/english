// progress report 页面的读取与提交脚本。
//
// 报告页是老 ASP：POST 到同一个 URL，字段名是固定的一长串。
// 关键是别漏字段——站点对必填项有 data-val-required，漏了会被服务端退回或存成空值。
import { CONSULTANT_SYSTEM } from './moli.js'

// 注意：conSn 是站点自己的编码串（形如 zMzEzMjRDZxMDN=c），里面的 "=" 必须原样保留。
// 用 URLSearchParams 会把 "=" 转成 %3D，服务端就不认这个 conSn 了 —— 手工拼字符串。
export function reportUrl(sessionSn, opts = {}) {
  const parts = [
    `sessionSn=${encodeURIComponent(String(sessionSn))}`,
    `isJr=${opts.isJr === true ? 'true' : 'false'}`,
    `conSn=${String(opts.conSn || '')}`,
    `sessionKind=${encodeURIComponent(String(opts.sessionKind || '45-min Regular Class'))}`,
    `isReEnter=false`,
    `subject=${encodeURIComponent(String(opts.subject || '1001'))}`,
  ]
  return `${CONSULTANT_SYSTEM}/Report/ProgressReport?${parts.join('&')}`
}

// 读表单：把现有值抽出来，供「先看再改」用。
// 用 DOMParser 而不是正则：站点 HTML 里有畸形属性（=check），正则容易被转义层级坑到。
export function readScript(url) {
  return `(async () => {
  try {
    const r = await fetch(${JSON.stringify(url)}, { credentials: 'include' })
    const html = await r.text()
    const doc = new DOMParser().parseFromString(html, 'text/html')

    const val = (name) => {
      const el = doc.querySelector('[name="' + name + '"]')
      return el ? (el.getAttribute('value') || '') : ''
    }
    const area = (name) => {
      const el = doc.querySelector('textarea[name="' + name + '"]')
      return el ? (el.textContent || '') : ''
    }
    // 站点用畸形属性 =check；DOMParser 会把它当成无效属性丢掉，
    // 所以要在原始 HTML 里按 name+value 定位，再看紧跟着的那段有没有 check
    const checked = (prefix) => {
      const re = new RegExp('name="' + prefix + '_[0-9]+"[^>]*value="([0-9])"[^>]*check', 'i')
      const m = html.match(re)
      return m ? m[1] : ''
    }

    // 从字段名里抽 clientSn（形如 Participation_700004170）
    const m = html.match(/name="[A-Za-z]+_(\\d{5,})"/)
    const clientSn = m ? m[1] : ''

    return JSON.stringify({
      ok: true,
      clientSn: clientSn,
      material: {
        length: val('RadioMaterialLength'),
        purpose: val('RadioMaterialPurpose'),
        usability: val('RadioMaterialUsability'),
        containsError: val('ContainsError'),
        comments: area('MaterialComments'),
      },
      client: {
        participation: checked('Participation'),
        pronunciation: checked('Pronunciation'),
        comprehension: checked('Comprehension'),
        creativity: checked('Creativity'),
        fluency: checked('Fluency'),
        presenceStatus: checked('PresenceStatus'),
        comments: area('ProgressReportClientInfoList[0].Comments'),
        suggestion: area('ProgressReportClientInfoList[0].Suggestion'),
      },
    })
  } catch (e) {
    return JSON.stringify({ ok: false, error: String((e && e.message) || e) })
  }
})()`
}

// 提交：先把表单所有字段读出来（保留隐藏字段的原值），再覆盖要改的，最后 POST。
// 这样不用猜站点要哪些隐藏字段，也避免漏字段。
export function submitScript(url, payload) {
  return `(async () => {
  try {
    const pageUrl = ${JSON.stringify(url)}
    const patch = ${JSON.stringify(payload)}

    // 1. 取原始表单，保留所有隐藏字段
    const r0 = await fetch(pageUrl, { credentials: 'include' })
    const html = await r0.text()
    const doc = new DOMParser().parseFromString(html, 'text/html')
    const form = doc.querySelector('form')
    if (!form) return JSON.stringify({ ok: false, error: '报告页里没有 form' })

    // 2. 读出所有控件当前值
    const body = new URLSearchParams()
    for (const el of form.querySelectorAll('input, select, textarea')) {
      if (!el.name) continue
      const tag = el.tagName.toLowerCase()
      const type = (el.getAttribute('type') || '').toLowerCase()
      if (tag === 'textarea') { body.append(el.name, el.value || ''); continue }
      if (tag === 'select') {
        const opt = el.querySelector('option[selected]') || el.querySelector('option')
        if (opt) body.append(el.name, opt.getAttribute('value') ?? opt.textContent ?? '')
        continue
      }
      if (type === 'radio' || type === 'checkbox') {
        if (el.hasAttribute('checked')) body.append(el.name, el.value ?? 'on')
        continue
      }
      if (type === 'submit' || type === 'button' || type === 'reset') continue
      body.append(el.name, el.value ?? '')
    }

    // 3. 覆盖要改的字段（先删同名，再追加）
    const set = (name, value) => {
      body.delete(name)
      if (value !== undefined && value !== null) body.append(name, String(value))
    }
    // 页面里每个评分字段有两套名字：Participation_<clientSn>（带 checked 的真字段）
    // 和 ProgressReportClientInfoList[0].Participation（隐藏副本）。只写后者不生效，
    // 两套同时存在还可能冲突，所以写入时把「另一种命名」删掉。
    const altName = (name) => {
      const m = name.match(/^(.+)_(\\d{5,})$/)
      if (m) return 'ProgressReportClientInfoList[0].' + m[1]
      const m2 = name.match(/^ProgressReportClientInfoList\\[0\\]\\.(.+)$/)
      if (m2) return m2[1] + '_' + (patch.__clientSn || '')
      return null
    }
    for (const [name, value] of Object.entries(patch)) {
      if (name === '__clientSn') continue
      set(name, value)
      const alt = altName(name)
      if (alt) body.delete(alt)
    }

    // 4. 提交
    const res = await fetch(${JSON.stringify(url)}, {
      method: 'POST',
      credentials: 'include',
      headers: { 'content-type': 'application/x-www-form-urlencoded' },
      body: body.toString(),
      redirect: 'follow',
    })
    const text = await res.text()
    const ok = res.ok && !/login\\.html/i.test(text)
    return JSON.stringify({
      ok,
      status: res.status,
      finalUrl: res.url,
      // 回包通常是重定向后的页面；给一小段判断是否真的成功
      snippet: text.slice(0, 400),
      submittedFields: Object.keys(patch),
    })
  } catch (e) {
    return JSON.stringify({ ok: false, error: String((e && e.message) || e) })
  }
})()`
}
