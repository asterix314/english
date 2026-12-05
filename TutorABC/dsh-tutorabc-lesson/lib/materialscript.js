import { API_ROOT } from './moli.js'

// 素材接口的页面内脚本。
// 一次 fetch 拿元数据，再批量把幻灯片转成 base64 一起返回，
// 避免「每张图启动一次浏览器」那种慢法。

export function materialScript(req, clientSn) {
  return `(async () => {
  const out = { token: '', api: null, images: [], audios: [], client: null, clients: [], error: '' }
  try { out.token = localStorage.getItem('sessionToken') || '' } catch (e) { out.error = 'localStorage 不可读：' + e.message }
  if (!out.token) {
    try {
      const hit = String(document.cookie || '').split(';').map((s) => s.trim()).find((s) => s.startsWith('sessionToken='))
      if (hit) out.token = decodeURIComponent(hit.slice('sessionToken='.length))
    } catch (e) {}
  }
  if (!out.token) return out

  const toB64 = async (url) => {
    try {
      const r = await fetch(url, { credentials: 'omit' })
      if (!r.ok) return ''
      const buf = new Uint8Array(await r.arrayBuffer())
      let bin = ''
      const CH = 8192
      for (let i = 0; i < buf.length; i += CH) bin += String.fromCharCode.apply(null, buf.subarray(i, i + CH))
      return btoa(bin)
    } catch (e) { return '' }
  }

  // 在一条 materialFile 记录里找音频 URL：按字段名或 URL 后缀判断。
  // 只返回 URL，绝不在页面里把音频转成 base64 —— 那会把二进制塞进 moli stdout，
  // 触发 Host 的输出上限（见 moli.js），造成「moli 输出过大，已中止」。
  // 音频由 Host 进程拿到 URL 后直接下载（CDN 公开可达）。
  const AUDIO_EXT = /\\.(mp3|wav|m4a|aac|ogg|webm)(\\?|$)/i
  const NON_AUDIO_EXT = /\\.(mp4|mov|avi|mkv|png|jpe?g|gif|webp|pdf|docx?|pptx?)(\\?|$)/i
  const AUDIO_KEY = /audio|voice|sound|mp3|wav|listen|music|track/i
  const findAudioUrl = (obj) => {
    if (!obj || typeof obj !== 'object') return ''
    // 1) 字段名像音频、值是 http(s) URL，且不是明显的视频/图片/文档
    for (const [k, v] of Object.entries(obj)) {
      if (AUDIO_KEY.test(k) && typeof v === 'string' && /^https?:\\/\\//i.test(v) && !NON_AUDIO_EXT.test(v)) return v
    }
    // 2) 任意字符串值里含音频后缀的 URL（含嵌套一层）
    const scan = (o, depth) => {
      if (!o || typeof o !== 'object' || depth > 2) return ''
      for (const v of Object.values(o)) {
        if (typeof v === 'string' && /^https?:\\/\\//i.test(v) && AUDIO_EXT.test(v)) return v
        if (v && typeof v === 'object') { const hit = scan(v, depth + 1); if (hit) return hit }
      }
      return ''
    }
    return scan(obj, 0)
  }

  try {
    const res = await fetch(${JSON.stringify(API_ROOT + '/css/materialPreview/getPreview')}, {
      method: 'POST',
      credentials: 'include',
      headers: { 'content-type': 'application/json', 'x-con-session-token': out.token },
      body: JSON.stringify(${JSON.stringify(req)}),
    })
    const json = await res.json().catch(() => null)
    if (!json) { out.error = '素材接口返回的不是 JSON'; return out }
    out.api = {
      success: json.success === true,
      code: typeof json.code === 'number' ? json.code : null,
      message: json.message || '',
      // data 只留需要的部分，避免整包 base64 或大字段撑爆 stdout
      data: json.data
        ? {
            materialBasic: json.data.materialBasic || null,
            // 保留整条文件记录（除图片外可能还有 audio / cd / voice 等字段），
            // 供讲稿生成等后续功能识别听力页；base64 体积字段在最外层单独处理，这里剔除。
            materialFileList: (json.data.materialFileList || []).map((f) => {
              const o = {}
              for (const [k, v] of Object.entries(f || {})) {
                if (/base64|content|bytes|blob/i.test(k)) continue
                // 防止站点把大段内联数据塞进某个未预料字段，撑爆 moli stdout
                if (typeof v === 'string' && v.length > 2000) continue
                if (v && typeof v === 'object') {
                  const sub = {}
                  for (const [k2, v2] of Object.entries(v)) {
                    if (typeof v2 === 'string' && v2.length > 2000) continue
                    sub[k2] = v2
                  }
                  o[k] = sub
                } else {
                  o[k] = v
                }
              }
              return o
            }),
            // 诊断用：第一页文件记录的所有字段名（帮确认音频字段叫什么）
            fileKeysSample: (json.data.materialFileList || []).length ? Object.keys(json.data.materialFileList[0] || {}) : [],
            materialNoteList: (json.data.materialNoteList || []).map((n) => ({
              sPage: n.sPage, ePage: n.ePage, content: n.content || '',
            })),
            clientBaseInfoList: (json.data.clientBaseInfoList || []).map((c) => ({
              clientSn: c.clientSn, cname: c.cname || '', englishLevel: c.englishLevel,
              gender: c.gender, ageRange: c.ageRange || '',
            })),
          }
        : null,
    }

    // 学生档案：含 Last 10 Sessions' Review（consultantComments）与内部 TA 备注（taSuggestions）。
    // 这两个都是教师课后 progress report 的回填内容，备课时最有用。
    //
    // 一节课可能有多个学生（clientBaseInfoList 每个元素一位），
    // 早期版本只取 [0] 的详细档案，其余学生连名字都丢掉。现在逐个取，
    // 每个都放进 out.clients；out.client 保留为第一位（兼容旧字段）。
    const clientList = (out.api.data && Array.isArray(out.api.data.clientBaseInfoList))
      ? out.api.data.clientBaseInfoList : []
    // clientSn 是 Node 侧参数，必须作为字面量嵌进浏览器脚本，不能在模板里直接引用
    const forcedCs = ${JSON.stringify(clientSn ?? null)}
    // 要取详细档案的学生：接口给的全部 + 用户指定的（若不在列表里也取）
    const targets = []
    for (const c of clientList) {
      if (c && c.clientSn) targets.push({ clientSn: c.clientSn, base: c })
    }
    if (forcedCs && !targets.some((t) => String(t.clientSn) === String(forcedCs))) {
      targets.push({ clientSn: forcedCs, base: null })
    }

    for (const t of targets) {
      const cs = t.clientSn
      let detail = null
      try {
        const cr = await fetch(${JSON.stringify(API_ROOT + '/css/consultantSession/getClientInfo')}, {
          method: 'POST',
          credentials: 'include',
          headers: { 'content-type': 'application/json', 'x-con-session-token': out.token },
          body: JSON.stringify({
            sessionSn: ${JSON.stringify(String(req.sessionSn))},
            clientSn: cs,
            classType: ${JSON.stringify(Number(req.classType) || 1)},
            sessionKindSn: ${JSON.stringify(Number(req.sessionKindSn) || 1)},
            level: 4,
            token: ${JSON.stringify('zvz8hEHrZw4%3d')},
          }),
        })
        const cj = await cr.json().catch(() => null)
        if (cj && cj.success && cj.data) {
          const e = cj.data.evaluationInfoDto || {}
          detail = {
            base: cj.data.clientBaseInfo || t.base || null,
            comments: (e.consultantComments || []).map((c) => ({
              date: c.date || '', conName: c.conName || '', comment: c.comment || '',
            })),
            taSuggestions: (e.taSuggestions || []).map((x) => ({
              date: x.date || '', conName: x.conName || '', content: x.content || '',
              tags: Array.isArray(x.tags) ? x.tags : [],
            })),
            rating: e.ratingFromOtherConsultant || null,
            knowledge: e.knowledgePointRating || null,
            points: (cj.data.points || []).map((p) => ({ name: p.name || '', descp: p.descp || '' })),
          }
        }
      } catch (e) {}

      // 详细接口失败也要保留这个学生（至少名字/等级），不能整条丢掉
      if (!detail) {
        detail = {
          base: t.base || null,
          comments: [], taSuggestions: [], rating: null, knowledge: null, points: [],
        }
      }
      // 详细接口返回的 base 可能没有 clientSn，补上
      if (detail.base && !detail.base.clientSn) {
        try { detail.base = { ...detail.base, clientSn: cs } } catch (e) {}
      }
      out.clients.push({ clientSn: cs, ...detail })
    }

    // 兼容旧字段：第一位学生
    out.client = out.clients.length ? out.clients[0] : null

    // 下载图片（只在接口成功时做）
    const urls = out.api.data ? out.api.data.materialFileList.map((f) => f.image).filter(Boolean) : []
    for (const url of urls) out.images.push(await toB64(url))

    // 找音频：只把 URL 带出去，由 Host 进程下载（不塞 base64，避免撑爆 moli stdout）。
    const files = out.api.data ? out.api.data.materialFileList : []
    for (let i = 0; i < files.length; i++) {
      const audioUrl = findAudioUrl(files[i])
      if (audioUrl) out.audios.push({ page: i + 1, url: audioUrl })
    }
  } catch (e) {
    out.error = String((e && e.message) || e)
  }
  return out
})()`
}
