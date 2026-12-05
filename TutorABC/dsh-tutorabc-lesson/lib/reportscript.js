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
    // 站点把被选中的 radio/checkbox 写成 checked="checked"（HTML 实体转义成 &quot;），
    // 同时每个 input 还带一个畸形属性 =check（无效属性）。
    // 早先的正则 'value="x"[^>]*check' 会把「上一个 input 的 =check」当成选中标记，
    // 导致总是读到每组的第一个值（评分全变成 5）——这是报告页数据错误的根因。
    // 正确做法：逐个 input 标签看它自己的属性里有没有 checked=。
    const isCheckedTag = (tag) => /checked\s*=/i.test(tag)
    // 在一组同名 radio 里找被选中的那个，返回它的 value（没有就返回空串）
    const checkedFor = (prefix, sn) => {
      const name = prefix + '_' + (sn || '[0-9]+')
      // 精确匹配某个 name 的所有 input 标签
      const re = new RegExp('<input[^>]*name="' + name + '"[^>]*>', 'gi')
      for (const m of html.matchAll(re)) {
        if (!isCheckedTag(m[0])) continue
        const v = m[0].match(/value="([^"]*)"/i)
        if (v) return v[1]
      }
      return ''
    }
    const checked = (prefix) => checkedFor(prefix, null)

    // 不带 clientSn 后缀的 radio 组（课件评分 RadioMaterialLength 等）：
    // 同样不能直接取第一个 input 的 value —— 那永远是 "5"，而站点选中可能是 4。
    const checkedPlain = (name) => {
      const re = new RegExp('<input[^>]*name="' + name + '"[^>]*>', 'gi')
      for (const m of html.matchAll(re)) {
        if (!isCheckedTag(m[0])) continue
        const v = m[0].match(/value="([^"]*)"/i)
        if (v) return v[1]
      }
      return ''
    }

    // 一节课可能有多位学生，站点用 ProgressReportClientInfoList[i] 一人一块。
    // 逐块读出来，每块带上自己的 clientSn。
    const idxs = [...new Set([...html.matchAll(/ProgressReportClientInfoList\\[(\\d+)\\]\\.ClientSn/g)].map(m => Number(m[1])))]
      .sort((a, b) => a - b)
    const clients = []
    for (const i of idxs) {
      const cs = val('ProgressReportClientInfoList[' + i + '].ClientSn')
      // 学生显示名在 <label for="ProgressReportClientInfoList_N__ClientName"> 里
      const nameEl = doc.querySelector('[for="ProgressReportClientInfoList_' + i + '__ClientName"]')
      const name = nameEl ? String(nameEl.textContent || '').trim() : ''
      // 等级同理：<label for="ProgressReportClientInfoList_N__Level">
      const lvlEl = doc.querySelector('[for="ProgressReportClientInfoList_' + i + '__Level"]')
      const level = lvlEl ? String(lvlEl.textContent || '').trim() : ''
      // SuggestionTag 是复选框，值是英文文案（不是数字编码）。
      // 同样只能逐标签判断 checked，不能用 [^>]*check 那种跨标签正则。
      const tagName = 'SuggestionTag_' + (cs || '[0-9]+')
      const tagInputRe = new RegExp('<input[^>]*name="' + tagName + '"[^>]*>', 'gi')
      const tags = []
      for (const m of html.matchAll(tagInputRe)) {
        if (!isCheckedTag(m[0])) continue
        const v = m[0].match(/value="([^"]*)"/i)
        if (v) tags.push(v[1])
      }
      clients.push({
        index: i,
        clientSn: cs,
        name,
        level,
        participation: checkedFor('Participation', cs),
        pronunciation: checkedFor('Pronunciation', cs),
        comprehension: checkedFor('Comprehension', cs),
        creativity: checkedFor('Creativity', cs),
        fluency: checkedFor('Fluency', cs),
        presenceStatus: checkedFor('PresenceStatus', cs),
        hasTechnicalProblem: checkedFor('HasTechnicalProblem', cs),
        suggestionTags: tags,
        comments: area('ProgressReportClientInfoList[' + i + '].Comments'),
        suggestion: area('ProgressReportClientInfoList[' + i + '].Suggestion'),
      })
    }

    // ---- Learning Goals（学习目标）----
    // 这一块不在静态 HTML 里：站点用 JS 调 mobileclt 的 getScoreRecord 拿到
    // pointList（每题 id/name 和已评分数 grade），再动态生成 <id>_<clientSn> 的 radio。
    // 我们不跑页面 JS（--disable-js），所以要自己调一次这个接口补上。
    // 注意：该接口返回 Access-Control-Allow-Origin: *，带 credentials 会被 CORS 拒绝，
    // 所以必须不带 credentials 调用。
    const conSn = val('ConsultantSn')
    const sessionSnVal = val('SessionSn')
    let goalsError = ''
    try {
      const payload = clients
        .filter((c) => c.clientSn)
        .map((c) => ({ conSn, sessionSn: sessionSnVal, clientsn: c.clientSn }))
      if (payload.length) {
        const gr = await fetch('https://mobileclt.tutorabc.com/consultant//consultantEvaluation/getScoreRecord', {
          method: 'POST',
          headers: { 'content-type': 'application/json;charset=utf-8' },
          body: JSON.stringify(payload),
        })
        const gj = await gr.json().catch(() => null)
        if (gj && gj.code === 200 && Array.isArray(gj.data)) {
          for (const objx of gj.data) {
            const target = clients.find((c) => String(c.clientSn) === String(objx.clientSn))
            if (!target) continue
            target.learningGoals = (objx.pointList || []).map((p) => ({
              id: p.id, name: p.name || '', desc: p.descp || '', grade: Number(p.grade) || 0,
            }))
          }
        } else {
          goalsError = '学习目标接口返回异常'
        }
      }
    } catch (e) {
      goalsError = String((e && e.message) || e)
    }
    // 未拿到学习目标的学生补空数组，前端保持一致
    for (const c of clients) if (!Array.isArray(c.learningGoals)) c.learningGoals = []

    // 从字段名里抽 clientSn（形如 Participation_700004170）
    const m = html.match(/name="[A-Za-z]+_(\\d{5,})"/)
    const clientSn = m ? m[1] : ''

    return JSON.stringify({
      ok: true,
      clientSn: clientSn,
      material: {
        length: checkedPlain('RadioMaterialLength'),
        purpose: checkedPlain('RadioMaterialPurpose'),
        usability: checkedPlain('RadioMaterialUsability'),
        containsError: val('ContainsError'),
        comments: area('MaterialComments'),
      },
      // 全部学生（多人一节课时有多条）
      clients,
      clientCount: clients.length,
      // 学习目标拉取失败时的原因（不影响主流程，只用于提示）
      goalsError,
      // 兼容旧字段：第一位学生
      client: clients.length ? {
        participation: clients[0].participation,
        pronunciation: clients[0].pronunciation,
        comprehension: clients[0].comprehension,
        creativity: clients[0].creativity,
        fluency: clients[0].fluency,
        presenceStatus: clients[0].presenceStatus,
        comments: clients[0].comments,
        suggestion: clients[0].suggestion,
      } : {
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
    // 值是数组时，同一个 name 要追加多次（复选框多选，如 SuggestionTag_<clientSn>）
    const set = (name, value) => {
      body.delete(name)
      if (value === undefined || value === null) return
      if (Array.isArray(value)) {
        for (const v of value) body.append(name, String(v))
        return
      }
      body.append(name, String(value))
    }
    // 页面里每个评分字段有两套名字：Participation_<clientSn>（带 checked 的真字段）
    // 和 ProgressReportClientInfoList[i].Participation（隐藏副本）。只写后者不生效，
    // 两套同时存在还可能冲突，所以写入时把「另一种命名」删掉。
    //
    // 多人一节课时每个 index 对应不同的 clientSn，所以隐藏副本的 index
    // 要按 clientSn 反查，不能一律用 0。
    // patch 里可带 __indexMap: { "<clientSn>": <index> }。
    const indexMap = patch.__indexMap || {}
    const snToIndex = (sn) => (indexMap[sn] !== undefined ? indexMap[sn] : 0)
    const altName = (name) => {
      const m = name.match(/^(.+)_(\\d{5,})$/)
      if (m) return 'ProgressReportClientInfoList[' + snToIndex(m[2]) + '].' + m[1]
      const m2 = name.match(/^ProgressReportClientInfoList\\[(\\d+)\\]\\.(.+)$/)
      if (m2) {
        // 反查该 index 的 clientSn
        for (const [sn, idx] of Object.entries(indexMap)) {
          if (Number(idx) === Number(m2[1])) return m2[2] + '_' + sn
        }
        return m2[2] + '_' + (patch.__clientSn || '')
      }
      return null
    }
    // 另一种命名如果自己也在 patch 里，就别删——否则后写的字段会把先写的同名字段抹掉。
    // 例：SuggestionTag_<clientSn>（复选框）和 List[i].SuggestionTag（隐藏副本）成对出现，
    // 互相删除会互相抵消。
    const patchNames = new Set(Object.keys(patch))
    for (const [name, value] of Object.entries(patch)) {
      if (name === '__clientSn' || name === '__indexMap') continue
      set(name, value)
      const alt = altName(name)
      if (alt && !patchNames.has(alt)) body.delete(alt)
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
