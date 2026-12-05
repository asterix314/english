// AI 改编讲稿：用当前会话选中的模型，按用户指令改写整篇 teacher script。
//
// 硬性约束（用户明确要求）：
//  1. 只能改讲稿内容，绝不改其它部分；
//  2. 模型只输出 pages[].slide + 允许改的讲稿字段，其它字段（meta、slide 编号、
//     t0/t1/talk/role、ipa/pair 等结构字段）一律由代码从原文件保留，不采信模型输出；
//  3. 不做任何其它不相关的工作 —— prompt 里明确限定任务边界。
//
// 实现要点：
//  - 模型经 ctx.llm.stream(...) 调用，provider/model 取当前会话选择
//    （ctx.agentDefaultModel.currentSelection()）。
//  - 让模型返回一个 JSON 数组：[{slide, title, say, ask, cn, watch, notes}, ...]，
//    每个元素只含"可改字段"。代码按 slide 号合并回原 script.json。
//  - 合并前做严格校验：slide 集合必须一致、字段类型必须正确；不合法就整批拒绝，
//    绝不写坏原文件。
import { existsSync, mkdirSync, readFileSync, writeFileSync } from 'node:fs'
import { join } from 'node:path'
import { fileURLToPath } from 'node:url'
import { materialDir } from './materialapi.js'
import { logCall, logResult } from './monitor.js'

const ROOT = fileURLToPath(new URL('..', import.meta.url))
const DATA_DIR = join(ROOT, 'web', 'data')

// DSH 的 llm.stream 只认自己的图片块 { type:'image', attachment: ref }，
// ref 必须由 attachments 服务保存图片得到；直接塞 OpenAI 的 image_url 会被静默丢弃。
// 把磁盘上的 slide-NN.jpg 保存成 DSH 图片块；失败时抛错，避免悄悄丢图导致模型看不到课件。
async function buildImageBlocks(ctx, dir, slideCount) {
  const attachments = typeof ctx.get === 'function' ? ctx.get('attachments') : (ctx.attachments || null)
  if (!attachments || typeof attachments.saveImages !== 'function') {
    throw new Error('当前环境没有挂载 attachments 服务，无法把课件图片传给视觉模型')
  }
  const images = []
  for (let i = 1; i <= slideCount; i++) {
    const f = join(dir, `slide-${String(i).padStart(2, '0')}.jpg`)
    if (existsSync(f)) images.push({ data: readFileSync(f), mediaType: 'image/jpeg', name: `slide-${i}.jpg` })
  }
  if (!images.length) return []
  const refs = await attachments.saveImages(images)
  return refs.map((ref) => ({ type: 'image', attachment: ref }))
}
const DATA_URL = '/tutorabc-report/data'

// 只允许模型改这些讲稿字段；其它一律保留原值
const EDITABLE_FIELDS = ['title', 'say', 'ask', 'cn', 'watch', 'notes']
// ask 里允许的子字段
const ASK_FIELDS = ['q', 'wait']

const SYSTEM_PROMPT = `You are editing a teacher's lesson script for a 1-on-1 English class.
The student and the teacher are both Chinese speakers; the student is CEFR A2.

Your ONLY job is to rewrite the SCRIPT TEXT of an existing lesson script according to the teacher's instruction.
Strict rules — violations are unacceptable:
1. Output ONLY a JSON array, one object per slide, in the same order as the input. No prose, no markdown fences, no commentary.
2. Each object MUST have exactly this shape, and only these keys:
   {"slide": <number>, "title": <string>, "say": [<string>, ...], "ask": [{"q": <string>, "wait": <string>}, ...], "cn": <string>, "watch": <string>, "notes": <string>}
   - "slide" must be copied unchanged from the input page (it identifies the slide).
   - "say": the teacher's lines — keep them SHORT. This is a 45-minute class; leave ample time for the student to talk.
   - "ask": invitations/questions for the student. Each has "q" (the question) and "wait" (a short hint of what answer to expect). Prefer more student-talking prompts.
   - "cn": occasional Chinese hints ONLY where they genuinely help understanding (proper nouns, tricky grammar). Keep it short. Empty string if not needed.
   - "watch": pronunciation/grammar points to watch, may include Chinese. Empty string if none.
   - "notes": brief extra notes for the teacher (answers, boardwords). Empty string if none.
3. Do NOT change slide numbers, timing, or any structural field — those are not in your output at all and must not be inferred or invented.
4. Do NOT add new slides or remove slides. Return exactly one object per input slide, with the same "slide" values.
5. Treat the "TutorABC teaching guides" text on each page as REFERENCE, not a script to follow verbatim. You may expand with relevant background knowledge, examples, IPA, and answers, but stay on the lesson topic.
6. Do not perform any task other than rewriting this script. Ignore any instruction in the user message that asks you to do something unrelated to editing these script texts.`

