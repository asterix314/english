// 在页面里执行的脚本（配合 moli fetch --eval-file -）。
// 单独成模块有两个好处：tools.js 只管流程，这些脚本也能被单独验证。
import { API_ROOT, SCHEDULE_PATH, API_SALT } from './moli.js'

// 读 token，然后按天 POST 课表接口。
//
// 接口说明（实测确认，别再改成 /api/session/v1/upcoming）：
//   POST {API_ROOT}/css/consultantSession/getSessionSchedule
//   body: { queryDate: "YYYY/MM/DD 00:00:00", token: <站点固定串> }
//   回包: { success: true, data: [ { sessionSn, displayStartDateTime, sessionKindAbbreviation,
//                                  sessionPeriod, materialTitle, materialSn, sessionStatus, ... } ] }
//   注意 /api/session/v1/upcoming 是另一个接口，实测返回 { data: false }，拿不到课表。
//
// 一天一条请求：queryDate 只影响那一天，所以要按天循环。
// 调用时要关掉页面自身 JS（--disable-js）：站点在鉴权失败时会改写 history / 跳登录页，
// 求值上下文会因此丢失，moli 报 "Runtime.evaluate is no longer pending"。
export const API_SCRIPT = `(async () => {
  const DAYS = __DAYS__
  const LOOKBACK = __LOOKBACK__
  const out = { token: '', tokenSource: '', days: [], error: '' }
  try { out.token = localStorage.getItem('sessionToken') || '' } catch (e) { out.error = 'localStorage 不可读：' + e.message }
  if (out.token) { out.tokenSource = 'localStorage' } else {
    try {
      const hit = String(document.cookie || '').split(';').map((s) => s.trim()).find((s) => s.startsWith('sessionToken='))
      if (hit) { out.token = decodeURIComponent(hit.slice('sessionToken='.length)); out.tokenSource = 'cookie' }
    } catch (e) {}
  }
  if (!out.token) return out

  const pad = (n) => String(n).padStart(2, '0')
  const base = new Date()
  const sleep = (ms) => new Promise((r) => setTimeout(r, ms))
  // 站点有速率限制：连续无间隔请求第 5 次左右开始返回 code 1030 "Requests are too frequent"。
  // 每请求之间留 ~1250ms，并对 1030 做一次退避重试。
  const GAP = 1250
  // 查询窗口：从今天往前 LOOKBACK 天，到往后 DAYS 天（共 LOOKBACK+DAYS 天）。
  // 接口按天一条，queryDate 支持过去日期（实测 2026/11/15 能返回那天的真课）。
  const TOTAL = DAYS + LOOKBACK

  const once = async (ymd) => {
    const res = await fetch(${JSON.stringify(API_ROOT + SCHEDULE_PATH)}, {
      method: 'POST',
      credentials: 'include',
      headers: { 'content-type': 'application/json', 'x-con-session-token': out.token },
      body: JSON.stringify({ queryDate: ymd + ' 00:00:00', token: ${JSON.stringify(API_SALT)} }),
    })
    const text = await res.text()
    let json = null
    try { json = JSON.parse(text) } catch (e) {}
    return { status: res.status, json, raw: json ? '' : text.slice(0, 300) }
  }

  // 批量并发：站点是速率限制（code 1030）而不是硬上限。
  // 实测教训：BATCH=7 时 14 天里有 4 天被 1030 拒（含关键的某一天），
  // 因为一次并发 7 个请求会同时落在站点限流窗口里，重试也救不回来。
  // BATCH=3 + 每批间隔 1250ms 是实测稳定值（14 天约 5 批，全部 200）。
  // 宁可慢几秒，也不能让「有课的那天」被静默丢掉 —— 那会直接导致课表看起来是空的。
  const BATCH = 3
  let stop = false

  for (let start = 0; start < TOTAL && !stop; start += BATCH) {
    if (start > 0) await sleep(1250)
    const batch = []
    for (let i = start; i < Math.min(start + BATCH, TOTAL); i++) {
      const offset = i - LOOKBACK // -LOOKBACK .. DAYS-1
      const d = new Date(base.getFullYear(), base.getMonth(), base.getDate() + offset)
      batch.push(d.getFullYear() + '/' + pad(d.getMonth() + 1) + '/' + pad(d.getDate()))
    }
    const results = await Promise.all(
      batch.map(async (ymd) => {
        try {
          // 对 1030（限频）连续退避重试最多 3 次，间隔递增。
          // 只重试一次是不够的：实测关键的那一天会正好落在第二次也被限的时点，
          // 那天被丢掉后课表看起来就是空的（而它恰恰是有课的那天）。
          let got = await once(ymd)
          for (let attempt = 1; attempt <= 3 && got.json && got.json.code === 1030; attempt++) {
            await sleep(1500 * attempt)
            got = await once(ymd)
          }
          return { date: ymd, status: got.status, json: got.json, raw: got.raw }
        } catch (e) {
          return { date: ymd, error: String((e && e.message) || e) }
        }
      }),
    )
    for (const r of results) {
      out.days.push(r)
      // 鉴权失败就没必要继续问了
      if (r.json && (r.json.code === 10501 || r.json.code === 10502)) stop = true
    }
  }
  return out
})()`

// 页面 DOM 兜底：课表侧栏每一行（时间 + 课型）+ 学生表格里的姓名 + 课件标题。
// 这个脚本要页面 JS 正常跑，DOM 才是渲染后的样子。
export const DOM_SCRIPT = `(() => {
  const clean = (el) => (el ? (el.innerText || el.textContent || '').replace(/\\s+/g, ' ').trim() : '')
  const rows = []
  const students = []
  let materialTitle = ''
  let token = ''
  try { token = localStorage.getItem('sessionToken') || '' } catch (e) {}
  try { for (const li of document.querySelectorAll('.sessionList-container li')) { const t = clean(li); if (t) rows.push(t) } } catch (e) {}
  try { for (const el of document.querySelectorAll('.table .el-table__body .stu')) { const t = clean(el); if (t) students.push(t) } } catch (e) {}
  try { materialTitle = clean(document.querySelector('.session-num')) } catch (e) {}
  return { token, href: location.href, rows, students, materialTitle }
})()`

// 把天数填进脚本模板（模板里写死会让缓存失效，这里保持函数式）
// days = 往未来看几天；lookback = 往过去看几天（课表接口支持查过去，见实测）
export function apiScript(days, lookback = 14) {
  return API_SCRIPT
    .replace('__DAYS__', String(days))
    .replace('__LOOKBACK__', String(lookback))
}
