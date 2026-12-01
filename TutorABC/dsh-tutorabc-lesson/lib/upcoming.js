// 把 TutorABC 的原始数据变成工具承诺的 shape：
// { sessionSn, startTime, studentName, materialTitle, materialId }
// 站点没有公开字段文档，接口和页面数据都用同一套候选字段名归一化。

const str = (v) => (typeof v === 'string' ? v.trim() : typeof v === 'number' && Number.isFinite(v) ? String(v) : '')

function pick(raw, keys) {
  for (const key of keys) {
    const v = str(raw?.[key])
    if (v !== '') return v
  }
  return ''
}

// 「姓名列表」类字段：可能是字符串、字符串数组，或 [{ simpleName }] 这样的对象数组
function pickNames(raw, keys) {
  for (const key of keys) {
    const value = raw?.[key]
    if (typeof value === 'string' && value.trim() !== '') return value.trim()
    if (Array.isArray(value)) {
      const names = value
        .map((item) =>
          typeof item === 'string'
            ? item.trim()
            : pick(item, ['simpleName', 'studentName', 'clientName', 'name', 'fullName', 'nickName']),
        )
        .filter((name) => name !== '')
      if (names.length > 0) return names.join(' / ')
    }
  }
  return ''
}

export function normalizeSession(raw) {
  const date = pick(raw, ['displayDate', 'sessionDate'])
  const clock = pick(raw, ['displayStartTime', 'sessionStartTime'])
  const composed = date !== '' && clock !== '' ? `${date} ${clock}` : ''
  return {
    sessionSn: pick(raw, ['sessionSn', 'sessionSN', 'sessionId', 'sessionSnEncoded']),
    // 优先完整时间：displayStartDateTime 只有 "08:30"，Date.parse 出来是 NaN，
    // 会让 withinDays 的「解析不出来就保留」失效（全部留下）、排序也失效。
    startTime: pick(raw, [
      'sessionStartDateTime',
      'startTime',
      'sessionStartTime',
      'classDateTime',
      'sessionDateTime',
    ]) || composed || pick(raw, ['displayStartDateTime']),
    studentName: pickNames(raw, ['studentName', 'clientName', 'simpleName', 'studentNames', 'students', 'clients', 'clientList']),
    materialTitle: pick(raw, ['materialTitle', 'materialName', 'coursewareName', 'title']),
    materialId: pick(raw, ['materialId', 'materialSn', 'materialSN', 'materialCode', 'coursewareId']),
    // 排课行 id（不是课程 id）：sessionSn 为空时它仍然有值，排查时有用
    rowSn: pick(raw, ['sn']),
    // 平台状态码：1 In Session / 2 Done / 3 Unfilled Report / 4 Booked / 7 Scheduled
    status: pick(raw, ['sessionStatus']),
    kind: pick(raw, ['sessionKindAbbreviation']),
  }
}

// 接口回包 / Vue 组件数据里，课表数组可能在各种层级。
// 返回 { found, items }：found=false 表示回包里就是没有课表数组（成功但没有课），
// 和「结构变了但我们没认出来」是两件事，调用方要分开处理。
export function findList(payload, depth = 0) {
  if (payload === null || payload === undefined || depth > 4) return { found: false, items: [] }
  if (Array.isArray(payload)) {
    if (payload.length === 0) return { found: true, items: [] }
    const hasSession = payload.some((item) => item && typeof item === 'object' && !Array.isArray(item) && 'sessionSn' in item)
    return hasSession ? { found: true, items: payload } : { found: false, items: [] }
  }
  if (typeof payload !== 'object') return { found: false, items: [] }
  const preferred = ['data', 'sessions', 'sessionList', 'list', 'items', 'records', 'rows', 'upcoming', 'result']
  for (const key of preferred) {
    const hit = findList(payload[key], depth + 1)
    if (hit.found) return hit
  }
  for (const value of Object.values(payload)) {
    if (value && typeof value === 'object') {
      const hit = findList(value, depth + 1)
      if (hit.found) return hit
    }
  }
  return { found: false, items: [] }
}