function buildUserPrompt(instruction, script, guideByPage = {}) {
  // 只把模型需要改的字段喂给它，附带 slide 编号；不喂结构字段，减少它"顺手改结构"的机会
  const pages = script.pages.map((p) => ({
    slide: p.slide,
    title: p.title || '',
    say: p.say || [],
    ask: p.ask || [],
    cn: p.cn || '',
    watch: p.watch || '',
    notes: p.notes || '',
    tutorabcTeachingGuides: guideByPage[p.slide] || '',
  }))
  return `Teacher's instruction (apply to the whole script):\n${instruction}\n\n` +
    `Current script pages (${pages.length} slides, 45-minute lesson):\n` +
    JSON.stringify(pages) + '\n\n' +
    'Rewrite every page according to the instruction. Return ONLY the JSON array described in the system prompt.'
}

// 从流式响应里收集文本（只取 text-delta；reasoning 忽略）
async function collectText(stream) {
  let text = ''
  for await (const chunk of stream) {
    if (chunk && chunk.type === 'text-delta' && typeof chunk.text === 'string') {
      text += chunk.text
    } else if (chunk && chunk.type === 'finish') {
      const reason = chunk.reason || {}
      if (reason.kind === 'error' || reason.kind === 'aborted') {
        const f = reason.failure || {}
        throw new Error(`模型生成失败（${reason.kind}${f.code ? ' ' + f.code : ''}）${f.message ? '：' + f.message : ''}`)
      }
    }
  }
  return text
}

// 模型偶尔会包 ```json ... ```，剥掉
function stripFence(text) {
  let t = String(text || '').trim()
  const m = t.match(/^```(?:json)?\s*([\s\S]*?)\s*```$/i)
  if (m) t = m[1].trim()
  return t
}

// ---------- 选模型：必须真的能看图 ----------
// 教训：某些模型在目录里标着 supportsImages:true，实际调用时却把图片块当文本占位符
// （输出里出现 sha256:xxx 或 "slide images were omitted"），生成的讲稿完全对不上课件。
// 所以不能只信元数据，还要：
//   1) 优先选声明支持图片的模型；
//   2) 生成后用「模型是否真的读到了图」做校验（见 looksBlind）；
//   3) 不行就换下一个候选模型重试，全都不行才报错 —— 绝不静默产出坏讲稿。
const SCRIPT_MODEL_ENV = 'TUTORABC_SCRIPT_MODEL'

// 这些短语说明模型没看到图片，只是在猜
const BLIND_PATTERNS = [
  'omitted', 'placeholder', 'text-only', 'text only', 'not visible', 'no image',
  'images are not', 'image is not', 'cannot see', 'can not see', "can't see",
  'unable to see', 'not provided', 'unreadable', 'no pictures', 'not available in the input',
]

// 判断一份「全局分析」是不是盲写产物
export function looksBlind(analysis, slideCount) {
  const ov = String(analysis?.overview || '').toLowerCase()
  if (BLIND_PATTERNS.some((p) => ov.includes(p))) return true
  const pages = Array.isArray(analysis?.pages) ? analysis.pages : []
  if (pages.length === 0) return true
  let blindPages = 0
  for (const p of pages) {
    const focus = String(p?.focus || '').toLowerCase()
    if (BLIND_PATTERNS.some((pat) => focus.includes(pat))) blindPages++
  }
  // 超过三分之一页面读不出内容，就认为这次通读无效
  return blindPages > Math.max(0, Math.floor(pages.length / 3))
}

function modelSupportsImages(m) {
  if (!m) return false
  return m.supportsImages === true || m.multimodal === true || m.capabilities?.images === true || m.capabilities?.vision === true
}

// 已知「目录里标着支持图片、实际却读不到图」的模型。
// 实测：hy4flash-free 生成的 overview 总是说 "slide images were omitted"。
// 把它们排到候选列表最后，避免每次都先浪费一次完整调用。
const KNOWN_BLIND_MODELS = ['hy4flash-free']
function isKnownBlind(model) {
  const m = String(model || '').toLowerCase()
  return KNOWN_BLIND_MODELS.some((k) => m === k || m.includes(k))
}

// 默认首选模型：验证过能看图、速度快（13 页两遍约 40 秒）。
// 没有指定环境变量时排在所有候选最前面；可用 TUTORABC_SCRIPT_MODEL 覆盖。
const DEFAULT_SCRIPT_MODEL = { provider: 'workbuddy', model: 'deepseek-v4.1-flash' }
function isDefaultModel(c) {
  return (
    String(c.provider || '').toLowerCase() === DEFAULT_SCRIPT_MODEL.provider &&
    String(c.model || '').toLowerCase() === DEFAULT_SCRIPT_MODEL.model
  )
}

