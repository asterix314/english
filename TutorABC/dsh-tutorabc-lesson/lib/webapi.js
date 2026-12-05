// 报告页面的 API 处理：复用已有的 moli 调用与 report 逻辑，不重复实现。
import { runEval, resolveMoli, SESSION_PAGE, DEFAULT_CONSN } from './moli.js'
import { parseJson } from './pagestate.js'
import { reportUrl, readScript, submitScript } from './reportscript.js'
import { buildReportPayload, PROGRESS_MAX, PROGRESS_MIN } from './report.js'
import { apiScript } from './pagescript.js'
import { flattenDays, sortByTime, withinDays } from './upcoming.js'
import { materialScript } from './materialscript.js'
import { normalizeClient, normalizeMaterial } from './material.js'
import { ensureLogin } from './login.js'

// 近期课表：给页面下拉框用。默认取「过去 14 天（两周）+ 未来 7 天（一周）」，
// 这样刚上完、还没写报告的课也能在下拉框里选到。
export async function handleSessions({ days = 7, lookback = 14 } = {}) {
  const moli = await resolveMoli()
  if (!moli) return { ok: false, error: '找不到 moli' }

  const ensured = await ensureLogin(moli)
  if (!ensured.ok) return { ok: false, error: `登录态已过期，且自动续期失败：${ensured.note}` }

  const res = await runEval(moli, apiScript(days, lookback), {
    disablePageJs: true, wait: 'domcontentloaded', delayMs: 400,
    page: SESSION_PAGE, timeoutMs: 240_000,
  })
  if (!res.ok) return { ok: false, error: res.error }
  const page = parseJson(res.stdout)
  if (!page || !page.token) return { ok: false, error: '登录态已过期，请先运行 tutorabc_login' }

  const flat = flattenDays(page.days)
  if (flat.loginRequired) return { ok: false, error: '登录态已过期，请先运行 tutorabc_login' }

  const sessions = sortByTime(withinDays(flat.items, days, Date.now(), lookback))
  // 有日期被限频跳过时，课表可能不完整；把这件事告诉页面，别让用户以为「这些天没课」
  const skipped =
    flat.skipped && flat.skipped.length > 0
      ? { days: flat.skipped, note: `有 ${flat.skipped.length} 天因站点限频没查到（${flat.skipped.join('、')}），这些天可能有课，稍后点「刷新课表」再试。` }
      : null
  return {
    ok: true,
    sessions: sessions.map((s) => ({
      sessionSn: s.sessionSn,
      startTime: s.startTime,
      studentName: s.studentName,
      materialTitle: s.materialTitle,
      materialId: s.materialId,
    })),
    skipped,
  }
}

// 读一节课的报告表单 + 学生档案
export async function handleReport({ sessionSn, conSn }) {
  if (!sessionSn) return { ok: false, error: '缺少 sessionSn' }
  const moli = await resolveMoli()
  if (!moli) return { ok: false, error: '找不到 moli' }

  const ensured = await ensureLogin(moli)
  if (!ensured.ok) return { ok: false, error: `登录态已过期，且自动续期失败：${ensured.note}` }

  const url = reportUrl(sessionSn, { conSn: conSn || DEFAULT_CONSN })
  const res = await runEval(moli, readScript(url), {
    disablePageJs: true, wait: 'domcontentloaded', delayMs: 300,
    page: SESSION_PAGE, timeoutMs: 90_000,
  })
  if (!res.ok) return { ok: false, error: res.error }
  const read = parseJson(res.stdout)
  if (!read || read.ok !== true) {
    return { ok: false, error: (read && read.error) || '读取表单失败，可能是登录态过期' }
  }
  return { ok: true, form: read, limits: { min: PROGRESS_MIN, max: PROGRESS_MAX } }
}

