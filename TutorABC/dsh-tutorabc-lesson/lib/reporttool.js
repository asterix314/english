// tutorabc_report：读取 / 填写 / 提交课后 progress report。
//
// 为什么默认不提交：报告会直接展示给客户，提交后不好撤回。
// 所以工具默认 dry-run（只读表单 + 预览将要写入的值），要真提交必须显式传 submit: true。
//
// 页面结构（实测）：老 ASP 表单，POST 回同一 URL，
//   Client's Progress  → ProgressReportClientInfoList[0].Comments（50~950 字符，客户可见）
//   Teachers' Note     → ProgressReportClientInfoList[0].Suggestion（内部可见）
//   评分是 radio，5=Outstanding 4=Excellent 3=Great 2=Good 1=Fair
//   课件评分 RadioMaterialLength / Purpose / Usability
// 提交脚本会把原表单所有字段读出来再覆盖，避免漏隐藏字段。
import { runEval, resolveMoli, SESSION_PAGE } from './moli.js'
import { parseJson } from './pagestate.js'
import { reportUrl, readScript, submitScript } from './reportscript.js'
import { buildReportPayload, renderReportText } from './report.js'

const text = (value) => [{ type: 'text', text: value }]

function loginHint() {
  return '登录态已过期，调用 tutorabc_login 重新登录后再试。'
}

export const reportTool = {
  name: 'tutorabc_report',
  description:
    '读取并填写课后 progress report。默认 dry-run：只读表单现有内容 + 校验并预览要写入的值，不提交。传 submit:true 才真正提交。Client\'s Progress（客户可见）限 50~950 字符；Teachers\' Note 内部可见。评分用 5=Outstanding 4=Excellent 3=Great 2=Good 1=Fair。',
  parameters: {
    type: 'object',
    additionalProperties: false,
    required: ['sessionSn'],
    properties: {
      sessionSn: { type: 'string', description: '课程 id，从 tutorabc_upcoming 取。' },
      clientProgress: {
        type: 'string',
        description: "Client's Progress 正文，客户可见，50~950 字符。不传就只读不写。",
      },
      teachersNote: { type: 'string', description: 'Teachers\' Note，内部可见，可选。' },
      ratings: {
        type: 'object',
        additionalProperties: false,
        description: '各维度评分，值可以是 1-5 或 Outstanding/Excellent/Great/Good/Fair。',
        properties: {
          participation: {},
          pronunciation: {},
          comprehension: {},
          creativity: {},
          fluency: {},
          listening: {},
          speaking: {},
          reading: {},
          writing: {},
          vocabulary: {},
          sentences: {},
        },
      },
      material: {
        type: 'object',
        additionalProperties: false,
        description: '课件评分与备注。',
        properties: {
          length: {},
          purpose: {},
          usability: {},
          containsError: { type: 'boolean', description: '课件是否有错误，默认 false。' },
          comments: { type: 'string', description: '对课件的意见，默认 "excellent"。' },
        },
      },
      presenceStatus: {
        type: 'string',
        description: '出勤：onTime / late / missed，默认 onTime。',
      },
      hasTechnicalProblem: { type: 'boolean', description: '是否遇到技术问题，默认 false。' },
      suggestionTag: {
        type: 'string',
        description: 'Teachers\' Note 的标签，如 backgroundNoise / concentration / other，可逗号分隔多个。',
      },
      submit: { type: 'boolean', description: 'true 才真正提交；默认 false（dry-run）。' },
    },
  },
  timeoutMs: 240_000,
  output: {
    schema: {
      type: 'object',
      additionalProperties: false,
      required: ['ok', 'submitted', 'existing', 'plan', 'problems'],
      properties: {
        ok: { type: 'boolean' },
        submitted: { type: 'boolean' },
        existing: { type: 'object' },
        plan: { type: 'object' },
        problems: { type: 'array', items: { type: 'string' } },
        note: { type: 'string' },
      },
    },
    render: (_args, value) => text(renderReportText(value)),
  },

  async execute(args) {
    const base = { ok: false, submitted: false, existing: {}, plan: {}, problems: [] }
    const sessionSn = String(args?.sessionSn ?? '').trim()
    if (sessionSn === '') return { ...base, note: '缺少 sessionSn。' }

    const moliPath = await resolveMoli()
    if (moliPath === null) return { ...base, note: '找不到 moli。' }

    const url = reportUrl(sessionSn, { conSn: args?.conSn })

    // 1. 先读表单
    const readRes = await runEval(moliPath, readScript(url), {
      disablePageJs: true, wait: 'domcontentloaded', delayMs: 300,
      page: SESSION_PAGE, timeoutMs: 90_000,
    })
    if (!readRes.ok) return { ...base, note: `读取报告页失败：${readRes.error}` }
    const read = parseJson(readRes.stdout)
    if (!read || read.ok !== true) {
      return { ...base, note: `读取报告页失败：${(read && read.error) || '页面返回不可解析'}。${loginHint()}` }
    }

    // 2. 组装要写的值 + 校验。评分字段名要带真实 clientSn，从表单里读出来
    const clientSn = read.clientSn || args?.clientSn || ''
    if (Object.keys(args?.ratings || {}).length > 0 && clientSn === '') {
      return { ...base, existing: read, note: '读不到 clientSn，无法写评分字段。' }
    }
    const { payload, plan, problems } = buildReportPayload(args, sessionSn, clientSn)
    if (problems.length > 0) {
      return { ok: false, submitted: false, existing: read, plan, problems, note: '有校验问题，未提交。' }
    }
    const hasChanges = Object.keys(payload).length > 0
    if (!hasChanges) {
      return { ok: true, submitted: false, existing: read, plan, problems, note: '没有要写的字段（只读了表单）。' }
    }

    // 3. 默认 dry-run
    if (args?.submit !== true) {
      return {
        ok: true,
        submitted: false,
        existing: read,
        plan,
        problems,
        note: 'DRY RUN：没有提交。确认 plan 无误后，传 submit:true 再调用一次。',
      }
    }

    // 4. 真提交
    const subRes = await runEval(moliPath, submitScript(url, payload), {
      disablePageJs: true, wait: 'domcontentloaded', delayMs: 300,
      page: SESSION_PAGE, timeoutMs: 120_000,
    })
    if (!subRes.ok) return { ...base, existing: read, plan, problems, note: `提交失败：${subRes.error}` }
    const sub = parseJson(subRes.stdout)
    if (!sub || sub.ok !== true) {
      return {
        ...base,
        existing: read,
        plan,
        problems,
        note: `提交没有成功：${(sub && (sub.error || `HTTP ${sub.status}`)) || '返回不可解析'}。` +
          (sub && sub.snippet ? `\n回包片段：${String(sub.snippet).slice(0, 200)}` : ''),
      }
    }

    return {
      ok: true,
      submitted: true,
      existing: read,
      plan,
      problems,
      note: `已提交。写入 ${sub.submittedFields?.length ?? Object.keys(payload).length} 个字段。`,
    }
  },
}
