// tutorabc_upcoming：读取 TutorABC 讲师账号的近期课表。
// 在 Host 进程里执行（不经过 sandbox），认证只靠 moli 的持久化浏览器 profile，不碰密码。
import { runEval, runHtmlDump, resolveMoli, resolveProfileDir, SESSION_PAGE } from './moli.js'
import { apiScript, DOM_SCRIPT } from './pagescript.js'
import { asPage, parseJson } from './pagestate.js'
import { flattenDays, domRowsFromHtml, normalizeSession, sortByTime, withinDays } from './upcoming.js'
import { ensureLogin } from './login.js'

const text = (value) => [{ type: 'text', text: value }]

// 登录过期时指向 tutorabc_login；它需要 TUTORABC_EMAIL / TUTORABC_PASSWORD 两个环境变量。
// 提示里写「这次实际会用的」profile 目录，否则用户登录一次工具还是读不到。
function loginHint() {
  const dir = resolveProfileDir()
  return [
    '登录态已过期，需要重新登录一次。',
    '',
    '推荐：调用 tutorabc_login —— 它会用环境变量里的凭据登录，并把 sessionToken 存进 profile。',
    '前提是这两个环境变量已设置（工具不会回显它们的值）：',
    '  TUTORABC_EMAIL',
    '  TUTORABC_PASSWORD',
    '',
    '如果没设，或 tutorabc_login 返回「需要验证码」，就在你自己的浏览器里手动登录一次，然后任选其一：',
    `  A. 导入 cookie：moli import --profile-dir ${dir} --cookie-jar <cookies.txt>`,
    `  B. 只写 token：printf '%s' 'localStorage.setItem("sessionToken","<token>")' | moli fetch -P ${dir} --disable-js --eval-file - -t 60000 -L error "${SESSION_PAGE}"`,
    '',
    `登录态保存在：${dir}`,
  ].join('\n')
}

// 第一步：页面里读 token 并调接口（页面 JS 关掉，避免站点自己跳登录页导致求值上下文丢失）
async function callApi(moliPath, days, lookback) {
  // 每天一条请求，所以超时要按天数放宽；页面 JS 关掉，避免站点跳登录页打断求值
  // 每批 3 天、批间隔 700ms：30 天约 7 秒；给足余量并留出限频退避的空间
  const total = days + lookback
  const timeoutMs = Math.min(30_000 + Math.ceil(total / 3) * 4_000, 240_000)
  const result = await runEval(moliPath, apiScript(days, lookback), {
    disablePageJs: true,
    wait: 'domcontentloaded',
    delayMs: 500,
    timeoutMs,
  })
  if (!result.ok) return { ok: false, note: result.error, stderr: result.stderr }
  const page = parseJson(result.stdout)
  if (page === null) return { ok: false, note: 'moli 返回的不是 JSON，页面可能没加载成功' }
  return { ok: true, page: asPage(page) }
}

// 退路：打开课表页，从渲染后的 DOM 里抄。先试 --eval（页面 JS 照常跑），失败再退回 HTML 快照解析。
async function callDom(moliPath) {
  const viaEval = await runEval(moliPath, DOM_SCRIPT, { disablePageJs: false, wait: 'domstable', delayMs: 2500 })
  if (viaEval.ok) {
    const page = parseJson(viaEval.stdout)
    if (page !== null) return { ok: true, page: asPage(page), how: 'eval' }
  }
  const html = await runHtmlDump(moliPath)
  if (!html.ok) {
    return { ok: false, note: `${viaEval.ok ? '页面脚本返回值不可解析' : viaEval.error}；HTML 快照也失败：${html.error}` }
  }
  return { ok: true, page: asPage(domRowsFromHtml(html.stdout)), how: 'html' }
}

function toSessions(rawList, days, lookback) {
  return sortByTime(withinDays(rawList.map(normalizeSession), days, Date.now(), lookback)).filter(
    (session) => session.sessionSn !== '' || session.startTime !== '',
  )
}

