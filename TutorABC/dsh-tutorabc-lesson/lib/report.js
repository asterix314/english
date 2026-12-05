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

// Teachers' Note 的标签。
// 站点的复选框 name="SuggestionTag_<clientSn>"，value 是英文文案（实测，不是数字编码）；
// 同时还有一个隐藏副本 ProgressReportClientInfoList[i].SuggestionTag，
// 内容是所有勾选标签用 ", " 连接的字符串。
export const SUGGESTION_TAGS = {
  parentalInvolvement: 'Excessive parental involvement',
  backgroundNoise: 'Background noise',
  inappropriateBehavior: 'Inappropriate behavior',
  concentration: 'Concentration difficulty',
  accountSharing: 'Account sharing anomaly',
  learningDifficulty: 'Student learning difficulty - set goal for teachers to follow up',
  outperforming: 'Student outperforming - set higher goal for teachers to follow up',
  other: 'Other',
}

export function countChars(text) {
  return String(text ?? '').length
}

// 把参数组装成「表单字段 → 值」的 patch，并做校验。
// 只放确实要写的字段：没传的项不覆盖，避免把已有值清空。
//
// 一节课可能有多位学生，站点用 ProgressReportClientInfoList[i] 一人一块。
// 两种传法：
//   1) 扁平（旧）：args.clientProgress / ratings / ...  → 写第 0 位（用 clientSn 定位）
//   2) 多人（新）：args.students = [{ clientSn, clientProgress, teachersNote, ratings, ... }, ...]
//      → 每位学生写各自的 index（由 clientSn → index 映射决定）
export function buildReportPayload(args, sessionSn, clientSn, indexMap = {}) {
  // clientSn 是学生 id（如 700004170），评分字段名要用它；sessionSn 不是同一个东西
  const cSn = String(clientSn ?? '')
  const payload = {}
  const plan = {}
  const problems = []
  const indexOf = (sn) => (indexMap[sn] !== undefined ? Number(indexMap[sn]) : 0)

  const RATING_FIELDS = {
    participation: 'Participation',
    pronunciation: 'Pronunciation',
    comprehension: 'Comprehension',
    creativity: 'Creativity',
    fluency: 'Fluency',
  }

  // 写一位学生的所有字段。返回该学生的 plan 片段。
  function applyStudent(student, index, sn) {
    const out = { progress: null, note: null, ratings: {}, tags: [] }

    // ---- 客户可见正文
    const progress = typeof student?.clientProgress === 'string' ? student.clientProgress.trim() : ''
    if (progress !== '') {
      const n = countChars(progress)
      if (n < PROGRESS_MIN) problems.push(`Client's Progress（${student?.name || sn || '学生'}）只有 ${n} 字符，少于下限 ${PROGRESS_MIN}。`)
      if (n > PROGRESS_MAX) problems.push(`Client's Progress（${student?.name || sn || '学生'}）有 ${n} 字符，超过上限 ${PROGRESS_MAX}。`)
      payload[`ProgressReportClientInfoList[${index}].Comments`] = progress
      out.progress = { chars: n, text: progress }
    }

    // ---- 内部备注
    const note = typeof student?.teachersNote === 'string' ? student.teachersNote.trim() : ''
    if (note !== '') {
      payload[`ProgressReportClientInfoList[${index}].Suggestion`] = note
      out.note = note
    }

    // ---- 评分
    const ratings = student?.ratings && typeof student.ratings === 'object' ? student.ratings : {}
    for (const [key, field] of Object.entries(RATING_FIELDS)) {
      if (ratings[key] === undefined) continue
      const value = toRating(ratings[key])
      if (value === null) {
        problems.push(`评分 ${key} 的值 "${ratings[key]}" 无法识别（用 1-5 或 Outstanding/Excellent/Great/Good/Fair）。`)
        continue
      }
      // 站点表单实际用的是 <Field>_<clientSn>（页面里同时存在 List[i].Field 的隐藏副本，
      // 但带 checked 的是前者）。这里必须写前者，否则不生效。
      payload[`${field}_${sn}`] = String(value)
      out.ratings[key] = RATING_NAMES[value]
    }

    // ---- Learning Goals（学习目标）
    // 站点字段名是 <pointId>_<clientSn>（由 getScoreRecord 返回的 point.id 决定）。
    // goalRatings 形如 { "697": 4, "715": 3 }；值为 0/空表示这道题不评（不写）。
    const goalRatings = student?.goalRatings && typeof student.goalRatings === 'object' ? student.goalRatings : {}
    const appliedGoals = {}
    for (const [id, raw] of Object.entries(goalRatings)) {
      if (!/^\d+$/.test(String(id))) continue
      // 0 / 空 = 这道题未评，不写（站点也是不选）
      if (raw === undefined || raw === null || raw === '' || Number(raw) === 0) continue
      const value = toRating(raw)
      if (value === null) {
        problems.push(`学习目标 ${id} 的评分 "${raw}" 无法识别（用 1-5 或 Outstanding/Excellent/Great/Good/Fair）。`)
        continue
      }
      payload[`${id}_${sn}`] = String(value)
      appliedGoals[id] = RATING_NAMES[value]
    }
    if (Object.keys(appliedGoals).length > 0) out.goalRatings = appliedGoals

    // ---- 出勤 / 技术问题
    if (student?.presenceStatus !== undefined) {
      const key = String(student.presenceStatus).trim().toLowerCase().replace(/[\s_-]/g, '')
      if (PRESENCE[key] === undefined) {
        problems.push(`presenceStatus "${student.presenceStatus}" 无法识别（onTime / late / missed）。`)
      } else {
        payload[`PresenceStatus_${sn}`] = String(PRESENCE[key])
        out.presenceStatus = student.presenceStatus
      }
    }
    if (student?.hasTechnicalProblem !== undefined) {
      const v = student.hasTechnicalProblem === true
      payload[`HasTechnicalProblem_${sn}`] = String(v)
      out.hasTechnicalProblem = v
    }

    // ---- Teachers' Note 标签
    // 站点的复选框 name="SuggestionTag_<clientSn>"，value 是英文文案；
    // 隐藏副本 ProgressReportClientInfoList[i].SuggestionTag 是逗号连接的字符串。
    if (typeof student?.suggestionTag === 'string' && student.suggestionTag.trim() !== '') {
      const wanted = student.suggestionTag.split(',').map((s) => s.trim()).filter(Boolean)
      const unknown = wanted.filter((t) => SUGGESTION_TAGS[t] === undefined)
      if (unknown.length > 0) {
        problems.push(`未知的 suggestionTag：${unknown.join(', ')}（可用：${Object.keys(SUGGESTION_TAGS).join(', ')}）`)
      } else {
        const texts = wanted.map((t) => SUGGESTION_TAGS[t])
        // 复选框：同一个 name 可以有多个值，payload 里用数组存
        payload[`SuggestionTag_${sn}`] = texts
        // 隐藏副本：逗号连接
        payload[`ProgressReportClientInfoList[${index}].SuggestionTag`] = texts.join(',')
        out.tags = texts
      }
    }

    return out
  }

  // ---- 多人模式
  const students = Array.isArray(args?.students) ? args.students.filter((s) => s && typeof s === 'object') : []
  if (students.length > 0) {
    plan.students = []
    for (const s of students) {
      const sn = String(s.clientSn ?? '')
      if (sn === '') {
        problems.push('students 里有一位没给 clientSn，无法定位表单字段。')
        continue
      }
      const index = indexOf(sn)
      const r = applyStudent(s, index, sn)
      plan.students.push({ clientSn: sn, name: s.name || '', index, ...r })
    }
    if (plan.students.length) plan.clientCount = plan.students.length
  }

  // ---- 扁平模式（旧接口）：写第 0 位
  const flat = applyStudent({
    clientProgress: args?.clientProgress,
    teachersNote: args?.teachersNote,
    ratings: args?.ratings,
    presenceStatus: args?.presenceStatus,
    hasTechnicalProblem: args?.hasTechnicalProblem,
    suggestionTag: args?.suggestionTag,
  }, indexOf(cSn), cSn)

  if (!students.length) {
    if (flat.progress) plan.clientProgress = flat.progress
    if (flat.note) plan.teachersNote = flat.note
    if (Object.keys(flat.ratings).length > 0) plan.ratings = flat.ratings
    if (flat.presenceStatus) plan.presenceStatus = flat.presenceStatus
    if (flat.hasTechnicalProblem !== undefined) plan.hasTechnicalProblem = flat.hasTechnicalProblem
    if (flat.tags.length > 0) plan.suggestionTags = flat.tags
  }

  // ---- 课件评分（整节课一份，不分学生）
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
  // 多人模式：逐位学生列出
  if (Array.isArray(plan.students) && plan.students.length) {
    lines.push('')
    lines.push(`本节课共 ${plan.students.length} 位学生，逐位写入：`)
    for (const s of plan.students) {
      lines.push('')
      lines.push(`── ${s.name || '未知学生'}（clientSn ${s.clientSn}，表单 index ${s.index}）──`)
      if (s.progress) {
        lines.push(`Client's Progress（${s.progress.chars}/${PROGRESS_MAX} 字符，客户可见）：`)
        lines.push(s.progress.text)
      }
      if (s.note) {
        lines.push('Teachers\' Note（内部可见）：')
        lines.push(s.note)
      }
      if (Object.keys(s.ratings || {}).length) {
        lines.push('评分：' + Object.entries(s.ratings).map(([k, v]) => `${k}=${v}`).join(' · '))
      }
      if (s.tags && s.tags.length) lines.push('标签：' + s.tags.join(' · '))
      if (s.presenceStatus) lines.push(`出勤：${s.presenceStatus}`)
      if (s.hasTechnicalProblem !== undefined) lines.push(`技术问题：${s.hasTechnicalProblem}`)
    }
  } else {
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
  if (plan.suggestionTags && plan.suggestionTags.length) lines.push('标签：' + plan.suggestionTags.join(' · '))

  const ex = value.existing
  if (ex && Array.isArray(ex.clients) && ex.clients.length) {
    lines.push('')
    lines.push('表单里已有的 Client\'s Progress（会被覆盖）：')
    for (const c of ex.clients) {
      const txt = String(c.comments || '').trim()
      lines.push(`  · ${c.name || c.clientSn || '未知'}：${txt === '' ? '（空）' : txt.slice(0, 200)}`)
    }
  } else if (ex && ex.client && ex.client.comments) {
    lines.push('')
    lines.push('表单里已有的 Client\'s Progress（会被覆盖）：')
    lines.push(ex.client.comments.trim() === '' ? '  （空）' : ex.client.comments.trim().slice(0, 300))
  }

  return lines.join('\n')
}
