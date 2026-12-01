// progress report 的纯逻辑：评分映射、字段组装、校验、渲染。
// 不碰网络和文件，方便单测。

export const RATING_NAMES = {
  5: 'Outstanding',
  4: 'Excellent',
  3: 'Great',
  2: 'Good',
  1: 'Fair',
}

const NAME_TO_VALUE = {
  outstanding: 5,
  excellent: 4,
  great: 3,
  good: 2,
  fair: 1,
}

// 接受 1-5 或 Outstanding/Excellent/...，其他返回 null（调用方当错误处理）
export function toRating(input) {
  if (input === undefined || input === null || input === '') return null
  if (typeof input === 'number' && Number.isFinite(input)) {
    const n = Math.round(input)
    return n >= 1 && n <= 5 ? n : null
  }
  const s = String(input).trim().toLowerCase()
  if (/^[1-5]$/.test(s)) return Number(s)
  return NAME_TO_VALUE[s] ?? null
}

// 客户可见正文的硬约束
export const PROGRESS_MIN = 50
export const PROGRESS_MAX = 950

const PRESENCE = { ontime: 1, late: 2, missed: 0 }

// Teachers' Note 的标签值（站点用数字编码，这里按顺序给出；不确定的标签宁可不传）
export const SUGGESTION_TAGS = {
  parentalInvolvement: 'Excessive parental involvement',
  backgroundNoise: 'Background noise',
  inappropriateBehavior: 'Inappropriate behavior',
  concentration: 'Concentration difficulty',
  accountSharing: 'Account sharing anomaly',
  learningDifficulty: 'Student learning difficulty',
  outperforming: 'Student outperforming',
  other: 'Other',
}

export function countChars(text) {
  return String(text ?? '').length
}

// 把参数组装成「表单字段 → 值」的 patch，并做校验。
// 只放确实要写的字段：没传的项不覆盖，避免把已有值清空。
export function buildReportPayload(args, sessionSn, clientSn) {
  // clientSn 是学生 id（如 700004170），评分字段名要用它；sessionSn 不是同一个东西
  const cSn = String(clientSn ?? '')
  const payload = {}
  const plan = {}
  const problems = []

  // ---- 客户可见正文
  const progress = typeof args?.clientProgress === 'string' ? args.clientProgress.trim() : ''
  if (progress !== '') {
    const n = countChars(progress)
    if (n < PROGRESS_MIN) problems.push(`Client's Progress 只有 ${n} 字符，少于下限 ${PROGRESS_MIN}。`)
    if (n > PROGRESS_MAX) problems.push(`Client's Progress 有 ${n} 字符，超过上限 ${PROGRESS_MAX}。`)
    payload['ProgressReportClientInfoList[0].Comments'] = progress
    plan.clientProgress = { chars: n, text: progress }
  }

  // ---- 内部备注
  const note = typeof args?.teachersNote === 'string' ? args.teachersNote.trim() : ''
  if (note !== '') {
    payload['ProgressReportClientInfoList[0].Suggestion'] = note
    plan.teachersNote = note
  }

  // ---- 评分
  const ratings = args?.ratings && typeof args.ratings === 'object' ? args.ratings : {}
  const ratingFields = {
    participation: 'Participation',
    pronunciation: 'Pronunciation',
    comprehension: 'Comprehension',
    creativity: 'Creativity',
    fluency: 'Fluency',
  }
  const applied = {}
  for (const [key, field] of Object.entries(ratingFields)) {
    if (ratings[key] === undefined) continue
    const value = toRating(ratings[key])
    if (value === null) {
      problems.push(`评分 ${key} 的值 "${ratings[key]}" 无法识别（用 1-5 或 Outstanding/Excellent/Great/Good/Fair）。`)
      continue
    }
    // 站点表单实际用的是 <Field>_<clientSn>（页面里同时存在 List[0].Field 的隐藏副本，
    // 但带 checked 的是前者）。这里必须写前者，否则不生效。
    payload[`${field}_${cSn}`] = String(value)
    applied[key] = RATING_NAMES[value]
  }
  if (Object.keys(applied).length > 0) plan.ratings = applied

  // ---- 课件评分
  const mat = args?.material && typeof args.material === 'object' ? args.material : {}
  const matApplied = {}
  for (const [key, field] of Object.entries({ length: 'RadioMaterialLength', purpose: 'RadioMaterialPurpose', usability: 'RadioMaterialUsability' })) {
    if (mat[key] === undefined) continue
    const value = toRating(mat[key])
    if (value === null) {
      problems.push(`课件评分 ${key} 的值 "${mat[key]}" 无法识别。`)
      continue
    }
    payload[field] = String(value)
    matApplied[key] = RATING_NAMES[value]
  }
  if (mat.containsError !== undefined) {
    payload.ContainsError = mat.containsError === true ? 'true' : 'false'
    matApplied.containsError = mat.containsError === true
  }
  if (typeof mat.comments === 'string' && mat.comments.trim() !== '') {
    payload.MaterialComments = mat.comments.trim()
    matApplied.comments = mat.comments.trim()
  }
  if (Object.keys(matApplied).length > 0) plan.material = matApplied

  // ---- 出勤 / 技术问题
  if (args?.presenceStatus !== undefined) {
    const key = String(args.presenceStatus).trim().toLowerCase().replace(/[\s_-]/g, '')
    if (PRESENCE[key] === undefined) {
      problems.push(`presenceStatus "${args.presenceStatus}" 无法识别（onTime / late / missed）。`)
    } else {
      payload[`PresenceStatus_${cSn}`] = String(PRESENCE[key])
      plan.presenceStatus = args.presenceStatus
    }
  }
  if (args?.hasTechnicalProblem !== undefined) {
    const v = args.hasTechnicalProblem === true
    payload[`HasTechnicalProblem_${cSn}`] = String(v)
    plan.hasTechnicalProblem = v
  }

  // ---- Teachers' Note 标签
  if (typeof args?.suggestionTag === 'string' && args.suggestionTag.trim() !== '') {
    const wanted = args.suggestionTag.split(',').map((s) => s.trim()).filter(Boolean)
    const unknown = wanted.filter((t) => SUGGESTION_TAGS[t] === undefined)
    if (unknown.length > 0) {
      problems.push(`未知的 suggestionTag：${unknown.join(', ')}（可用：${Object.keys(SUGGESTION_TAGS).join(', ')}）`)
    } else {
      // 站点把标签存成 SuggestionTag_<clientSn>，值是按标签顺序拼的数字串；这里只记录意图，
      // 具体编码留给提交脚本按页面实际字段处理
      plan.suggestionTags = wanted.map((t) => SUGGESTION_TAGS[t])
    }
  }

  return { payload, plan, problems }
}