// 区分「已排定的课」和「我的空白时间」。
//
// 教师视角：课表里 [Booked] 是我对外开放、学生可以约的空白时段，不是课；
// 一旦有学生约了，行会变成正式课型（如 REG-45 = regular 45-minute class），
// 并带上 sessionSn、课件、classType=1。
//
// 实测对比（2026/11/15，同一天里同时有两种行）：
//   真课 19:30 REG-45: sessionSn="2026111519285974" status=3 classType=1 materialSn=1266385 sst=-1
//   空档 20:30 [Booked]: sessionSn=""                status=2 classType=0 materialSn=0        sst=-1000
//
// 主判据是 sessionSn 非空（平台自己的课程 id）。
// 但不要把规则写死成单一条：接口改版时保留「有课件 / 有正式课型 / classType=1」这些旁证，
// 免得哪天 sessionSn 变成懒加载就整批丢掉真课。
export function isRealSession(raw) {
  const sn = str(raw?.sessionSn)
  if (sn !== '') return true
  // 旁证：空档不会有课件、不会是正式课型、classType 恒为 0
  const materialSn = Number(raw?.materialSn)
  if (Number.isFinite(materialSn) && materialSn > 0) return true
  const classType = Number(raw?.classType)
  if (Number.isFinite(classType) && classType > 0) return true
  const kind = str(raw?.sessionKindAbbreviation)
  if (kind !== '' && !kind.toLowerCase().includes('booked')) return true
  return false
}

// 按天回包 → 扁平课表数组。
// 新脚本每天一次请求，回包是 [{ date, status, json }]，json.data 才是当天的课。
// 只保留真有 sessionSn 的行：平台会把「可预约空档」也塞进同一个数组，
// 那种行 sessionSn 是空串、sessionKindAbbreviation 是 "[Booked]"，不是真课。
export function flattenDays(days) {
  const items = []
  let loginRequired = null
  let firstError = null
  let anySuccess = false
  // 被限频（1030）跳过的日期：这些天没查成功，不能当作「这天没课」，
  // 否则课表会静默变空，用户完全不知道结果不完整。
  const skipped = []

  for (const day of Array.isArray(days) ? days : []) {
    if (!day || typeof day !== 'object') continue
    if (day.error) { firstError = firstError || `请求 ${day.date || '?'} 失败：${day.error}`; continue }
    const json = day.json
    if (!json || typeof json !== 'object') {
      firstError = firstError || `接口返回的不是 JSON（${day.date || '?'}：${String(day.raw || '').slice(0, 120)}）`
      continue
    }
    const code = typeof json.code === 'number' ? json.code : null
    if (code === 10501 || code === 10502) {
      loginRequired = loginRequired || (str(json.message) || 'sessionToken 无效或已过期')
      continue
    }
    if (code === 1030) {
      skipped.push(String(day.date || '?'))
      continue
    }
    if (json.success !== true && code !== 0 && code !== 200) {
      firstError = firstError || `接口回包异常（${day.date || '?'}：code=${code ?? 'null'}${json.message ? '，' + str(json.message) : ''}）`
      continue
    }
    anySuccess = true
    const list = Array.isArray(json.data) ? json.data : []
    for (const raw of list) {
      if (!raw || typeof raw !== 'object') continue
      if (!isRealSession(raw)) continue
      items.push({ ...normalizeSession(raw), _raw: raw })
    }
  }

  return { items, loginRequired, firstError, anySuccess, skipped }
}

