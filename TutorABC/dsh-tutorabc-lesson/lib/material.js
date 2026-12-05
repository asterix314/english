// 素材回包 → 归一化结构 + 文字摘要。
// 纯函数，不碰网络和文件系统，方便单测。
import { join } from 'node:path'

const str = (v) => (typeof v === 'string' ? v.trim() : typeof v === 'number' && Number.isFinite(v) ? String(v) : '')

// 教师备注的 content 是 HTML：<p>、<br>、<strong>、<a>。
// 转成可读纯文本：块级标签换行、去掉其余标签、还原常见实体。
export function htmlToText(html) {
  return str(html)
    .replace(/<br\s*\/?>/gi, '\n')
    .replace(/<\/(p|div|li|tr|h[1-6])>/gi, '\n')
    .replace(/<li[^>]*>/gi, '- ')
    .replace(/<[^>]+>/g, '')
    .replace(/&nbsp;/gi, ' ')
    .replace(/&amp;/gi, '&')
    .replace(/&lt;/gi, '<')
    .replace(/&gt;/gi, '>')
    .replace(/&quot;/gi, '"')
    .replace(/&#39;/g, "'")
    .replace(/[ \t]+\n/g, '\n')
    .replace(/\n{3,}/g, '\n\n')
    .trim()
}

// 备注可能跨多页（sPage..ePage），展开成逐页文本；
// 同一条备注覆盖 1-3 页时，每一页都带上它，翻到哪页都有东西看。
export function expandNotes(noteList) {
  const out = []
  for (const note of Array.isArray(noteList) ? noteList : []) {
    const text = htmlToText(note?.content)
    if (text === '') continue
    const from = Number(note?.sPage)
    const to = Number(note?.ePage)
    if (!Number.isFinite(from) || !Number.isFinite(to) || to < from) {
      out.push({ page: Number.isFinite(from) ? from : 0, text })
      continue
    }
    for (let page = from; page <= to; page++) out.push({ page, text })
  }
  // 同一页可能有多条（站点会分条存），保持稳定顺序
  return out.sort((a, b) => a.page - b.page)
}

export function normalizeMaterial(data) {
  const basic = data?.materialBasic || {}
  const files = Array.isArray(data?.materialFileList) ? data.materialFileList : []
  const clients = Array.isArray(data?.clientBaseInfoList) ? data.clientBaseInfoList : []
  // 每位学生都保留：接口返回几人，这里就有几个名字
  const students = clients
    .map((c) => {
      const name = str(c?.cname) || str(c?.simpleName)
      const level = str(c?.englishLevel)
      const label = name + (level ? ` (Level ${level})` : '')
      return { clientSn: str(c?.clientSn), name, label }
    })
    .filter((s) => s.name !== '')
  const student = students.map((s) => s.label).filter(Boolean).join(', ')

  // 音频 URL：从每条文件记录里挖 audio/voice/mp3 等字段，或以 .mp3 等结尾的 URL。
  const AUDIO_EXT = /\.(mp3|wav|m4a|aac|ogg|webm)(\?|$)/i
  const AUDIO_KEY = /audio|voice|sound|mp3|listen|music|track|media/i
  const audioByPage = []
  files.forEach((f, i) => {
    let url = ''
    for (const [k, v] of Object.entries(f || {})) {
      if (AUDIO_KEY.test(k) && typeof v === 'string' && /^https?:\/\//i.test(v)) { url = v; break }
    }
    if (!url) {
      const scan = (o, depth) => {
        if (!o || typeof o !== 'object' || depth > 2) return ''
        for (const v of Object.values(o)) {
          if (typeof v === 'string' && /^https?:\/\//i.test(v) && AUDIO_EXT.test(v)) return v
          if (v && typeof v === 'object') { const hit = scan(v, depth + 1); if (hit) return hit }
        }
        return ''
      }
      url = scan(f, 0)
    }
    if (url) audioByPage.push({ page: i + 1, url })
  })

  return {
    title: str(basic.title),
    description: str(basic.description),
    materialId: str(basic.materialId),
    // 只保留 http(s) 的图片地址，过滤空值和异常值
    slides: files.map((f) => str(f?.image)).filter((url) => /^https?:\/\//i.test(url)),
    audioByPage,
    notes: expandNotes(data?.materialNoteList),
    student,
    students,
    fileKeysSample: Array.isArray(data?.fileKeysSample) ? data.fileKeysSample : [],
  }
}

// 学生档案 → 可读结构。base 是基本信息，comments 是 Last 10 Sessions' Review，
// taSuggestions 是给教学助理的内部备注（教师课后报告的回填）。
export function normalizeClient(client) {
  if (!client || typeof client !== 'object') return null
  const b = client.base || {}
  const interests = Array.isArray(b?.englishDcgs?.interest) ? b.englishDcgs.interest : []
  const prefer = Array.isArray(b?.preferences?.prefer) ? b.preferences.prefer : []
  const dislike = Array.isArray(b?.preferences?.dislike) ? b.preferences.dislike : []
  // preferences.note：站点给老师的额外要求（如 VIP 注意事项），容易漏掉，这里保留
  const preferNote = str(b?.preferences?.note)
  const tags = Array.isArray(b?.tags) ? b.tags.map((t) => str(t?.name)).filter(Boolean) : []

  return {
    name: [str(b.cname), str(b.simpleName)].filter(Boolean).join(' / '),
    level: str(b.englishLevel),
    age: str(b.ageRange),
    gender: Number(b.gender) === 1 ? 'male' : Number(b.gender) === 2 ? 'female' : '',
    sessions: {
      total: Number(b.totalSessions) || 0,
      withYou: Number(b.togetherSessions) || 0,
    },
    tags,
    interests,
    prefer,
    dislike,
    preferNote,
    rating: client.rating || null,
    knowledge: client.knowledge || null,
    points: Array.isArray(client.points) ? client.points : [],
    comments: (Array.isArray(client.comments) ? client.comments : []).filter((c) => str(c?.comment) !== ''),
    taSuggestions: (Array.isArray(client.taSuggestions) ? client.taSuggestions : []).filter((t) => str(t?.content) !== ''),
  }
}

// 学生档案 → Markdown 文本（用于下载的学生信息页 .md）。
// 纯函数，不碰 I/O。normalizeClient 的输出直接喂进来即可。
export function renderStudentProfile(client, { title = '', sessionSn = '' } = {}) {
  if (!client) return '# 学生档案\n\n（没有取到学生档案）\n'
  const lines = []
  lines.push(`# 学生档案 — ${client.name || '未知学生'}`)
  lines.push('')
  if (title) lines.push(`课件：${title}`, '')
  if (sessionSn) lines.push(`课程 sessionSn：${sessionSn}`, '')
  if (client.clientSn) lines.push(`学生编号 clientSn：${client.clientSn}`, '')

  // 基本信息
  lines.push('## 基本信息')
  const bits = []
  if (client.level) bits.push(`Level ${client.level}`)
  if (client.age) bits.push(`${client.age} 岁`)
  if (client.gender) bits.push(client.gender)
  if (bits.length) lines.push(bits.join(' · '))
  if (client.sessions && (client.sessions.total || client.sessions.withYou)) {
    lines.push(`累计 ${client.sessions.total} 节课 · 与你 ${client.sessions.withYou} 节`)
  }
  if (client.tags && client.tags.length) {
    lines.push('', '### 标签')
    for (const t of client.tags) {
      const name = typeof t === 'string' ? t : t.name
      const des = typeof t === 'object' && t.des ? ` — ${t.des}` : ''
      if (name) lines.push(`- **${name}**${des}`)
    }
  }
  if (client.prefer && client.prefer.length) {
    lines.push('', '### 偏好（学生喜欢的教学方式）')
    for (const p of client.prefer) lines.push(`- ${p}`)
  }
  if (client.preferNote) {
    lines.push('', '### 平台备注（preferences.note）')
    lines.push(client.preferNote)
  }
  if (client.dislike && client.dislike.length) {
    lines.push('', '### 不喜欢')
    for (const p of client.dislike) lines.push(`- ${p}`)
  }
  if (client.interests && client.interests.length) {
    lines.push('', '### 兴趣')
    for (const i of client.interests) lines.push(`- ${i}`)
  }

  // 往期评价（教师课后评语）
  if (client.comments && client.comments.length) {
    lines.push('', `## 往期评价（Last ${client.comments.length} Sessions\' Review）`)
    for (const c of client.comments) {
      lines.push('', `### ${c.date || '日期未知'}${c.conName ? ' · ' + c.conName : ''}`)
      lines.push(String(c.comment || '').trim())
    }
  }

  // TA 内部备注
  if (client.taSuggestions && client.taSuggestions.length) {
    lines.push('', '## 内部备注（Teachers\' notes for TA）')
    for (const t of client.taSuggestions) {
      const tag = t.tags && t.tags.length ? ` [${t.tags.join(', ')}]` : ''
      lines.push('', `### ${t.date || '日期未知'}${t.conName ? ' · ' + t.conName : ''}${tag}`)
      lines.push(String(t.content || '').trim())
    }
  }

  // 其他老师评分 / 知识点（原样附上，避免丢信息）
  if (client.rating && Object.keys(client.rating).length) {
    lines.push('', '## 其他老师评分', '```json', JSON.stringify(client.rating, null, 2), '```')
  }
  if (client.knowledge && Object.keys(client.knowledge).length) {
    lines.push('', '## 知识点评分', '```json', JSON.stringify(client.knowledge, null, 2), '```')
  }

  return lines.join('\n') + '\n'
}

// 教师备注 → Markdown（按页）
export function renderNotesMarkdown(notes, title = '') {
  const lines = []
  lines.push('# 教师备注' + (title ? ` — ${title}` : ''), '')
  if (!notes || notes.length === 0) {
    lines.push('（这份课件没有教师备注）')
    return lines.join('\n') + '\n'
  }
  let lastPage = -1
  for (const n of notes) {
    if (n.page !== lastPage) {
      lines.push('', `## P${n.page}`)
      lastPage = n.page
    }
    lines.push(n.text)
  }
  return lines.join('\n') + '\n'
}

// 输出目录。优先级：
//   1. 调用参数 outDir
//   2. 环境变量 TUTORABC_LESSON_DIR（Host 进程的 cwd 不是会话工作区，用户可能想固定一个位置）
//   3. <cwd>/lessons/<sessionSn>/slides
//
// 注意：Host 进程的 process.cwd() 通常不是用户的会话工作区（实测是 $HOME），
// 所以别指望默认值会落进工作区；要放工作区就显式传 outDir 或设 TUTORABC_LESSON_DIR。
export function materialPaths(outDir, sessionSn, cwd = process.cwd()) {
  const abs = (p) => (p.startsWith('/') ? p : join(cwd, p))
  const given = str(outDir)
  if (given !== '') return { dir: abs(given) }

  const configured = str(process.env.TUTORABC_LESSON_DIR)
  if (configured !== '') return { dir: join(abs(configured), String(sessionSn), 'slides') }

  return { dir: join(cwd, 'lessons', String(sessionSn), 'slides') }
}

// 给模型看的摘要：不要贴 11 个 URL（没用），要给页码 + 本地路径 + 备注原文
export function renderMaterialText(value) {
  if (!value.ok) return `抓素材失败。${value.note || ''}`

  const lines = []
  lines.push(`《${value.title || '(无标题)'}》`)

  // 学生档案：基本信息 + 历史报告 + 内部备注，这是备课最需要的上下文
  // 一节课可能有多位学生：逐个列出，别只写第一个。
  const clientList = Array.isArray(value.clients) && value.clients.length
    ? value.clients
    : (value.client ? [value.client] : [])
  if (clientList.length > 1) {
    lines.push('')
    lines.push(`本节课共 ${clientList.length} 位学生：${clientList.map((c) => c.name || '未知').join('、')}`)
  }
  for (const c of clientList) {
    lines.push('')
    lines.push(`学生：${c.name || value.student || '(未知)'}`)
    const bits = []
    if (c.level) bits.push(`Level ${c.level}`)
    if (c.age) bits.push(`${c.age} 岁`)
    if (c.gender) bits.push(c.gender)
    if (c.sessions.total) bits.push(`共 ${c.sessions.total} 节，与你 ${c.sessions.withYou} 节`)
    if (bits.length) lines.push(bits.join(' · '))
    if (c.tags.length) lines.push(`标签：${c.tags.join(' / ')}`)
    if (c.prefer.length) lines.push(`偏好：${c.prefer.join('；')}`)
    if (c.preferNote) lines.push(`平台备注：${c.preferNote}`)
    if (c.dislike.length) lines.push(`不喜欢：${c.dislike.join('；')}`)
    if (c.interests.length) lines.push(`兴趣：${c.interests.join('; ')}`)

    if (c.comments.length > 0) {
      lines.push('')
      lines.push(`Last ${c.comments.length} Sessions' Review（其他老师写的课后评语）：`)
      for (const cm of c.comments) {
        lines.push(`\n[${cm.date}${cm.conName ? ' · ' + cm.conName : ''}]`)
        lines.push(cm.comment)
      }
    }

    if (c.taSuggestions.length > 0) {
      lines.push('')
      lines.push(`Teachers' notes for Teaching Assistant（内部备注）：`)
      for (const t of c.taSuggestions) {
        const tag = t.tags.length ? ` [${t.tags.join(', ')}]` : ''
        lines.push(`\n[${t.date}${t.conName ? ' · ' + t.conName : ''}]${tag}`)
        lines.push(t.content)
      }
    }
  }
  if (!clientList.length && value.student) {
    lines.push('')
    lines.push(`学生：${value.student}`)
  }

  lines.push('')
  lines.push(`幻灯片 ${value.slideCount} 张 · 教师备注 ${value.noteCount} 条`)

  if (value.savedTo) {
    lines.push(`\n已保存到：${value.savedTo}`)
    const okCount = value.slides.filter((s) => s.path !== '').length
    if (okCount < value.slideCount) {
      lines.push(`（${value.slideCount - okCount} 张下载失败，URL 仍可用）`)
    }
  }

  if (value.notes.length > 0) {
    lines.push('\n教师备注（按页）：')
    // 备注通常较长，这里给全文；模型需要判断哪些是答案、哪些是提示
    let lastPage = -1
    for (const note of value.notes) {
      if (note.page !== lastPage) {
        lines.push(`\n— P${note.page} —`)
        lastPage = note.page
      }
      lines.push(note.text)
    }
  }

  if (value.note) lines.push(`\n${value.note}`)
  return lines.join('\n')
}
