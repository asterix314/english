// TutorABC 备课插件 · Host 半边
// 注册三个工具：
//   tutorabc_upcoming —— 读近期课表（lib/tools.js）
//   tutorabc_login    —— 用环境变量凭据登录一次、把 sessionToken 存进 profile（lib/login.js）
//   tutorabc_material —— 按 sessionSn 抓课件（幻灯片 + 教师备注 + 学生档案）（lib/materialtool.js）
//   tutorabc_report   —— 读取/填写/提交课后 progress report（默认 dry-run）（lib/reporttool.js）
// moli 调用在 lib/moli.js，页面脚本在 lib/pagescript.js / lib/loginscript.js。
export const name = 'tutorabc-lesson'
// llm + agentDefaultModel：供「AI 改编讲稿」调用当前会话选中的模型
export const inject = ['tools', 'webServer', 'llm', 'agentDefaultModel']

export async function apply(ctx) {
  const { upcomingTool } = await import('./tools.js')
  const { loginTool } = await import('./login.js')
  const { materialTool } = await import('./materialtool.js')
  const { reportTool } = await import('./reporttool.js')
  ctx.effect(() => ctx.tools.register(upcomingTool))
  ctx.effect(() => ctx.tools.register(loginTool))
  ctx.effect(() => ctx.tools.register(materialTool))
  ctx.effect(() => ctx.tools.register(reportTool))

  // 报告表单页面（侧栏入口由 web/client.js 提供）
  const { BASE, serveStatic, serveData, sendJson, readJson } = await import('./webserver.js')
  const api = await import('./webapi.js')
  const materialApi = await import('./materialapi.js')
  const scriptApi = await import('./scriptapi.js')
  ctx.effect(() =>
    ctx.webServer.register({
      kind: 'prefix',
      path: BASE,
      async handler(req, res) {
        const url = new URL(req.url || '/', 'http://x')
        const rest = decodeURIComponent(url.pathname.slice(BASE.length)) || '/'

        try {
          if (rest === '/api/sessions' && req.method === 'GET') {
            const q = url.searchParams
            return sendJson(res, 200, await api.handleSessions({
              days: Number(q.get('days')) || 7,
              lookback: q.has('lookback') ? Number(q.get('lookback')) : 14,
            }))
          }
          if (rest === '/api/report' && req.method === 'GET') {
            return sendJson(res, 200, await api.handleReport({
              sessionSn: url.searchParams.get('sessionSn'),
              conSn: url.searchParams.get('conSn') || undefined,
            }))
          }
          if (rest === '/api/draft' && req.method === 'POST') {
            const body = await readJson(req)
            return sendJson(res, 200, await api.handleDraft(body))
          }
          if (rest === '/api/material' && req.method === 'POST') {
            const body = await readJson(req)
            return sendJson(res, 200, await materialApi.handleMaterial(body))
          }
          if (rest === '/api/monitor' && req.method === 'GET') {
            const { listEntries } = await import('./monitor.js')
            return sendJson(res, 200, { ok: true, entries: listEntries() })
          }
          if (rest === '/api/monitor' && req.method === 'DELETE') {
            const { clearEntries } = await import('./monitor.js')
            clearEntries()
            return sendJson(res, 200, { ok: true })
          }
          if (rest === '/api/script-generate' && req.method === 'POST') {
            const body = await readJson(req)
            return sendJson(res, 200, await scriptApi.handleGenerate(ctx, body))
          }
          if (rest === '/api/script-adapt' && req.method === 'POST') {
            const body = await readJson(req)
            return sendJson(res, 200, await scriptApi.handleAdapt(ctx, body))
          }
          if (rest === '/api/report-draft' && req.method === 'GET') {
            return sendJson(res, 200, { ok: true, draft: materialApi.readReportDraft(url.searchParams.get('sessionSn')) })
          }
          if (rest === '/api/report-draft' && req.method === 'POST') {
            const body = await readJson(req)
            return sendJson(res, 200, materialApi.writeReportDraft(body.sessionSn, body.fields))
          }
          if (rest === '/api/submit' && req.method === 'POST') {
            const body = await readJson(req)
            return sendJson(res, 200, await api.handleSubmit(body))
          }
        } catch (e) {
          return sendJson(res, e.status || 500, { ok: false, error: String(e.message || e) })
        }

        if (req.method !== 'GET' && req.method !== 'HEAD') {
          res.writeHead(405, { 'content-type': 'text/plain; charset=utf-8' })
          res.end('method not allowed')
          return
        }
        // 已下载的备课资料（图片 / .md）
        if (rest.startsWith('/data/')) return serveData(res, rest, req)
        serveStatic(res, rest)
      },
    }),
  )
}
