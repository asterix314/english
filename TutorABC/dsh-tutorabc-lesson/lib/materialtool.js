// tutorabc_material：按 sessionSn 抓一节课的素材（幻灯片、教师备注、学生档案）。
//
// 为什么要它：备课第一步是拿到 11 张幻灯片和教师备注。手工做要打开网页、
// 翻出 URL、复制一堆参数。有了这个工具，agent 只要一个 sessionSn。
//
// 数据来源（实测确认）：POST {API_ROOT}/css/materialPreview/getPreview
//   body 必须带全 10 个字段，少一个就 200 但 data 为空（不报错，很难发现）：
//   sessionSn / sst / materialId / compStatus / duration / sessionLocation /
//   classType / sessionKindSn / lobbySn / sn
//   sst、classType、sessionKindSn、duration 都来自课表行；缺了给站点默认值。
//
// 坑：幻灯片 URL 后缀是 .png，但实际字节是 JPEG。直接按 .png 保存，
// 读图工具会报「扩展名与实际格式不符」，所以统一存 .jpg。
import { mkdirSync, writeFileSync } from 'node:fs'
import { join } from 'node:path'
import { runEval, resolveMoli, SESSION_PAGE } from './moli.js'
import { asPage, parseJson } from './pagestate.js'
import { materialScript } from './materialscript.js'
import { materialPaths, normalizeClient, normalizeMaterial, renderMaterialText } from './material.js'

const text = (value) => [{ type: 'text', text: value }]

function loginHint() {
  return [
    '登录态已过期，需要重新登录一次。',
    '',
    '调用 tutorabc_login 即可（它用环境变量 TUTORABC_EMAIL / TUTORABC_PASSWORD 登录，不碰对话里的密码）。',
    '如果它返回「需要验证码」，就在自己的浏览器里手动登录一次。',
  ].join('\n')
}

// 素材接口对参数很挑：缺字段会静默返回空 data，所以这里把能补的都补上
function buildRequest({ sessionSn, sst, materialId, duration, sessionLocation, classType, sessionKindSn, lobbySn, sn }) {
  const num = (v, fallback) => {
    const n = Number(v)
    return Number.isFinite(n) ? n : fallback
  }
  return {
    sessionSn: num(sessionSn, sessionSn),
    sst: num(sst, -1),
    materialId: num(materialId, 0),
    compStatus: 'abc',
    duration: num(duration, 45),
    sessionLocation: num(sessionLocation, 1),
    classType: num(classType, 1),
    sessionKindSn: num(sessionKindSn, 1),
    lobbySn: lobbySn ?? 'null',
    sn: num(sn, num(sessionSn, 0)),
  }
}