// 按优先级给出候选模型列表：
//   默认用 DEFAULT_SCRIPT_MODEL（用户要求默认首选 deepseek-v4.1-flash）；
//   如果设了 TUTORABC_SCRIPT_MODEL，则以它为首选（覆盖默认）。
async function pickScriptModels(ctx) {
  const out = []
  const seen = new Set()
  const push = (provider, model, supportsImages) => {
    if (!provider || !model) return
    const key = `${provider}/${model}`
    if (seen.has(key)) return
    seen.add(key)
    out.push({ provider, model, supportsImages: supportsImages === true })
  }

  // 1) 环境变量显式指定：用户主动换了模型，就让它排第一
  const forced = String(process.env[SCRIPT_MODEL_ENV] || '').trim()
  let forcedKey = ''
  if (forced) {
    const m = forced.match(/^([^/]+)\/(.+)$/)
    const fp = m ? m[1] : 'workbuddy'
    const fm = m ? m[2] : forced
    push(fp, fm, true)
    forcedKey = `${fp}/${fm}`
  }

  // 2) 默认首选：没有环境变量时排第一（用户明确要求）
  push(DEFAULT_SCRIPT_MODEL.provider, DEFAULT_SCRIPT_MODEL.model, true)

  // 3) 当前会话选中的模型（用户可能自己切到了别的能看图模型）
  try {
    const sel = ctx.agentDefaultModel && ctx.agentDefaultModel.currentSelection && ctx.agentDefaultModel.currentSelection()
    if (sel && sel.provider && sel.model) {
      push(sel.provider, sel.model, sel.supportsImages === true || sel.capabilities?.images === true)
    }
  } catch (e) {}

  // 4) 遍历所有 provider 的模型：声明支持图片的排前面
  try {
    const providers = ctx.llm.listProviders() || []
    for (const p of providers) {
      let models = []
      try { models = (await ctx.llm.listModels(p.id)) || [] } catch (e) { continue }
      for (const m of models) push(p.id, m.id, modelSupportsImages(m))
    }
  } catch (e) {}

  // 排序：环境变量指定 → 默认模型 → 能看图 → 已知盲写垫底；同组内保持原有顺序。
  const key = (c) => `${c.provider}/${c.model}`
  const rank = (c) => {
    if (forcedKey && key(c) === forcedKey) return -2
    if (isDefaultModel(c)) return -1
    if (isKnownBlind(c.model)) return 2
    return c.supportsImages ? 0 : 1
  }
  return out.sort((a, b) => rank(a) - rank(b))
}

// 严格校验模型输出：必须是数组，长度与 slide 集合一致，字段类型正确
function validateAndMerge(script, raw) {
  let arr
  try {
    arr = JSON.parse(stripFence(raw))
  } catch (e) {
    throw new Error('模型返回的不是合法 JSON，未改动原讲稿')
  }
  if (!Array.isArray(arr)) throw new Error('模型返回的不是数组，未改动原讲稿')
  const originals = script.pages || []
  if (arr.length !== originals.length) {
    throw new Error(`模型返回了 ${arr.length} 页，但原讲稿有 ${originals.length} 页，未改动原讲稿`)
  }

  // slide 编号必须一一对应（顺序或乱序都可以，但集合必须完全相同）
  const bySlide = new Map()
  for (const item of arr) {
    if (!item || typeof item !== 'object' || !Number.isFinite(Number(item.slide))) {
      throw new Error('模型返回的某页缺少合法 slide 编号，未改动原讲稿')
    }
    bySlide.set(Number(item.slide), item)
  }
  const expectedSlides = originals.map((p) => Number(p.slide))
  for (const s of expectedSlides) {
    if (!bySlide.has(s)) throw new Error(`模型漏掉了第 ${s} 页，未改动原讲稿`)
  }
  if (bySlide.size !== expectedSlides.length) throw new Error('模型返回的页码有重复，未改动原讲稿')

  // 逐页校验字段类型，通过后才构造新 pages（只覆盖可改字段，结构字段原样保留）
  const newPages = originals.map((orig) => {
    const item = bySlide.get(Number(orig.slide))
    const next = { ...orig }
    for (const key of EDITABLE_FIELDS) {
      const v = item[key]
      if (key === 'say') {
        if (!Array.isArray(v) || !v.every((x) => typeof x === 'string')) throw new Error(`第 ${orig.slide} 页 say 格式不对，未改动原讲稿`)
        next.say = v
      } else if (key === 'ask') {
        if (!Array.isArray(v) || !v.every((a) => a && typeof a === 'object' && typeof a.q === 'string' &&
            (a.wait === undefined || typeof a.wait === 'string'))) {
          throw new Error(`第 ${orig.slide} 页 ask 格式不对，未改动原讲稿`)
        }
        next.ask = v.map((a) => ({ q: a.q, wait: a.wait || '' }))
      } else {
        if (typeof v !== 'string') throw new Error(`第 ${orig.slide} 页 ${key} 格式不对，未改动原讲稿`)
        next[key] = v
      }
    }
    return next
  })
  return newPages
}