// AI 起草：抓素材 + 学生档案 + 历史评语，给出建议值。
// 注意：这里只「取材 + 拼装建议」，真正的英文措辞由调用方（模型）生成后回传，
// 或者由页面把素材显示出来让模型在对话里写。此接口返回结构化素材，不假装会写作。
export async function handleDraft({ sessionSn, materialId, conSn }) {
  if (!sessionSn) return { ok: false, error: '缺少 sessionSn' }
  const moli = await resolveMoli()
  if (!moli) return { ok: false, error: '找不到 moli' }

  const ensured = await ensureLogin(moli)
  if (!ensured.ok) return { ok: false, error: `登录态已过期，且自动续期失败：${ensured.note}` }

  const req = {
    sessionSn: Number(sessionSn) || sessionSn,
    sst: -1,
    materialId: Number(materialId) || 0,
    compStatus: 'abc',
    duration: 45,
    sessionLocation: 1,
    classType: 1,
    sessionKindSn: 1,
    lobbySn: 'null',
    sn: Number(sessionSn) || 0,
  }

  const res = await runEval(moli, materialScript(req), {
    disablePageJs: true, wait: 'domcontentloaded', delayMs: 400,
    page: SESSION_PAGE, timeoutMs: 180_000,
  })
  if (!res.ok) return { ok: false, error: res.error }
  const page = parseJson(res.stdout)
  if (!page || !page.token) return { ok: false, error: '登录态已过期，请先运行 tutorabc_login' }
  if (!page.api || page.api.code === 10501 || page.api.code === 10502) {
    return { ok: false, error: '登录态已过期，请先运行 tutorabc_login' }
  }
  if (!page.api.success || !page.api.data) {
    return { ok: false, error: '素材接口没有返回数据，检查 materialId 是否正确' }
  }

  const material = normalizeMaterial(page.api.data)
  const client = normalizeClient(page.client)

  return {
    ok: true,
    material: {
      title: material.title,
      slideCount: material.slides.length,
      notes: material.notes,
    },
    client: client
      ? {
          name: client.name,
          level: client.level,
          age: client.age,
          tags: client.tags,
          prefer: client.prefer,
          interests: client.interests,
          sessions: client.sessions,
          comments: client.comments,
          taSuggestions: client.taSuggestions,
          rating: client.rating,
          knowledge: client.knowledge,
        }
      : null,
  }
}

// 提交：必须 confirm:true，否则只做校验
export async function handleSubmit(body) {
  const { sessionSn, conSn, fields, confirm } = body || {}
  if (!sessionSn) return { ok: false, error: '缺少 sessionSn' }
  if (!fields || typeof fields !== 'object') return { ok: false, error: '缺少 fields' }

  const moli = await resolveMoli()
  if (!moli) return { ok: false, error: '找不到 moli' }

  const ensured = await ensureLogin(moli)
  if (!ensured.ok) return { ok: false, error: `登录态已过期，且自动续期失败：${ensured.note}` }

  // 先读表单拿 clientSn（评分字段名要用）和 clientSn → index 映射
  // （一节课可能有多位学生，表单里每人一块 ProgressReportClientInfoList[i]）
  const url = reportUrl(sessionSn, { conSn: conSn || DEFAULT_CONSN })
  const readRes = await runEval(moli, readScript(url), {
    disablePageJs: true, wait: 'domcontentloaded', delayMs: 300,
    page: SESSION_PAGE, timeoutMs: 90_000,
  })
  if (!readRes.ok) return { ok: false, error: readRes.error }
  const read = parseJson(readRes.stdout)
  if (!read || read.ok !== true) return { ok: false, error: '读取表单失败' }
  const clientSn = read.clientSn || ''
  const formClients = Array.isArray(read.clients) ? read.clients : []
  const indexMap = {}
  for (const c of formClients) {
    if (c && c.clientSn) indexMap[String(c.clientSn)] = Number(c.index)
  }
  if (clientSn === '' && formClients.length === 0) {
    return { ok: false, error: '读不到 clientSn，无法写评分' }
  }

  // 多人模式：把每个学生的 clientSn 定位到表单 index
  let effectiveFields = fields
  if (Array.isArray(fields?.students) && fields.students.length) {
    effectiveFields = {
      ...fields,
      students: fields.students.map((s, i) => {
        const sn = String(s?.clientSn || formClients[i]?.clientSn || '')
        const fc = formClients.find((c) => String(c.clientSn) === sn) || formClients[i]
        return { ...s, clientSn: sn, name: s?.name || fc?.name || '' }
      }),
    }
  }

  const { payload, plan, problems } = buildReportPayload(
    {
      clientProgress: effectiveFields.clientProgress,
      teachersNote: effectiveFields.teachersNote,
      ratings: effectiveFields.ratings,
      material: effectiveFields.material,
      presenceStatus: effectiveFields.presenceStatus,
      hasTechnicalProblem: effectiveFields.hasTechnicalProblem,
      suggestionTag: effectiveFields.suggestionTag,
      students: effectiveFields.students,
    },
    sessionSn,
    clientSn,
    indexMap,
  )

  if (problems.length > 0) return { ok: false, error: '校验未通过', problems, plan }
  if (Object.keys(payload).length === 0) return { ok: false, error: '没有要写入的字段', plan }

  if (confirm !== true) {
    return { ok: true, dryRun: true, plan, payload, message: '未提交（confirm 不为 true）' }
  }

  const submitPayload = { ...payload, __indexMap: indexMap, __clientSn: clientSn }
  const subRes = await runEval(moli, submitScript(url, submitPayload), {
    disablePageJs: true, wait: 'domcontentloaded', delayMs: 300,
    page: SESSION_PAGE, timeoutMs: 120_000,
  })
  if (!subRes.ok) return { ok: false, error: subRes.error }
  const sub = parseJson(subRes.stdout)
  if (!sub || sub.ok !== true) {
    return { ok: false, error: (sub && (sub.error || `HTTP ${sub.status}`)) || '提交返回不可解析', snippet: sub && sub.snippet }
  }
  return { ok: true, submitted: true, plan }
}