// 接口是否失败、失败原因是不是登录过期。
// 返回值永远带齐 ok / reason / detail / items，调用方不用再判空。
export function classifyApi(status, body) {
  let json = null
  try {
    json = body === '' ? null : JSON.parse(body)
  } catch {
    json = null
  }
  const code = typeof json?.code === 'number' ? json.code : null
  const message = str(json?.message || json?.msg || json?.error)

  if (status >= 400) {
    return {
      ok: false,
      reason: 'http_error',
      detail: `HTTP ${status}${message ? `：${message}` : ''}`,
      items: [],
      json,
    }
  }
  if (code === 10501 || code === 10502) {
    return { ok: false, reason: 'login_required', detail: message || 'sessionToken 无效或已过期', items: [], json }
  }
  if (json === null) {
    return {
      ok: false,
      reason: 'api_changed',
      detail: `接口返回的不是 JSON（前 120 字：${body.slice(0, 120)}）`,
      items: [],
      json,
    }
  }
  const success = json.result === true || json.success === true || code === 0 || code === 200
  if (!success) {
    return {
      ok: false,
      reason: 'api_changed',
      detail: `接口既没报登录错误，也不是成功回包（code=${code ?? 'null'}${message ? `，${message}` : ''}）`,
      items: [],
      json,
    }
  }

  const found = findList(json)
  if (!found.found) {
    // 成功但结构不认识：交给调用方退回 DOM
    return { ok: true, reason: 'unknown_shape', detail: '接口成功，但回包里找不到课表数组', items: [], json }
  }
  return { ok: true, reason: '', detail: '', items: found.items, json }
}

// 时间字符串 → 毫秒。站点给的是本地时间（GMT+8）的 "YYYY-MM-DD HH:mm(:ss)"
export function parseTime(text) {
  const cleaned = str(text).replace(/\//g, '-').replace(/\s+/g, ' ').trim()
  if (cleaned === '') return null
  const iso = cleaned.includes('T') ? cleaned : cleaned.replace(' ', 'T')
  const ts = Date.parse(iso)
  return Number.isFinite(ts) ? ts : null
}

// 只留「从 lookback 天前起、到 days 天窗口内」的课；时间解析不出来的保留（宁可多给也别丢）
export function withinDays(sessions, days, now = Date.now(), lookback = 0) {
  const span = Number.isFinite(days) && days > 0 ? days : 7
  const back = Number.isFinite(lookback) && lookback > 0 ? lookback : 0
  const from = now - (back * 24 * 60 * 60 * 1000 + 2 * 60 * 60 * 1000)
  const to = now + span * 24 * 60 * 60 * 1000
  return sessions.filter((session) => {
    const ts = parseTime(session.startTime)
    return ts === null || (ts >= from && ts <= to)
  })
}

// 退路里的 HTML 快照解析：不引 DOM 库，直接按站点固定 class 抠出课表行与学生名。
export function domRowsFromHtml(html) {
  const source = typeof html === 'string' ? html : ''
  const strip = (fragment) =>
    fragment
      .replace(/<script[\s\S]*?<\/script>/gi, ' ')
      .replace(/<style[\s\S]*?<\/style>/gi, ' ')
      .replace(/<[^>]+>/g, ' ')
      .replace(/&nbsp;/gi, ' ')
      .replace(/&amp;/gi, '&')
      .replace(/&lt;/gi, '<')
      .replace(/&gt;/gi, '>')
      .replace(/\s+/g, ' ')
      .trim()

  const rows = []
  const listMatch = source.match(/<div[^>]*class="[^"]*sessionList-container[^"]*"[\s\S]*?<\/ul>/i)
  if (listMatch) {
    for (const item of listMatch[0].matchAll(/<li\b[\s\S]*?<\/li>/gi)) {
      const value = strip(item[0])
      if (value !== '') rows.push(value)
    }
  }

  const students = []
  for (const cell of source.matchAll(/<div[^>]*class="[^"]*\bstu\b[^"]*"[\s\S]*?<\/div>\s*<\/div>/gi)) {
    const value = strip(cell[0])
    if (value !== '') students.push(value)
  }

  const titleMatch = source.match(/<div[^>]*class="[^"]*session-num[^"]*"[^>]*>([\s\S]*?)<\/div>/i)

  return {
    token: '',
    href: '',
    rows,
    students,
    materialTitle: titleMatch ? strip(titleMatch[1]) : '',
  }
}

export function sortByTime(sessions) {
  return [...sessions].sort((a, b) => {
    const ta = parseTime(a.startTime)
    const tb = parseTime(b.startTime)
    if (ta === null && tb === null) return 0
    if (ta === null) return 1
    if (tb === null) return -1
    return ta - tb
  })
}