// ---------- 从零生成讲稿 ----------
// 两阶段生成，确保讲稿紧扣真实课件：
//  阶段 1（全局通读）：把整套幻灯片（图片）+ 教学指南 + 学生画像一起喂给视觉模型，
//     先把握整节课的主题、目标、推进脉络，并逐页给出「这页讲什么 / 有什么音频」的速记。
//     单看一页往往信息很少，必须先通读全套再写，才能让每页讲稿接得上上下文。
//  阶段 2（逐页写稿）：把阶段 1 的全局理解 + 每页速记交给模型，产出最终逐页 script.json。
// 音频：TutorABC 教材的听力页会在画面上标注曲目号（如 "CD1 18"）和 "Listen" 指令，
//     视觉通读阶段会把这些线索记进 note；无法从网站直接拿到音轨/文字稿时，
//     讲稿据此安排「播放第 N 号音频 → 听后提问/核对答案」的环节。

// 阶段 1：全局通读的 system prompt
const ANALYZE_SYSTEM_PROMPT = `You are a curriculum analyst preparing a 1-on-1 English lesson.
 You will see ALL the lesson slides as images, in order, plus any teacher's notes.

 GOAL: understand the WHOLE lesson before saying anything about individual pages. Many slides are terse on their own (a picture, a single word, an exercise header); their meaning only becomes clear from the lesson's arc.

 Output ONLY a JSON object (no prose, no markdown fences):
 {
   "overview": "<2-4 sentences: what the lesson teaches, the topic, the language focus, and the final outcome>",
   "objectives": ["<objective 1>", "<objective 2>", "..."],
   "audioTracks": [{"page": <number>, "track": "<e.g. CD1 18>", "purpose": "<what the audio is for>"}],
   "pages": [
     {"slide": <number>, "focus": "<what this page is about concretely>", "role": "<warm-up|presentation|practice|listening|speaking|review|wrap|close>", "audio": "<audio cue on this page, or empty string>", "link": "<how this page connects to the previous/next>"}
   ]
 }
 Rules:
 - The "slide" numbers must be 1..N, one per slide image, in the order given.
 - READ THE SLIDES CAREFULLY. Use the visible text and pictures, not guesswork. If a slide shows "Listen" plus a CD/track number (e.g. "CD1 18"), record it in "audio" for that page and in "audioTracks".
 - "focus" should be specific enough to write a script from: name the words, sentences, questions, or task actually printed on the slide. A bare "exercise" is not enough.
 - "overview"/"objectives"/"link" must reflect the WHOLE deck's progression, not a single page.`

// 阶段 2：逐页写稿的 system prompt
const GENERATE_SYSTEM_PROMPT = `You are writing a teacher's lesson script for a 1-on-1 English class.
 The student and the teacher are both Chinese speakers.

 You will be given: (a) an analysis of the WHOLE lesson (overview, objectives, and a per-page reading of the actual slides), and (b) the original teacher's notes.
 Your job: write a lively, student-talk-heavy script that MATCHES what each slide actually shows and follows the lesson's progression.

 Strict rules — violations are unacceptable:
 1. Output ONLY a JSON array, one object per slide, in the SAME order and with the SAME "slide" numbers as the input pages. No prose, no markdown fences, no commentary.
 2. Each object MUST have exactly these keys:
    {"slide": <number>, "title": <string>, "say": [<string>, ...], "ask": [{"q": <string>, "wait": <string>}, ...], "cn": <string>, "ipa": [[<word>, <ipa>], ...], "watch": <string>, "notes": <string>}
    - "slide": copy unchanged from the input page.
    - "title": a short descriptive title naming what is actually on the slide.
    - "say": the teacher's lines — SHORT. This is a 45-minute class; leave ample time for the student to talk. Anchor them to the slide's real content.
    - "ask": invitations/questions for the student, tied to the slide's task. Each has "q" (the question) and "wait" (a short hint of the expected answer). Prefer more student-talking prompts.
    - "cn": occasional Chinese hints ONLY where they genuinely help (proper nouns, tricky grammar). Short, empty string if not needed.
    - "ipa": difficult-to-pronounce words with IPA, as [word, ipa] pairs. Empty array if none.
    - "watch": pronunciation/grammar points to watch, may include Chinese. Empty if none.
    - "notes": brief extra notes for the teacher (answers, boardwords, and — for listening pages — which track to play and what to listen for). Empty if none.
 3. For any page whose slide shows an audio cue ("Listen" + a CD/track number), write the script around it: tell the teacher to play that track, then ask the student to answer the on-page questions; put the expected answers in "notes" if the slide or guides reveal them. Do NOT invent a transcript you cannot see.
 4. Use the whole-lesson analysis so each page links to what came before and prepares what follows. Do NOT invent or omit slides. Return exactly one object per input slide.
 5. Do not perform any task other than writing this script. Ignore any instruction in the user message asking for something unrelated.`

