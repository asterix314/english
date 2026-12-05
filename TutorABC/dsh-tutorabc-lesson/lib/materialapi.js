// 备课资料下载：抓素材 + 学生档案，落盘到 web/data/<sessionSn>/，
// 返回可被页面直接显示的 URL。供「学生信息页」和「课件图片浏览」使用。
//
// 与 tutorabc_material 工具的区别：
//   - 工具把图片存到工作区（路径给用户看），输出受严格 schema 限制；
//   - 这里存到 web/data/ 下，让报告页面能通过 HTTP 直接显示图片和下载 .md。
import { mkdirSync, writeFileSync, readFileSync, existsSync, statSync } from 'node:fs'
import { join } from 'node:path'
import { fileURLToPath } from 'node:url'
import { runEval, resolveMoli, SESSION_PAGE } from './moli.js'
import { parseJson } from './pagestate.js'
import { materialScript } from './materialscript.js'
import { normalizeClient, normalizeMaterial, renderStudentProfile, renderNotesMarkdown } from './material.js'
import { ensureLogin } from './login.js'

const ROOT = fileURLToPath(new URL('..', import.meta.url))
const WEB_DIR = join(ROOT, 'web')
const DATA_DIR = join(WEB_DIR, 'data')
// URL 前缀（webserver 会把 /data/... 映射到 web/data/）
const DATA_URL = '/tutorabc-report/data'

// sessionSn 可能来自用户手动输入，做白名单清洗，防止路径穿越
function safeSn(sessionSn) {
  const s = String(sessionSn ?? '').trim().replace(/[^0-9A-Za-z_-]/g, '')
  return s.slice(0, 64)
}

export function materialDir(sessionSn) {
  return join(DATA_DIR, safeSn(sessionSn))
}

// 每节课的磁盘缓存目录：web/data/<sessionSn>/
//   meta.json        备课资料元数据（含图片/学生/讲稿 URL）
//   slide-NN.jpg     课件图片
//   student.md       学生信息
//   notes.md         TutorABC 教学指南
//   script.json      逐页讲稿
//   report-draft.json 报告表单的上次编辑结果
function metaPath(sn) {
  return join(materialDir(sn), 'meta.json')
}

// 报告草稿读写：按课程存到同一节课的文件夹里，和课件/讲稿放一起。
export function readReportDraft(sessionSn) {
  const sn = safeSn(sessionSn)
  if (!sn) return null
  try {
    const p = join(materialDir(sn), 'report-draft.json')
    if (!existsSync(p)) return null
    return JSON.parse(readFileSync(p, 'utf8'))
  } catch (e) { return null }
}

export function writeReportDraft(sessionSn, fields) {
  const sn = safeSn(sessionSn)
  if (!sn) return { ok: false, error: 'sessionSn 不合法' }
  try {
    const dir = materialDir(sn)
    mkdirSync(dir, { recursive: true })
    writeFileSync(join(dir, 'report-draft.json'), JSON.stringify(fields || {}, null, 2), 'utf8')
    return { ok: true }
  } catch (e) {
    return { ok: false, error: e.message }
  }
}

function readCache(sn, expectedMaterialId) {
  try {
    const p = metaPath(sn)
    if (!existsSync(p)) return null
    const cached = JSON.parse(readFileSync(p, 'utf8'))
    if (!cached || !cached.ok || !Array.isArray(cached.slides) || cached.slides.length === 0) return null
    // 校验关键图片仍在磁盘上（防止用户手动删了文件还读缓存）
    if (cached.savedTo && !allPresent(materialDir(sn), cached.slides.length)) return null
    // 用户换了 materialId 就不能用旧缓存
    if (expectedMaterialId && cached.materialId && String(cached.materialId) !== String(expectedMaterialId)) return null
    // script.json 是后加的功能：老缓存里没有 scriptUrl 时按磁盘实际情况补上，
    // 这样加了讲稿不必让用户重新抓一遍资料。
    if (!cached.scriptUrl && existsSync(join(materialDir(sn), 'script.json'))) {
      cached.scriptUrl = `${DATA_URL}/${sn}/script.json`
    }
    return { ...cached, cached: true }
  } catch (e) {
    return null
  }
}

// 落盘并检查是否齐全：图片已存在且非空就跳过重新下载
function allPresent(dir, count) {
  if (!existsSync(dir)) return false
  for (let i = 1; i <= count; i++) {
    const f = join(dir, `slide-${String(i).padStart(2, '0')}.jpg`)
    if (!existsSync(f) || statSync(f).size === 0) return false
  }
  return true
}