export function renderReportText(value) {
  const lines = []
  if (!value.ok) {
    lines.push(`❌ ${value.note || '失败'}`)
  } else if (value.submitted) {
    lines.push(`✅ ${value.note || '已提交'}`)
  } else {
    lines.push(`📋 ${value.note || 'DRY RUN'}`)
  }

  if (value.problems && value.problems.length > 0) {
    lines.push('')
    lines.push('校验问题：')
    for (const p of value.problems) lines.push(`  · ${p}`)
  }

  const plan = value.plan || {}
  if (plan.clientProgress) {
    lines.push('')
    lines.push(`Client's Progress（${plan.clientProgress.chars}/${PROGRESS_MAX} 字符，客户可见）：`)
    lines.push(plan.clientProgress.text)
  }
  if (plan.teachersNote) {
    lines.push('')
    lines.push('Teachers\' Note（内部可见）：')
    lines.push(plan.teachersNote)
  }
  if (plan.ratings) {
    lines.push('')
    lines.push('评分：' + Object.entries(plan.ratings).map(([k, v]) => `${k}=${v}`).join(' · '))
  }
  if (plan.material) {
    const m = plan.material
    const bits = []
    if (m.length) bits.push(`length=${m.length}`)
    if (m.purpose) bits.push(`purpose=${m.purpose}`)
    if (m.usability) bits.push(`usability=${m.usability}`)
    if (m.containsError !== undefined) bits.push(`containsError=${m.containsError}`)
    if (m.comments) bits.push(`comments="${m.comments}"`)
    if (bits.length) lines.push('课件：' + bits.join(' · '))
  }
  if (plan.presenceStatus) lines.push(`出勤：${plan.presenceStatus}`)
  if (plan.hasTechnicalProblem !== undefined) lines.push(`技术问题：${plan.hasTechnicalProblem}`)

  const ex = value.existing
  if (ex && ex.client && ex.client.comments) {
    lines.push('')
    lines.push('表单里已有的 Client\'s Progress（会被覆盖）：')
    lines.push(ex.client.comments.trim() === '' ? '  （空）' : ex.client.comments.trim().slice(0, 300))
  }

  return lines.join('\n')
}