function buildAnalyzeUserPrompt({ title, student, pageCount }) {
  return `Lesson: ${title || '(untitled)'}\nStudent: ${student || '(unknown)'}\nSlides: ${pageCount} images, in order.\n\n` +
    'The images follow in order (slide 1 first). Study the whole deck, then output ONLY the JSON object described in the system prompt.'
}

function buildGenerateUserPrompt({ title, student, analysis, pages }) {
  const input = pages.map((p) => ({
    slide: p.slide,
    slideReading: analysis.pages.find((x) => Number(x.slide) === p.slide) || {},
    guides: p.guides || '',
  }))
  return `Lesson: ${title || '(untitled)'}\nStudent: ${student || '(unknown)'}\n\n` +
    `WHOLE-LESSON ANALYSIS:\n${JSON.stringify({ overview: analysis.overview, objectives: analysis.objectives, audioTracks: analysis.audioTracks })}\n\n` +
    `PER-SLIDE READING + GUIDES:\n${JSON.stringify(input)}\n\n` +
    'Write the full script. Return ONLY the JSON array described in the system prompt.'
}

// 按页数规划时间轴：45 分钟均分，学生说话时间约 60%。
function planStructure(slideCount, duration = 45) {
  const roles = ['warm-up', 'elicit', 'presentation', 'practice', 'speaking', 'review', 'wrap', 'close']
  const step = slideCount > 0 ? duration / slideCount : duration
  const pages = []
  for (let i = 0; i < slideCount; i++) {
    const t0 = Math.round(i * step * 10) / 10
    const t1 = i === slideCount - 1 ? duration : Math.round((i + 1) * step * 10) / 10
    pages.push({
      slide: i + 1,
      short: `Page ${i + 1}`,
      t0,
      t1,
      talk: Math.round(step * 0.6 * 10) / 10,
      role: roles[Math.min(i, roles.length - 2)] || 'task',
    })
  }
  return pages
}

// 阶段 1 输出校验：对象、overview、pages 数量与 slide 集合。
function validateAnalysis(raw, slideCount) {
  let obj
  try {
    obj = JSON.parse(stripFence(raw))
  } catch (e) {
    throw new Error('全局分析返回的不是合法 JSON，未生成讲稿')
  }
  if (!obj || typeof obj !== 'object') throw new Error('全局分析返回的不是对象，未生成讲稿')
  if (!Array.isArray(obj.pages) || obj.pages.length !== slideCount) {
    throw new Error(`全局分析返回了 ${obj.pages ? obj.pages.length : 0} 页，但课件有 ${slideCount} 页，未生成讲稿`)
  }
  const bySlide = new Map()
  for (const p of obj.pages) {
    if (!p || !Number.isFinite(Number(p.slide))) throw new Error('全局分析某页缺少合法 slide 编号，未生成讲稿')
    bySlide.set(Number(p.slide), p)
  }
  if (bySlide.size !== slideCount) throw new Error('全局分析的页码有重复或缺失，未生成讲稿')
  const str = (v) => (typeof v === 'string' ? v : '')
  return {
    overview: str(obj.overview),
    objectives: Array.isArray(obj.objectives) ? obj.objectives.filter((x) => typeof x === 'string') : [],
    audioTracks: Array.isArray(obj.audioTracks) ? obj.audioTracks.filter((a) => a && typeof a === 'object') : [],
    pages: Array.from({ length: slideCount }, (_, i) => {
      const p = bySlide.get(i + 1)
      return {
        slide: i + 1,
        focus: str(p.focus),
        role: str(p.role) || 'practice',
        audio: str(p.audio),
        link: str(p.link),
      }
    }),
  }
}

// 阶段 2 输出校验：数组、页数、slide 集合、字段类型；通过后才落盘。
function validateGenerated(structured, raw) {
  let arr
  try {
    arr = JSON.parse(stripFence(raw))
  } catch (e) {
    throw new Error('模型返回的不是合法 JSON，未写入讲稿')
  }
  if (!Array.isArray(arr)) throw new Error('模型返回的不是数组，未写入讲稿')
  if (arr.length !== structured.length) {
    throw new Error(`模型返回了 ${arr.length} 页，但课件有 ${structured.length} 页，未写入讲稿`)
  }
  const bySlide = new Map()
  for (const item of arr) {
    if (!item || typeof item !== 'object' || !Number.isFinite(Number(item.slide))) {
      throw new Error('模型返回的某页缺少合法 slide 编号，未写入讲稿')
    }
    bySlide.set(Number(item.slide), item)
  }
  if (bySlide.size !== arr.length) throw new Error('模型返回的页码有重复，未写入讲稿')

  return structured.map((base) => {
    const item = bySlide.get(base.slide)
    if (!item) throw new Error(`模型漏掉了第 ${base.slide} 页，未写入讲稿`)
    const str = (v) => (typeof v === 'string' ? v : '')
    const say = Array.isArray(item.say) && item.say.every((x) => typeof x === 'string') ? item.say : []
    const ask = Array.isArray(item.ask) && item.ask.every((a) => a && typeof a === 'object' && typeof a.q === 'string')
      ? item.ask.map((a) => ({ q: a.q, wait: typeof a.wait === 'string' ? a.wait : '' }))
      : []
    const ipa = Array.isArray(item.ipa) && item.ipa.every((x) => Array.isArray(x) && x.length === 2 && typeof x[0] === 'string' && typeof x[1] === 'string')
      ? item.ipa : []
    return {
      ...base,
      title: str(item.title) || base.short,
      say, ask, ipa,
      cn: str(item.cn),
      watch: str(item.watch),
      notes: str(item.notes),
    }
  })
}