export const materialTool = {
  name: 'tutorabc_material',
  description:
    '抓一节课的备课素材：幻灯片图片（下载到本地）、教师备注、学生档案。给 sessionSn 和 materialId（都能从 tutorabc_upcoming 拿到）。幻灯片存到工作区并返回本地路径；教师备注按页返回纯文本。登录态来自 moli profile，不读密码。',
  parameters: {
    type: 'object',
    additionalProperties: false,
    required: ['sessionSn'],
    properties: {
      sessionSn: { type: 'string', description: '课程 id，从 tutorabc_upcoming 的 sessionSn 取。' },
      materialId: { type: 'string', description: '课件 id，从 tutorabc_upcoming 的 materialId 取。' },
      sst: { type: 'string', description: '课表行的 sstNumber，默认 -1。' },
      duration: { type: 'string', description: '课时分钟数，默认 45。' },
      classType: { type: 'string', description: '课表行的 classType，默认 1。' },
      sessionKindSn: { type: 'string', description: '课表行的 sessionKindSn，默认 1。' },
      sn: { type: 'string', description: '课表行的 sn（排课行 id），默认等于 sessionSn。' },
      outDir: {
        type: 'string',
        description:
          '幻灯片保存目录（绝对路径，或相对 Host 进程 cwd）。不给就用环境变量 TUTORABC_LESSON_DIR，再不给才用 <cwd>/lessons/<sessionSn>/slides。' +
          '注意 Host 的 cwd 通常不是会话工作区，想放工作区请显式传绝对路径。',
      },
      download: { type: 'boolean', description: '是否下载幻灯片，默认 true。只要元数据时设 false 更快。' },
    },
  },
  timeoutMs: 300_000,
  output: {
    schema: {
      type: 'object',
      additionalProperties: false,
      required: ['ok', 'title', 'slideCount', 'noteCount', 'slides', 'notes'],
      properties: {
        ok: { type: 'boolean' },
        title: { type: 'string' },
        slideCount: { type: 'integer' },
        noteCount: { type: 'integer' },
        slides: {
          type: 'array',
          items: {
            type: 'object',
            additionalProperties: false,
            required: ['page', 'path', 'url'],
            properties: { page: { type: 'integer' }, path: { type: 'string' }, url: { type: 'string' } },
          },
        },
        notes: {
          type: 'array',
          items: {
            type: 'object',
            additionalProperties: false,
            required: ['page', 'text'],
            properties: { page: { type: 'integer' }, text: { type: 'string' } },
          },
        },
        student: { type: 'string' },
        // DSH 的 schema 只接受单一 type 字符串（类型数组会让整个插件加载失败）。
        // 对象或 null 用 oneOf 表达；属性约束写在对象分支里。
        client: {
          oneOf: [
            {
              type: 'object',
              additionalProperties: false,
              properties: {
                clientSn: { type: 'string' },
                name: { type: 'string' },
                level: { type: 'string' },
                age: { type: 'string' },
                gender: { type: 'string' },
                tags: { type: 'array', items: { type: 'string' } },
                interests: { type: 'array', items: { type: 'string' } },
                prefer: { type: 'array', items: { type: 'string' } },
                dislike: { type: 'array', items: { type: 'string' } },
                sessions: {
                  type: 'object',
                  additionalProperties: false,
                  properties: { total: { type: 'integer' }, withYou: { type: 'integer' } },
                },
                comments: {
                  type: 'array',
                  items: {
                    type: 'object',
                    additionalProperties: false,
                    properties: {
                      date: { type: 'string' },
                      conName: { type: 'string' },
                      comment: { type: 'string' },
                    },
                  },
                },
                taSuggestions: {
                  type: 'array',
                  items: {
                    type: 'object',
                    additionalProperties: false,
                    properties: {
                      date: { type: 'string' },
                      conName: { type: 'string' },
                      content: { type: 'string' },
                      tags: { type: 'array', items: { type: 'string' } },
                    },
                  },
                },
                rating: { type: 'object' },
                knowledge: { type: 'object' },
                points: { type: 'array', items: { type: 'object' } },
              },
            },
            { type: 'null' },
          ],
        },
        // 一节课有多位学生时，这里是全部学生；client 只是第一位（兼容旧字段）。
        clients: {
          type: 'array',
          items: {
            type: 'object',
            additionalProperties: false,
            properties: {
              clientSn: { type: 'string' },
              name: { type: 'string' },
              level: { type: 'string' },
              age: { type: 'string' },
              gender: { type: 'string' },
              tags: { type: 'array', items: { type: 'string' } },
              interests: { type: 'array', items: { type: 'string' } },
              prefer: { type: 'array', items: { type: 'string' } },
              dislike: { type: 'array', items: { type: 'string' } },
              sessions: {
                type: 'object',
                additionalProperties: false,
                properties: { total: { type: 'integer' }, withYou: { type: 'integer' } },
              },
              comments: {
                type: 'array',
                items: {
                  type: 'object',
                  additionalProperties: false,
                  properties: {
                    date: { type: 'string' },
                    conName: { type: 'string' },
                    comment: { type: 'string' },
                  },
                },
              },
              taSuggestions: {
                type: 'array',
                items: {
                  type: 'object',
                  additionalProperties: false,
                  properties: {
                    date: { type: 'string' },
                    conName: { type: 'string' },
                    content: { type: 'string' },
                    tags: { type: 'array', items: { type: 'string' } },
                  },
                },
              },
              rating: { type: 'object' },
              knowledge: { type: 'object' },
              points: { type: 'array', items: { type: 'object' } },
            },
          },
        },
        savedTo: { type: 'string' },
        note: { type: 'string' },
      },
    },
    render: (_args, value) => text(renderMaterialText(value)),
  },

  async execute(args) {
    const base = { ok: false, title: '', slideCount: 0, noteCount: 0, slides: [], notes: [] }
    const sessionSn = String(args?.sessionSn ?? '').trim()
    if (sessionSn === '') return { ...base, note: '缺少 sessionSn。先用 tutorabc_upcoming 查课表拿到它。' }

    const moliPath = await resolveMoli()
    if (moliPath === null) {
      return { ...base, note: '找不到 moli。设置 TUTORABC_MOLI 指向可执行文件，或把它放进 PATH。' }
    }

    const req = buildRequest({ ...args, sessionSn })

    const result = await runEval(moliPath, materialScript(req), {
      disablePageJs: true,
      wait: 'domcontentloaded',
      delayMs: 400,
      page: SESSION_PAGE,
      timeoutMs: 180_000,
    })
    if (!result.ok) {
      return {
        ...base,
        note: `打开素材页失败：${result.error}${result.stderr ? `（moli stderr：${result.stderr.slice(-300)}）` : ''}`,
      }
    }

    const page = asPage(parseJson(result.stdout))
    if (page.token === '') {
      return { ...base, note: `${loginHint()}${page.error ? `\n（页面提示：${page.error}）` : ''}` }
    }
    if (page.api === null) {
      return { ...base, note: `登录态在，但素材请求没发出去：${page.error || '原因未知'}` }
    }

    const api = page.api
    if (api.code === 10501 || api.code === 10502) {
      return { ...base, note: `${loginHint()}\n\n接口原话：${api.message || api.code}` }
    }
    if (!api.success || !api.data) {
      return {
        ...base,
        note:
          `素材接口没有返回数据（code=${api.code ?? 'null'}${api.message ? `，${api.message}` : ''}）。` +
          '常见原因：materialId 或 sessionSn 不对，或者这节课没有课件。',
      }
    }

    const material = normalizeMaterial(api.data)
    // 一节课可能有多位学生：clients 是完整列表，client 保留第一位（兼容旧字段）
    const rawClients = Array.isArray(page.clients) ? page.clients : []
    const clients = rawClients.map((c) => ({ ...normalizeClient(c), clientSn: c?.clientSn || '' })).filter((c) => c && c.name)
    const client = clients.length ? clients[0] : null
    const wantDownload = args?.download !== false
    const dir = materialPaths(args?.outDir, sessionSn).dir

    let slides = material.slides.map((url, index) => ({ page: index + 1, path: '', url }))

    if (wantDownload && slides.length > 0) {
      try {
        mkdirSync(dir, { recursive: true })
      } catch (e) {
        return { ...base, note: `无法创建目录 ${dir}：${e.message}` }
      }
      // 图片 base64 已随页面脚本一起返回，这里只负责落盘
      const images = Array.isArray(page.images) ? page.images : []
      let failed = 0
      slides = slides.map((slide, index) => {
        const b64 = images[index]
        if (typeof b64 !== 'string' || b64 === '') {
          failed++
          return slide
        }
        const file = join(dir, `slide-${String(index + 1).padStart(2, '0')}.jpg`)
        try {
          writeFileSync(file, Buffer.from(b64, 'base64'))
          return { ...slide, path: file }
        } catch {
          failed++
          return slide
        }
      })
      if (failed > 0 && failed === slides.length) {
        return {
          ...base,
          title: material.title,
          slideCount: slides.length,
          noteCount: material.notes.length,
          slides,
          notes: material.notes,
          student: material.student,
          clients,
          client,
          note: '素材元数据拿到了，但幻灯片一张都没下载成功。可能是图片域名需要额外鉴权。',
        }
      }
    }

    return {
      ok: true,
      title: material.title,
      slideCount: slides.length,
      noteCount: material.notes.length,
      slides,
      notes: material.notes,
      student: material.student,
      clients,
      client,
      savedTo: wantDownload ? dir : '',
      note: material.notes.length === 0 ? '这份课件没有教师备注（materialNoteList 为空）。' : '',
    }
  },
}