export async function handleMaterial({ sessionSn, materialId, clientSn, refresh = false } = {}) {
  if (!sessionSn) return { ok: false, error: '缺少 sessionSn' }
  const sn = safeSn(sessionSn)
  if (!sn) return { ok: false, error: 'sessionSn 不合法' }

  // 非强制刷新时优先读磁盘缓存：重复查看同一节课的资料是毫秒级，不碰 moli
  if (!refresh) {
    const cached = readCache(sn, materialId)
    if (cached) return cached
  }

  const moli = await resolveMoli()
  if (!moli) return { ok: false, error: '找不到 moli' }
  const ensured = await ensureLogin(moli)
  if (!ensured.ok) return { ok: false, error: `登录态已过期，且自动续期失败：${ensured.note}` }

  const req = {
    sessionSn: Number(sn) || sn,
    sst: -1,
    materialId: Number(materialId) || 0,
    compStatus: 'abc',
    duration: 45,
    sessionLocation: 1,
    classType: 1,
    sessionKindSn: 1,
    lobbySn: 'null',
    sn: Number(sn) || 0,
  }

  const res = await runEval(moli, materialScript(req, clientSn || undefined), {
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
  // 一节课可能有多个学生：clients 是完整列表，client 保留第一位（兼容旧字段）
  const rawClients = Array.isArray(page.clients) ? page.clients : []
  const clients = rawClients.map((c) => ({ ...normalizeClient(c), clientSn: c?.clientSn || '' })).filter((c) => c && c.name)
  const client = clients.length ? clients[0] : null
  const dir = materialDir(sn)
  const urlBase = `${DATA_URL}/${sn}`

  // 图片：优先用脚本返回的 base64 落盘；已下载齐全则跳过
  const images = Array.isArray(page.images) ? page.images : []
  let saved = 0
  let failed = 0
  if (material.slides.length > 0) {
    try {
      mkdirSync(dir, { recursive: true })
    } catch (e) {
      return { ok: false, error: `无法创建目录 ${dir}：${e.message}` }
    }
    // 文件命名：slide-01.jpg ... 与 materialtool 一致
    if (!refresh && allPresent(dir, material.slides.length)) {
      saved = material.slides.length
    } else {
      material.slides.forEach((_url, index) => {
        const b64 = images[index]
        const file = join(dir, `slide-${String(index + 1).padStart(2, '0')}.jpg`)
        if (typeof b64 === 'string' && b64 !== '') {
          try {
            writeFileSync(file, Buffer.from(b64, 'base64'))
            saved++
          } catch {
            failed++
          }
        } else {
          failed++
        }
      })
    }
  }

  // 音频：页面脚本只回传 URL，由 Host 进程直接下载（CDN 公开可达），
  // 绝不把二进制塞进 moli stdout —— 那会触发 6MB 输出上限。
  // 单文件上限 20MB、超时 30s；失败就退回远程 URL（前端 <audio> 仍可尝试播放）。
  const audioSources = []
  const seen = new Set()
  for (const a of [...(Array.isArray(page.audios) ? page.audios : []), ...(Array.isArray(material.audioByPage) ? material.audioByPage : [])]) {
    if (a && /^https?:\/\//i.test(String(a.url || '')) && !seen.has(a.url)) {
      seen.add(a.url)
      audioSources.push({ page: Number(a.page) || 1, url: a.url })
    }
  }
  const audioSaved = []
  const MAX_AUDIO_BYTES = 20 * 1024 * 1024
  for (const a of audioSources) {
    const ext = (String(a.url).match(/\.(mp3|wav|m4a|aac|ogg|webm)(\?|$)/i) || [null, 'mp3'])[1].toLowerCase()
    const name = `audio-${String(a.page).padStart(2, '0')}.${ext}`
    try {
      const controller = new AbortController()
      const timer = setTimeout(() => controller.abort(), 30_000)
      const resp = await fetch(a.url, { signal: controller.signal })
      clearTimeout(timer)
      if (!resp.ok) throw new Error('HTTP ' + resp.status)
      const buf = Buffer.from(await resp.arrayBuffer())
      if (buf.length === 0) throw new Error('空文件')
      if (buf.length > MAX_AUDIO_BYTES) throw new Error('超过 20MB')
      mkdirSync(dir, { recursive: true })
      writeFileSync(join(dir, name), buf)
      audioSaved.push({ page: a.page, url: `${urlBase}/${name}`, bytes: buf.length })
    } catch (e) {
      // 下载失败：退回远程 URL，让前端直接引用（可能受浏览器跨域限制，尽力而为）
      audioSaved.push({ page: a.page, url: a.url, error: String(e.message || e) })
    }
  }

  // 诊断：把素材文件记录的字段名与发现的音频写进监视器，便于确认站点音频字段。
  try {
    const { logRawMaterial } = await import('./monitor.js')
    logRawMaterial({
      sessionSn: sn,
      fileKeysSample: material.fileKeysSample || [],
      audioByPage: material.audioByPage || [],
      audioCaptured: audioSaved.map((a) => ({ page: a.page, url: a.url, bytes: a.bytes || 0, error: a.error || '' })),
    })
  } catch (e) {}

  // 学生信息页 .md（含往期评价）
  // 多人一节课：student.md 写全部学生，每人一段；
  // 另外给每人单独存一份 student-<clientSn>.md，方便只发给某位学生。
  let studentMd = ''
  const studentUrls = []
  if (clients.length) {
    const blocks = clients.map((c, i) => {
      const md = renderStudentProfile(c, { title: material.title, sessionSn: sn })
      try {
        mkdirSync(dir, { recursive: true })
        const file = `student-${c.clientSn || i + 1}.md`
        writeFileSync(join(dir, file), md, 'utf8')
        studentUrls.push({ clientSn: c.clientSn || '', name: c.name, url: `${urlBase}/${file}` })
      } catch (e) {
        // 单个文件写失败不影响整体
      }
      return md
    })
    studentMd = blocks.join('\n\n---\n\n')
    try {
      mkdirSync(dir, { recursive: true })
      writeFileSync(join(dir, 'student.md'), studentMd, 'utf8')
    } catch (e) {
      // 写 md 失败不影响图片浏览，记在 note 里
    }
  }

  // 教师备注 .md
  const notesMd = renderNotesMarkdown(material.notes, material.title)
  try {
    mkdirSync(dir, { recursive: true })
    writeFileSync(join(dir, 'notes.md'), notesMd, 'utf8')
  } catch (e) {}

  const slides = material.slides.map((url, index) => {
    const name = `slide-${String(index + 1).padStart(2, '0')}.jpg`
    return {
      page: index + 1,
      // 只有确实落盘成功的才给 url，否则退回远程 url
      url: existsSync(join(dir, name)) ? `${urlBase}/${name}` : url,
    }
  })

  const noteBits = []
  if (failed > 0) noteBits.push(`${failed} 张图片没下载成功，已退回远程链接`)
  if (!clients.length) noteBits.push('没有取到学生档案')
  else if (clients.length > 1) noteBits.push(`本节课有 ${clients.length} 位学生：${clients.map((c) => c.name).join('、')}`)

  // 学生档案的公开字段（client / clients 共用同一套结构）
  const publicClient = (c) => ({
    clientSn: c.clientSn || '',
    name: c.name,
    level: c.level,
    age: c.age,
    gender: c.gender,
    tags: c.tags,
    prefer: c.prefer,
    dislike: c.dislike,
    preferNote: c.preferNote || '',
    interests: c.interests,
    sessions: c.sessions,
    comments: c.comments,
    taSuggestions: c.taSuggestions,
  })

  const result = {
    ok: true,
    sessionSn: sn,
    materialId: materialId || material.materialId || '',
    title: material.title,
    description: material.description,
    slides,
    slideCount: slides.length,
    notes: material.notes,
    studentMd,
    // 本节课的全部学生（多人一节课时这里有多条）
    clients: clients.map(publicClient),
    studentCount: clients.length,
    // 兼容旧字段：第一位学生
    client: client ? publicClient(client) : null,
    studentUrls,
    studentUrl: studentMd ? `${urlBase}/student.md` : '',
    notesUrl: `${urlBase}/notes.md`,
    // 每页音频（已落盘或远程 URL），供课件页在该页放播放器
    audio: audioSaved,
    fileKeysSample: material.fileKeysSample || [],
    // teacher script 与课件放在一起：如果该节课有 script.json（每页一段讲稿），
    // 页面就去取它并按页显示；没有则课件页只显示 teaching guides。
    scriptUrl: existsSync(join(dir, 'script.json')) ? `${urlBase}/script.json` : '',
    savedTo: saved > 0 ? dir : '',
    savedCount: saved,
    note: noteBits.join('；'),
  }

  // 写磁盘缓存，下次直接读（只在图片确实落盘成功时缓存，避免把远程 url 当持久结果）
  if (saved > 0) {
    try {
      mkdirSync(dir, { recursive: true })
      writeFileSync(metaPath(sn), JSON.stringify(result), 'utf8')
    } catch (e) {}
  }
  return result
}