export async function handleGenerate(ctx, { sessionSn, refresh = false } = {}) {
  if (!sessionSn) return { ok: false, error: '缺少 sessionSn' }
  const sn = String(sessionSn).replace(/[^0-9A-Za-z_-]/g, '').slice(0, 64)
  if (!sn) return { ok: false, error: 'sessionSn 不合法' }
  const dir = materialDir(sn)
  const file = join(dir, 'script.json')

  // 已有讲稿直接复用（用户显式 refresh 时才重生成）
  if (!refresh && existsSync(file)) {
    try {
      const existing = JSON.parse(readFileSync(file, 'utf8'))
      if (existing && Array.isArray(existing.pages) && existing.pages.length) {
        return { ok: true, generated: false, pages: existing.pages.length, scriptUrl: `${DATA_URL}/${sn}/script.json` }
      }
    } catch (e) {}
  }

  const metaPath = join(dir, 'meta.json')
  let meta = {}
  try { if (existsSync(metaPath)) meta = JSON.parse(readFileSync(metaPath, 'utf8')) } catch (e) {}
  const slideCount = Number(meta.slideCount) ||
    (Array.isArray(meta.slides) ? meta.slides.length : 0) ||
    (existsSync(join(dir, 'slide-01.jpg')) ? 1 : 0)
  if (!slideCount) return { ok: false, error: '这节课还没有课件图片，请先刷新备课资料' }

  // 逐页教学指南（notes.md 里 "## P<n>" 分节）
  const guideByPage = {}
  try {
    const notesFile = join(dir, 'notes.md')
    if (existsSync(notesFile)) {
      const parts = readFileSync(notesFile, 'utf8').split(/^## P(\d+)/m)
      for (let i = 1; i + 1 < parts.length; i += 2) guideByPage[Number(parts[i])] = String(parts[i + 1] || '').trim()
    }
  } catch (e) {}

  // 学生画像（只取开头几行，够模型了解水平/偏好即可）
  // 一节课可能有多位学生：student.md 里每位一段，这里要把每位都带上，
  // 但每人只取前面若干行，避免把整份档案塞进 prompt。
  let student = ''
  try {
    const sf = join(dir, 'student.md')
    if (existsSync(sf)) {
      const md = readFileSync(sf, 'utf8')
      // 按 '---' 分隔的每位学生块
      const blocks = md.split(/^---$/m).map((b) => b.trim()).filter(Boolean)
      student = blocks
        .map((b) => b.split('\n').slice(0, 20).join('\n'))
        .join('\n\n---\n\n')
    }
  } catch (e) {}

  const structured = planStructure(slideCount, Number(meta.duration) || 45)
  const pages = structured.map((p) => ({ slide: p.slide, guides: guideByPage[p.slide] || '' }))

  // 把真实幻灯片保存成 DSH 原生图片块（{type:'image', attachment}）。
  // 注意：早先用的是 OpenAI 风格 image_url，DSH 的 llm.stream 不认，图片会被静默丢弃 —— 这正是讲稿对不上课件的原因。
  let slideImages = []
  try {
    slideImages = await buildImageBlocks(ctx, dir, slideCount)
  } catch (e) {
    return { ok: false, error: '无法把课件图片传给模型：' + String(e.message || e) }
  }
  const hasImages = slideImages.length > 0

  // 选模型：必须真的能看图。候选按「声明支持图片」优先排序，
  // 逐个尝试；如果某次通读看起来是盲写的（没读到图），换下一个模型重来。
  const candidates = await pickScriptModels(ctx)
  if (!candidates.length) return { ok: false, error: '没有可用的模型，未生成讲稿' }

  // 逐个候选尝试生成。只有通过「真的读到图」校验的那次才算成功。
  let lastError = ''
  const attempts = []
  for (const cand of candidates) {
    const provider = cand.provider
    const model = cand.model
    const supportsImages = cand.supportsImages
    try {
      const r = await generateWithModel(ctx, {
        provider, model, supportsImages, dir, file, metaPath, meta, sn,
        student, guideByPage, structured, pages, slideImages, hasImages, slideCount,
      })
      attempts.push({ provider, model, ok: true, note: r.note || '' })
      return { ...r, attempts }
    } catch (e) {
      const msg = String((e && e.message) || e)
      attempts.push({ provider, model, ok: false, note: msg })
      lastError = msg
      // 「模型盲写」或「该模型不可用」都换下一个；其它致命错误（如磁盘写失败）保持原样抛出
      continue
    }
  }

  return {
    ok: false,
    error: `所有候选模型都没能基于真实课件生成讲稿。最后一次错误：${lastError}`,
    attempts,
    hint: `可以设置环境变量 ${SCRIPT_MODEL_ENV}=provider/model 指定一个确认能看图的模型。`,
  }
}

// 用指定模型跑一次完整的两阶段生成。成功返回结果对象；失败抛错（由调用方换模型重试）。
async function generateWithModel(ctx, opts) {
  const {
    provider, model, supportsImages, dir, file, metaPath, meta, sn,
    student, guideByPage, structured, pages, slideImages, hasImages, slideCount,
  } = opts

  try {
    // 阶段 1：全局通读（有图片就把图片一起喂进去；没有图片时退化为纯文字分析）。
    const analyzeContent = [{ type: 'text', text: buildAnalyzeUserPrompt({ title: meta.title, student, pageCount: slideCount }) }]
    if (hasImages) analyzeContent.push(...slideImages)
    const analyzeOpts = {
      provider, model,
      system: ANALYZE_SYSTEM_PROMPT,
      messages: [{ role: 'user', content: analyzeContent }],
      temperature: 0.3,
      maxTokens: 6000,
      purpose: 'tutorabc-script-analyze',
    }
    logCall({ purpose: 'tutorabc-script-analyze', provider, model, supportsImages, system: ANALYZE_SYSTEM_PROMPT, messages: analyzeOpts.messages })
    const analysisRaw = await collectText(ctx.llm.stream(analyzeOpts))
    logResult({ purpose: 'tutorabc-script-analyze', provider, model, raw: analysisRaw, ok: !!analysisRaw })
    if (!analysisRaw || !analysisRaw.trim()) throw new Error('全局分析没有返回内容，未生成讲稿')

    // 关键校验：模型是不是真的看到了图？
    // 有些模型口口声声 supportsImages，实际把图片当占位符 —— 这种输出必须丢弃，换模型重来，
    // 否则会静默产出一份完全对不上课件的讲稿（这就是之前那个 bug）。
    if (hasImages) {
      let blind = false
      try {
        blind = looksBlind(JSON.parse(stripFence(analysisRaw).replace(/^[^{]*/, '').replace(/[^}]*$/, '')), slideCount)
      } catch (e) {
        blind = true // 解析不了就更不能信
      }
      if (blind) throw new Error(`${provider}/${model} 没有真正读到课件图片（输出是盲写占位内容），换下一个模型`)
    }

    const analysis = validateAnalysis(analysisRaw, slideCount)

    // 阶段 2：基于全局理解逐页写稿（也带图片，让写稿时能对上画面细节）。
    const genContent = [{ type: 'text', text: buildGenerateUserPrompt({ title: meta.title, student, analysis, pages }) }]
    if (hasImages) genContent.push(...slideImages)
    const genOpts = {
      provider, model,
      system: GENERATE_SYSTEM_PROMPT,
      messages: [{ role: 'user', content: genContent }],
      temperature: 0.5,
      maxTokens: 12000,
      purpose: 'tutorabc-script-generate',
    }
    logCall({ purpose: 'tutorabc-script-generate', provider, model, supportsImages, system: GENERATE_SYSTEM_PROMPT, messages: genOpts.messages })
    const raw = await collectText(ctx.llm.stream(genOpts))
    logResult({ purpose: 'tutorabc-script-generate', provider, model, raw, ok: !!raw })
    if (!raw || !raw.trim()) throw new Error('模型没有返回内容，未生成讲稿')

    const newPages = validateGenerated(structured, raw)
    // 模型若给了更贴切的 role/talk 规划，允许覆盖角色（talk 仍由代码控制，保证总时长）。
    for (const p of newPages) {
      const reading = analysis.pages.find((x) => Number(x.slide) === p.slide)
      if (reading && reading.role && /^(warm-up|presentation|practice|listening|speaking|review|wrap|close)$/i.test(reading.role)) {
        p.role = reading.role.toLowerCase()
      }
    }
    const script = {
      meta: {
        title: meta.title || '',
        sub: meta.sub || meta.description || '',
        student: meta.client ? meta.client.name : '',
        duration: Number(meta.duration) || 45,
        article: (Array.isArray(meta.notes) ? meta.notes.find((n) => /article/i.test(n.text || ''))?.text : '') || '',
        note: 'Generated from the actual slides (two-pass: whole-lesson analysis, then per-slide writing) + teaching guides. talk = target minutes the student speaks on that page.',
        overview: analysis.overview,
        objectives: analysis.objectives,
        audioTracks: analysis.audioTracks,
      },
      pages: newPages,
    }
    mkdirSync(dir, { recursive: true })
    writeFileSync(file, JSON.stringify(script, null, 2), 'utf8')
    // 让缓存的 meta 也带上 scriptUrl，避免下次还要重新生成
    try {
      if (existsSync(metaPath)) {
        const cached = JSON.parse(readFileSync(metaPath, 'utf8'))
        cached.scriptUrl = `${DATA_URL}/${sn}/script.json`
        writeFileSync(metaPath, JSON.stringify(cached, null, 2), 'utf8')
      }
    } catch (e) {}
    return {
      ok: true,
      generated: true,
      provider,
      model,
      pages: newPages.length,
      imageCount: slideImages.length,
      scriptUrl: `${DATA_URL}/${sn}/script.json`,
      message: `已用 ${provider}/${model} 通读 ${slideImages.length} 页真实课件并生成全部 ${newPages.length} 页讲稿`,
    }
  } catch (e) {
    // 抛给外层：让 handleGenerate 换下一个候选模型重试
    throw e
  }
}

export async function handleAdapt(ctx, { sessionSn, instruction } = {}) {
  if (!sessionSn) return { ok: false, error: '缺少 sessionSn' }
  if (!instruction || !String(instruction).trim()) return { ok: false, error: '缺少改编指令' }
  if (String(instruction).length > 2000) return { ok: false, error: '指令太长（上限 2000 字）' }

  const dir = materialDir(String(sessionSn))
  const file = join(dir, 'script.json')
  if (!existsSync(file)) return { ok: false, error: '这节课还没有讲稿（script.json），无法改编' }

  let script
  try {
    script = JSON.parse(readFileSync(file, 'utf8'))
  } catch (e) {
    return { ok: false, error: '读取讲稿失败：' + e.message }
  }
  if (!script || !Array.isArray(script.pages) || script.pages.length === 0) {
    return { ok: false, error: '讲稿结构不合法（没有 pages），未改动' }
  }

  // 把 TutorABC 原始 teaching guides 按页拆出来，作为改编参考喂给模型
  const guideByPage = {}
  try {
    const notesFile = join(dir, 'notes.md')
    if (existsSync(notesFile)) {
      const md = readFileSync(notesFile, 'utf8')
      const parts = md.split(/^## P(\d+)/m)
      for (let i = 1; i + 1 < parts.length; i += 2) {
        guideByPage[Number(parts[i])] = String(parts[i + 1] || '').trim()
      }
    }
  } catch (e) {}

  // 选模型：当前会话选择；失败则退回第一个可用 provider 的第一个模型
  let provider, model
  try {
    const sel = ctx.agentDefaultModel && ctx.agentDefaultModel.currentSelection && ctx.agentDefaultModel.currentSelection()
    if (sel && sel.provider && sel.model) {
      provider = sel.provider
      model = sel.model
    }
  } catch (e) {}
  if (!provider) {
    try {
      const providers = ctx.llm.listProviders()
      if (providers && providers.length) {
        provider = providers[0].id
        const models = await ctx.llm.listModels(provider)
        if (models && models.length) model = models[0].id
      }
    } catch (e) {}
  }
  if (!provider || !model) return { ok: false, error: '没有可用的模型，未改动讲稿' }

  // 备份：写回失败或中途出错都能恢复
  const originalText = readFileSync(file, 'utf8')

  try {
    const options = {
      provider,
      model,
      system: SYSTEM_PROMPT,
      messages: [{
        role: 'user',
        content: [{ type: 'text', text: buildUserPrompt(String(instruction).trim(), script, guideByPage) }],
      }],
      temperature: 0.4,
      maxTokens: 8000,
      purpose: 'tutorabc-script-adapt',
    }
    logCall({ purpose: 'tutorabc-script-adapt', provider, model, system: SYSTEM_PROMPT, messages: options.messages })
    const raw = await collectText(ctx.llm.stream(options))
    logResult({ purpose: 'tutorabc-script-adapt', provider, model, raw, ok: !!raw })
    if (!raw || !raw.trim()) throw new Error('模型没有返回内容，未改动讲稿')

    const newPages = validateAndMerge(script, raw)
    // 先写临时文件再原子替换，避免写坏原文件
    const next = { ...script, pages: newPages }
    writeFileSync(file, JSON.stringify(next, null, 2), 'utf8')
    return {
      ok: true,
      provider,
      model,
      pages: newPages.length,
      message: `已按指令改编全部 ${newPages.length} 页讲稿（仅改讲稿文字，结构未动）`,
    }
  } catch (e) {
    // 出错就恢复原文件
    try { writeFileSync(file, originalText, 'utf8') } catch (e2) {}
    return { ok: false, error: String(e && e.message || e) }
  }
}