// 输出形状严格对齐 schema：只有 ok / sessions / note，days 是入参不是返回值（render 从 args 里取）
// sessions 里只保留 schema 声明的 5 个字段：normalizeSession 还带 rowSn/status/kind 这些 debug 字段，
// 不剥掉会在有真实课时触发 additionalProperties:false 的校验失败。
function describe(sessions, note) {
  return {
    ok: true,
    sessions: sessions.map((s) => ({
      sessionSn: s.sessionSn,
      startTime: s.startTime,
      studentName: s.studentName,
      materialTitle: s.materialTitle,
      materialId: s.materialId,
    })),
    note,
  }
}

const PARAMS = {
  type: 'object',
  additionalProperties: false,
  properties: {
    days: {
      type: 'integer',
      minimum: 1,
      maximum: 30,
      default: 7,
      description: '往未来看几天，默认 7（一周），范围 1–30。',
    },
    lookback: {
      type: 'integer',
      minimum: 0,
      maximum: 14,
      default: 14,
      description: '往过去看几天（用于补历史课，例如刚上完还没写报告的课），默认 14（两周），范围 0–14。',
    },
  },
}

export const upcomingTool = {
  name: 'tutorabc_upcoming',
  description:
    '读取 TutorABC 讲师账号的近期课表：今天起一段窗口内每节课的时间、学生名、materialTitle、materialId 和 sessionSn。要用 sessionSn 或 materialId 抓课件、写课后报告时先调它。登录态来自本机的 moli 浏览器 profile（不读密码）；登录过期时返回提示而不抛错。',
  parameters: PARAMS,
  timeoutMs: 240_000,
  output: {
    schema: {
      type: 'object',
      additionalProperties: false,
      required: ['ok', 'sessions'],
      properties: {
        ok: { type: 'boolean' },
        sessions: {
          type: 'array',
          items: {
            type: 'object',
            additionalProperties: false,
            required: ['sessionSn', 'startTime', 'studentName', 'materialTitle', 'materialId'],
            properties: {
              sessionSn: { type: 'string' },
              startTime: { type: 'string' },
              studentName: { type: 'string' },
              materialTitle: { type: 'string' },
              materialId: { type: 'string' },
            },
          },
        },
        note: { type: 'string' },
      },
    },
    render: (args, value) => text(renderText(value, clampDays(args?.days), clampLookback(args?.lookback))),
  },

  async execute(args) {
    const days = clampDays(args?.days)
    const lookback = clampLookback(args?.lookback)
    const base = { ok: false, sessions: [], note: '' }

    const moliPath = await resolveMoli()
    if (moliPath === null) {
      return {
        ...base,
        note:
          '找不到 moli（headless 浏览器 CLI）。装好后重试：默认位置 ~/.local/bin/moli 或 ~/work/TutorABC/bin/moli；' +
          '也可以用环境变量 TUTORABC_MOLI=/绝对路径/moli 指定。',
      }
    }

    // 登录态约 1 小时过期。先确保登录有效：过期时用环境变量凭据自动续一次。
    const ensured = await ensureLogin(moliPath)
    if (!ensured.ok) {
      return { ...base, note: `登录态已过期，且自动续期失败：${ensured.note}` }
    }

    const api = await callApi(moliPath, days, lookback)
    if (!api.ok) {
      return { ...base, note: `打开课表页失败：${api.note}${api.stderr ? `（moli stderr 末尾：${api.stderr}）` : ''}` }
    }

    const page = api.page
    if (!page.token) {
      // 登录过期时站点会把页面换成登录框，取不到 token —— 不做任何自动登录
      return { ...base, note: `${loginHint()}${page.error ? `\n（页面提示：${page.error}）` : ''}` }
    }

    const flat = flattenDays(page.days)

    if (flat.loginRequired) {
      return { ...base, note: `${loginHint()}\n\n接口原话：${flat.loginRequired}` }
    }

    if (!flat.anySuccess && flat.firstError) {
      return {
        ...base,
        note: `课表接口没有一天成功：${flat.firstError}。可以稍后重试，或重新登录一次。\n${loginHint()}`,
      }
    }

    // 接口通了。课表里同时混着两种行：
    //   - 已排定的课（学生约了）：有 sessionSn、有课型如 REG-45、有课件
    //   - 我的空白时间（学生可约）：[Booked]、sessionSn 空、无课件
    // 后者不是「课」，已在 flattenDays 过滤掉。
    const sessions = toSessions(flat.items, days, lookback)
    // 有被限频跳过的日期时，结果可能不完整 —— 必须说出来，不能让用户以为「这些天没课」
    const skippedNote =
      flat.skipped && flat.skipped.length > 0
        ? `注意：有 ${flat.skipped.length} 天因站点限频没查到（${flat.skipped.join('、')}），这些天可能有课但没显示，稍后再试一次。`
        : ''

    if (sessions.length > 0) {
      const withSkipped = (note) => [note, skippedNote].filter((s) => s !== '').join('\n')
      if (sessions.every((session) => session.studentName !== '')) return describe(sessions, skippedNote)
      const filled = await fillNames(moliPath, sessions)
      if (filled !== null) return describe(filled, withSkipped('学生名是从页面 DOM 补的：接口回包里没有学生名字段。'))
      return describe(
        sessions,
        withSkipped('接口回包里没有学生名（平台通常要进到具体某节课才显示），sessionSn 和 materialId 仍可用。'),
      )
    }

    return describe(
      [],
      `接口正常，未来 ${days} 天、过去 ${lookback} 天内都没有学生约课。` +
        '（课表里那些 [Booked] 是你对外开放的空白时间，学生可约但还没约，不算课程，已过滤。）' +
        (skippedNote ? `\n${skippedNote}` : ''),
    )
  },

}

// 接口没给学生名时，多开一次页面把 DOM 里渲染出来的学生名按顺序补上。数量对不上就不猜。
async function fillNames(moliPath, sessions) {
  const dom = await callDom(moliPath)
  if (!dom.ok) return null
  const names = (dom.page.students || []).filter((name) => name !== '')
  if (names.length === 0 || names.length !== sessions.length) return null
  return sessions.map((session, index) => (session.studentName === '' ? { ...session, studentName: names[index] } : session))
}

function renderText(value, days, lookback = 0) {
  if (!value.sessions || value.sessions.length === 0) {
    // ok:true 且没有课 = 正常空结果（学生还没约），不是失败；别用「没取到」这种失败措辞误导。
    if (value.ok === false) return value.note ? `没取到课程。${value.note}` : '没取到课程。'
    return value.note || `未来 ${days} 天、过去 ${lookback} 天内没有学生约课。`
  }
  const lines = value.sessions.map((session, index) => {
    const parts = [`${index + 1}. ${session.startTime || '时间未知'}`]
    if (session.studentName) parts.push(session.studentName)
    if (session.materialTitle) parts.push(session.materialTitle)
    if (session.sessionSn) parts.push(`sessionSn=${session.sessionSn}`)
    if (session.materialId) parts.push(`materialId=${session.materialId}`)
    return parts.join(' · ')
  })
  const head = `未来 ${days} 天 + 过去 ${lookback} 天共 ${value.sessions.length} 节课：`
  return [head, ...lines, value.note ? `\n说明：${value.note}` : ''].join('\n')
}

function clampDays(input) {
  const raw =
    typeof input === 'number' ? input : typeof input === 'string' && input.trim() !== '' ? Number(input) : Number.NaN
  if (!Number.isFinite(raw)) return 7
  const rounded = Math.round(raw)
  if (rounded < 1) return 1
  if (rounded > 30) return 30
  return rounded
}

function clampLookback(input) {
  const raw =
    typeof input === 'number' ? input : typeof input === 'string' && input.trim() !== '' ? Number(input) : Number.NaN
  if (!Number.isFinite(raw)) return 14
  const rounded = Math.round(raw)
  if (rounded < 0) return 0
  if (rounded > 14) return 14
  return rounded
}
