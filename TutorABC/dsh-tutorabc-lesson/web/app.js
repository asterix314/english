// 报告页面逻辑：载入课表 → 选课 → 读表单 → AI 起草 → 校验 → 提交。
// 刻意不引入框架：页面要能直接改、直接刷新，不需要构建。

const API = '/tutorabc-report/api'
const RATINGS = ['Outstanding', 'Excellent', 'Great', 'Good', 'Fair']
// Teachers' Note 的标签：短 key ↔ 站点复选框的英文文案
const TAG_LABELS = {
  parentalInvolvement: 'Excessive parental involvement',
  backgroundNoise: 'Background noise',
  inappropriateBehavior: 'Inappropriate behavior',
  concentration: 'Concentration difficulty',
  accountSharing: 'Account sharing anomaly',
  learningDifficulty: 'Student learning difficulty - set goal for teachers to follow up',
  outperforming: 'Student outperforming - set higher goal for teachers to follow up',
  other: 'Other',
}
const RATING_ROWS = [
  'length', 'purpose', 'usability',
  'participation', 'pronunciation', 'comprehension', 'creativity', 'fluency',
]

const $ = (id) => document.getElementById(id)
const el = (tag, cls, text) => {
  const n = document.createElement(tag)
  if (cls) n.className = cls
  if (text != null) n.textContent = text
  return n
}

let currentSession = null
let draftContext = null
let materialContext = null   // /api/material 的结果
let scriptData = null        // 当前课的 teacher script（script.json）
let galleryIndex = 0         // 当前图片页（0-based）

// 当前选中的课程：只从课表下拉框取。
// 以前还有一个手动填 sessionSn 的输入框，但对用户来说「sessionSn / materialId」是内部概念，
// 不知道该填什么，反而增加负担 —— 已移除，课程一律从课表选。
function currentSessionSn() {
  return $('sessionSelect').value
}

function selectedOption() {
  const sel = $('sessionSelect')
  return sel.selectedOptions && sel.selectedOptions[0]
}

function selectedMaterialId() {
  const opt = selectedOption()
  return opt?.dataset.materialId || ''
}

// ---------- 渲染评分单选 ----------
// 每个评分行现在是 5 个独立单元格（每列一个 radio），这样单选钮天然对齐表头列，
// 不再靠 flex space-around 在合并格里硬摊（合并格没有列宽概念，永远对不齐）。
// 评分控件在每个学生块里，所以按块作用域查询。
function buildRatingRows(root = document, scope = '') {
  for (const key of RATING_ROWS) {
    const row = root.querySelector(`tr[data-rating="${key}"]`)
    if (!row) continue
    const cells = row.querySelectorAll('td.radio-cell')
    if (cells.length === 0) continue
    RATINGS.forEach((name, i) => {
      const cell = cells[i]
      if (!cell) return
      cell.innerHTML = ''
      const label = el('label')
      const input = el('input')
      input.type = 'radio'
      // 每个学生块用独立的 name，否则多个块的单选钮会互相取消（radio 按 name 分组）
      input.name = `rating_${scope}${key}`
      input.value = String(5 - i)
      input.title = name
      label.appendChild(input)
      cell.appendChild(label)
    })
  }
}

function setRating(key, nameOrValue, root = document) {
  const row = root.querySelector(`tr[data-rating="${key}"]`)
  if (!row) return
  const inputs = row.querySelectorAll('input[type=radio]')
  const idx = RATINGS.findIndex((n) => n.toLowerCase() === String(nameOrValue).toLowerCase())
  const value = typeof nameOrValue === 'number' ? nameOrValue : idx >= 0 ? 5 - idx : null
  inputs.forEach((i) => { i.checked = value !== null && Number(i.value) === value })
}

function getRating(key, root = document) {
  const row = root.querySelector(`tr[data-rating="${key}"]`)
  if (!row) return null
  const checked = row.querySelector('input[type=radio]:checked')
  return checked ? Number(checked.value) : null
}

// ---------- 顶栏状态 ----------
function setState(text, cls) {
  const n = $('authState')
  n.textContent = text
  n.className = 'state' + (cls ? ' ' + cls : '')
}

// ---------- 载入课表 ----------
// 课表要按天查站点接口（14 天约 15 秒），别用浏览器默认的短超时：
// 显式给足时间，并在等待期间显示已等了几秒，避免看起来像卡死。
const LONG_TIMEOUT_MS = 180_000

async function fetchJson(url, opts, onWait) {
  const ctrl = new AbortController()
  const timer = setTimeout(() => ctrl.abort(), LONG_TIMEOUT_MS)
  let tick = null
  if (onWait) {
    let sec = 0
    tick = setInterval(() => { sec += 1; onWait(sec) }, 1000)
  }
  try {
    const res = await fetch(url, { ...opts, signal: ctrl.signal })
    return await res.json()
  } finally {
    clearTimeout(timer)
    if (tick) clearInterval(tick)
  }
}

// 课表查询结果缓存到 localStorage：切到本界面时直接复用，不自动查询站点。
// 只有用户点「刷新课表」才真正发请求（站点按天查 14 天要十几秒，没必要每次切界面都跑）。
const SESSION_CACHE_KEY = 'tutorabc-report-sessions'

function renderSessionOptions(r, { cached = false } = {}) {
  const sel = $('sessionSelect')
  const skipped = r.skipped && r.skipped.note ? r.skipped.note : ''
  if (skipped) $('sessionHint').textContent = skipped

  if (!r.sessions || r.sessions.length === 0) {
    sel.innerHTML = '<option value="">（近期没有已排定的课）</option>'
    if (!skipped) $('sessionHint').textContent = '课表为空——点「刷新课表」重新查询（过去两周 + 未来一周，历史课也会列出来）'
    return
  }
  if (!skipped) $('sessionHint').textContent = ''
  sel.innerHTML = ''
  for (const s of r.sessions) {
    const o = el('option')
    o.value = s.sessionSn
    const who = s.studentName || '（学生未知）'
    const mat = (s.materialTitle || '').slice(0, 40)
    o.textContent = `${s.startTime} · ${who} · ${mat}`
    o.dataset.materialId = s.materialId || ''
    o.dataset.student = s.studentName || ''
    o.dataset.time = s.startTime || ''
    sel.appendChild(o)
  }
  setState(`已登录 · 近期 ${r.sessions.length} 节课${cached ? '（缓存）' : ''}`, 'ok')
  onSessionChanged() // 恢复缓存后也要按当前选择启用按钮
}

// 从缓存恢复课表（切界面时调用，不查询网络）
function restoreSessions() {
  let cached = null
  try { cached = JSON.parse(localStorage.getItem(SESSION_CACHE_KEY) || 'null') } catch (e) {}
  if (cached && Array.isArray(cached.sessions)) {
    renderSessionOptions(cached, { cached: true })
    return true
  }
  const sel = $('sessionSelect')
  sel.innerHTML = '<option value="">（点「刷新课表」载入）</option>'
  $('sessionHint').textContent = '课表未载入——点右上角「刷新课表」'
  setState('等待刷新课表', '')
  return false
}

async function loadSessions() {
  setState('载入课表…')
  const sel = $('sessionSelect')
  sel.innerHTML = '<option value="">（载入中…）</option>'
  // 禁用按钮，避免用户连点触发多次并发的 moli 查询
  const btn = $('reloadSessions')
  btn.disabled = true
  try {
    const r = await fetchJson(`${API}/sessions?days=7&lookback=14`, undefined, (sec) => {
      if (sec >= 3) setState(`载入课表…（已等 ${sec} 秒，按天查站点接口，通常 15 秒左右）`)
    })
    if (!r.ok) {
      setState('登录态问题：' + (r.error || '未知'), 'bad')
      sel.innerHTML = '<option value="">（无法载入）</option>'
      return
    }
    try { localStorage.setItem(SESSION_CACHE_KEY, JSON.stringify(r)) } catch (e) {}
    renderSessionOptions(r)
  } catch (e) {
    if (e && e.name === 'AbortError') setState(`载入超时（${LONG_TIMEOUT_MS / 1000} 秒），可再点一次刷新课表`, 'bad')
    else setState('载入失败：' + e.message, 'bad')
  } finally {
    btn.disabled = false
  }
}

// 视图互斥：备课资料 / 课后报告 一次只显示一个。
// 点 tab 就是触发对应功能：第一次点会去抓取/读取，之后直接显示缓存。
// 切到报告视图时，若当前课程有缓存的表单就恢复编辑结果；没有才去站点读。
let currentView = null

// 报告表单编辑结果缓存：和课件/讲稿一样，按课程存到服务端 web/data/<sessionSn>/report-draft.json。
// localStorage 作为兜底（离线或服务不可用时的旧数据）。
const REPORT_CACHE_KEY = 'tutorabc-report-forms'
function localDraft(sn) {
  try {
    const all = JSON.parse(localStorage.getItem(REPORT_CACHE_KEY) || '{}') || {}
    return all[sn] || null
  } catch (e) { return null }
}
function localDraftWrite(sn, fields) {
  try {
    const all = JSON.parse(localStorage.getItem(REPORT_CACHE_KEY) || '{}') || {}
    all[sn] = fields
    localStorage.setItem(REPORT_CACHE_KEY, JSON.stringify(all))
  } catch (e) {}
}
let draftCache = {}        // sessionSn -> fields（服务端读回的内存缓存）
let savingDraft = false

async function loadDraftCache(sn) {
  if (draftCache[sn]) return draftCache[sn]
  try {
    const r = await fetch(`${API}/report-draft?sessionSn=${encodeURIComponent(sn)}`).then((x) => x.json())
    if (r.ok && r.draft) { draftCache[sn] = r.draft; return r.draft }
  } catch (e) {}
  const local = localDraft(sn)
  if (local) draftCache[sn] = local
  return local || null
}
function readReportCache(sn) { return draftCache[sn] || null }

function flushDraftToServer(sn) {
  if (savingDraft) { setTimeout(() => flushDraftToServer(sn), 500); return }
  savingDraft = true
  fetch(`${API}/report-draft`, {
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: JSON.stringify({ sessionSn: sn, fields: draftCache[sn] }),
  }).catch(() => {}).finally(() => { savingDraft = false })
}
function writeReportCache(sn, fields) {
  draftCache[sn] = fields
  localDraftWrite(sn, fields) // 即时兜底
  // 防抖写服务端：编辑时每次 input 都触发，攒 800ms 再写一次
  clearTimeout(writeReportCache._t)
  writeReportCache._t = setTimeout(() => flushDraftToServer(sn), 800)
}

async function switchView(view) {
  const sn = currentSessionSn()
  if (!sn) { alert('请先选一节课'); return }
  currentView = view
  document.querySelectorAll('.view-btn').forEach((b) => b.classList.toggle('active', b.dataset.view === view))
  $('viewMaterial').hidden = view !== 'material'
  $('viewReport').hidden = view !== 'report'

  if (view === 'material') {
    // 点「备课」：本课程的资料已在内存就直接用，没有才抓取
    if (!(materialContext && materialContext.sessionSn === sn)) {
      loadMaterial({ silent: true })
    }
  } else {
    // 点「报告」：先查服务端课程文件夹里的草稿，有就恢复，没有才读站点
    const cached = await loadDraftCache(sn)
    if (currentView !== 'report' || currentSessionSn() !== sn) return // 用户已切走/换课
    if (cached) {
      currentSession = { sessionSn: sn, ...(cached.clientSn ? { clientSn: cached.clientSn } : {}) }
      applyReportFields(cached)
      revealReport()
      setReportHint('（缓存的上次编辑结果，改动会自动保存）')
      setState('已恢复缓存', 'ok')
    } else {
      loadReport()
    }
  }
}

// 选中课程变化：两个视图的缓存都按课程隔离，切视图时按需加载。
function onSessionChanged() {
  const hasSession = !!currentSessionSn()
  $('draftBtn').disabled = !hasSession
  $('reloadMaterial').disabled = !hasSession
  $('reloadReport').disabled = !hasSession
  $('genScriptBtn').disabled = !hasSession
  const st = $('scriptStatus')
  if (st) st.textContent = ''
  // 切换课程后，当前视图内容可能属于上一节课；重新走一次加载/恢复
  if (hasSession && currentView) switchView(currentView)
}

// ---------- 读表单 ----------
function revealReport() {
  $('sessionReportPanel').hidden = false
  $('customerPanel').hidden = false
  $('actions').hidden = false
}

function setReportHint(text) {
  const h = $('reportHint')
  if (h) h.textContent = text || ''
}

// ---------- 学生报告块（一位学生一块） ----------
// 一节课可能有多位学生，站点表单也是每人一块（ProgressReportClientInfoList[i]）。
// 这里按学生数从 <template> 复制表单块。
let reportClients = []      // 当前这节课的学生（来自站点表单）
let reportBlocks = []       // 每个 .client-block 元素，与 reportClients 一一对应

function buildClientBlocks(clients) {
  const box = $('clientBlocks')
  const tpl = $('clientBlockTpl')
  box.innerHTML = ''
  reportBlocks = []
  reportClients = clients && clients.length ? clients : [{ clientSn: '', name: '', index: 0 }]
  reportClients.forEach((c, i) => {
    const node = tpl.content.firstElementChild.cloneNode(true)
    node.dataset.clientSn = c.clientSn || ''
    node.dataset.index = String(c.index ?? i)
    const nameEl = node.querySelector('.client-name')
    if (nameEl) nameEl.textContent = c.name || c.clientSn || '—'
    const lvlEl = node.querySelector('.client-level')
    if (lvlEl) lvlEl.textContent = c.level || '—'
    box.appendChild(node)
    reportBlocks.push(node)
    // 每块用独立前缀，避免多个块的单选钮互相取消
    buildRatingRows(node, `c${i}_`)
    // 同理，出勤 / goalsNA / upgrade 这些 radio 也要按块分组
    const scope = `c${i}_`
    node.querySelectorAll('input[type=radio][name=presence]').forEach((r) => { r.name = scope + 'presence' })
    node.querySelectorAll('input[type=radio][name=goalsNA]').forEach((r) => { r.name = scope + 'goalsNA' })
    node.querySelectorAll('input[type=radio][name=upgrade]').forEach((r) => { r.name = scope + 'upgrade' })
    // Learning Goals：按该学生的 pointList 动态生成行
    buildGoalRows(node, c, scope)
  })
  const note = $('multiStudentNote')
  if (note) note.hidden = reportClients.length <= 1
  return reportBlocks
}

// ---------- Learning Goals（学习目标）----------
// 这一块在站点上不是静态 HTML，而是页面 JS 调 mobileclt 的 getScoreRecord 拿到
// pointList（每题 id/name/desc + 已有评分 grade）后动态生成 radio，
// 字段名格式是 <pointId>_<clientSn>。插件后端已经把这个列表拉到 client.learningGoals。
// 这里按列表建行；不加勾选的题保持未选（grade=0），与站点一致。
function buildGoalRows(block, client, scope) {
  const tbody = block.querySelector('tbody.goals-body')
  if (!tbody) return
  // 先删掉除「Not Applicable」外的所有行（模板里只有 N/A）
  ;[...tbody.querySelectorAll('tr[data-goal-id]')].forEach((r) => r.remove())
  const goals = Array.isArray(client?.learningGoals) ? client.learningGoals : []
  const naRow = tbody.querySelector('tr')
  for (const g of goals) {
    const tr = el('tr')
    tr.dataset.goalId = String(g.id)
    const label = el('td', 'lbl-cell', g.name || `#${g.id}`)
    if (g.desc) label.title = g.desc
    tr.appendChild(label)
    RATINGS.forEach((name, i) => {
      const td = el('td', 'radio-cell')
      const lb = el('label')
      const input = el('input')
      input.type = 'radio'
      input.name = `${scope}goal_${g.id}`
      input.value = String(5 - i)
      input.title = name
      if (Number(g.grade) === 5 - i) input.checked = true
      lb.appendChild(input)
      td.appendChild(lb)
      tr.appendChild(td)
    })
    tbody.insertBefore(tr, naRow)
  }
}

// 从块里读回学习目标的评分（{ "<id>": <1-5> }），未选的不返回
function collectGoalRatings(block) {
  const out = {}
  for (const tr of block.querySelectorAll('tr[data-goal-id]')) {
    const id = tr.dataset.goalId
    const v = tr.querySelector('input[type=radio]:checked')
    if (id && v) out[id] = Number(v.value)
  }
  return out
}

// 把一份字段对象回填到表单（站点读回的 f，或本地缓存的 fields 都用这个）
function applyReportFields(f) {
  f = f || {}
  const opt = selectedOption()
  $('metaDate').textContent = (opt?.dataset.time || '').split(' ')[0] || '—'
  $('metaTime').textContent = opt?.dataset.time || '—'
  $('metaRoom').textContent = (currentSessionSn() || '').slice(-6)

  // 站点读回的结构：{ material:{...}, client:{...}, clients:[...] }
  // 本地缓存的结构：collectFields() 的结果（扁平一点），两种都兼容
  const mat = f.material || {}
  setRating('length', mat.length ? Number(mat.length) : null)
  setRating('purpose', mat.purpose ? Number(mat.purpose) : null)
  setRating('usability', mat.usability ? Number(mat.usability) : null)
  $('materialComments').value = mat.comments || ''
  const ce = String(mat.containsError || '').toLowerCase()
  if (ce === 'true' || ce === 'false') {
    document.querySelectorAll('input[name=containsError]').forEach((i) => { i.checked = i.value === ce })
  } else if (typeof mat.containsError === 'boolean') {
    document.querySelectorAll('input[name=containsError]').forEach((i) => { i.checked = (i.value === 'true') === mat.containsError })
  }

  // 学生块：站点给了几位就建几块
  const siteClients = Array.isArray(f.clients) ? f.clients : []
  const savedStudents = Array.isArray(f.students) ? f.students : []
  // 单人课：草稿是扁平结构（{clientProgress, ratings, ...}），没有 students 数组。
  // 这时把 f 本身当成这一位学生的已保存字段，否则评分/备注会读不到。
  const flatSaved = !savedStudents.length && !siteClients.length ? f : null
  const clients = siteClients.length
    ? siteClients
    : (savedStudents.length
        ? savedStudents.map((s, i) => ({ clientSn: s.clientSn || '', name: s.name || '', index: i, level: s.level || '' }))
        : [{ clientSn: f.clientSn || '', name: f.name || opt?.dataset.student || '', index: 0, level: f.level || '' }])
  buildClientBlocks(clients)

  // 逐块回填
  reportBlocks.forEach((block, i) => {
    const cli = siteClients[i] || {}
    const saved = savedStudents[i] || (i === 0 && flatSaved ? flatSaved : {})
    for (const k of ['participation', 'pronunciation', 'comprehension', 'creativity', 'fluency']) {
      const v = cli[k] ?? saved.ratings?.[k]
      if (v) setRating(k, Number(v), block)
    }
    if (saved.ratings && typeof saved.ratings === 'object') {
      for (const [k, v] of Object.entries(saved.ratings)) setRating(k, Number(v), block)
    }
    const progress = cli.comments ?? saved.clientProgress ?? (i === 0 ? (f.clientProgress || '') : '')
    const ta = block.querySelector('.client-progress')
    if (ta) ta.value = progress || ''
    const tn = block.querySelector('.teachers-note')
    if (tn) tn.value = cli.suggestion ?? saved.teachersNote ?? (i === 0 ? (f.teachersNote || '') : '')
    const presence = cli.presenceStatus ?? saved.presenceStatus
    if (presence) {
      const p = block.querySelector(`input[name$="presence"][value="${presence}"]`)
      if (p) p.checked = true
    }
    const tech = cli.hasTechnicalProblem ?? saved.hasTechnicalProblem
    if (tech !== undefined) {
      const cb = block.querySelector('.tech-problem')
      if (cb) cb.checked = !!tech
    }
    // 标签：站点读回的是英文文案，缓存里是短 key；两种都认。
    // 注意站点的文案和 HTML 里的 label 文案可能略有出入（站点是完整句，
    // HTML 里是缩写），所以按「包含关系」匹配，而不是全等。
    const tags = cli.suggestionTags || saved.suggestionTag
    if (tags) {
      const wanted = (Array.isArray(tags) ? tags : String(tags).split(',')).map((s) => String(s).trim()).filter(Boolean)
      const tagInputs = [...block.querySelectorAll('input[name=tag]')]
      tagInputs.forEach((i) => {
        const label = TAG_LABELS[i.value] || ''
        const hit = wanted.some((w) => {
          const lw = w.toLowerCase()
          const li = i.value.toLowerCase()
          if (lw === li) return true
          if (label && lw === label.toLowerCase()) return true
          // 站点文案是完整句，HTML 里是缩写 —— 用互为前缀判断
          if (label && (lw.startsWith(label.toLowerCase()) || label.toLowerCase().startsWith(lw))) return true
          return false
        })
        i.checked = hit
      })
    }
    // 学习目标：站点给的是 learningGoals[].grade；草稿里存的是 goalRatings{id:值}
    const goals = Array.isArray(cli.learningGoals) ? cli.learningGoals : []
    if (goals.length) {
      for (const tr of block.querySelectorAll('tr[data-goal-id]')) {
        const g = goals.find((x) => String(x.id) === tr.dataset.goalId)
        if (!g) continue
        const inputs = tr.querySelectorAll('input[type=radio]')
        const want = Number(g.grade) || 0
        inputs.forEach((inp) => { inp.checked = want !== 0 && Number(inp.value) === want })
      }
    } else if (saved.goalRatings && typeof saved.goalRatings === 'object') {
      for (const tr of block.querySelectorAll('tr[data-goal-id]')) {
        const want = Number(saved.goalRatings[tr.dataset.goalId]) || 0
        tr.querySelectorAll('input[type=radio]').forEach((inp) => { inp.checked = want !== 0 && Number(inp.value) === want })
      }
    }
  })
  updateCount()
}

async function loadReport() {
  const sn = currentSessionSn()
  if (!sn) { alert('先选一节课'); return }
  setState('读取报告表单…')
  setReportHint('读取中…')
  try {
    const r = await fetchJson(`${API}/report?sessionSn=${encodeURIComponent(sn)}`, undefined, (sec) => {
      if (sec >= 3) setState(`读取报告表单…（已等 ${sec} 秒）`)
    })
    if (!r.ok) { setState('读取失败：' + (r.error || ''), 'bad'); setReportHint(r.error || '读取失败'); return }
    const f = r.form
    currentSession = { sessionSn: sn, ...(f.clientSn ? { clientSn: f.clientSn } : {}) }

    applyReportFields(f)
    revealReport()
    // 站点表单本身就是"上次编辑结果"，读回来就当作缓存存一份
    writeReportCache(sn, f)
    setReportHint('已从站点读取（可编辑，改动会自动缓存）')
    setState('表单已载入', 'ok')
  } catch (e) {
    setState('读取失败：' + e.message, 'bad')
    setReportHint('读取失败：' + e.message)
  }
}

// ---------- AI 起草 ----------
async function draft() {
  const sn = currentSessionSn()
  if (!sn) { alert('先选一节课'); return }
  const materialId = selectedMaterialId()
  setState('抓取素材与学生档案…')
  $('draftBtn').disabled = true
  try {
    const r = await fetchJson(`${API}/draft`, {
      method: 'POST',
      headers: { 'content-type': 'application/json' },
      body: JSON.stringify({ sessionSn: sn, materialId }),
    }, (sec) => {
      if (sec >= 3) setState(`抓取素材与学生档案…（已等 ${sec} 秒）`)
    })
    if (!r.ok) { setState('起草失败：' + (r.error || ''), 'bad'); return }
    draftContext = r
    renderContext(r)
    setState('素材已就绪', 'ok')
    // 说明：真正的英文措辞由对话里的模型生成；这里只把素材摊开
    const hint = $('actionHint')
    hint.textContent = '素材已载入。让对话里的 agent 依据这些内容写 Client\'s Progress，再贴回下面的输入框。'
  } catch (e) {
    if (e && e.name === 'AbortError') setState(`起草超时（${LONG_TIMEOUT_MS / 1000} 秒）`, 'bad')
    else setState('起草失败：' + e.message, 'bad')
  } finally {
    $('draftBtn').disabled = false
  }
}

function renderContext(r) {
  const box = $('contextBody')
  box.innerHTML = ''
  const c = r.client
  if (c) {
    const h = el('h3', null, `学生：${c.name || '—'} · Level ${c.level || '—'}`)
    box.appendChild(h)
    const meta = el('div', 'tagline')
    const bits = []
    if (c.age) bits.push(`${c.age} 岁`)
    if (c.sessions) bits.push(`共 ${c.sessions.total} 节 / 与你 ${c.sessions.withYou} 节`)
    if (c.tags && c.tags.length) bits.push(`标签：${c.tags.join(' / ')}`)
    meta.textContent = bits.join(' · ')
    box.appendChild(meta)
    if (c.prefer && c.prefer.length) {
      box.appendChild(el('h3', null, '偏好'))
      const d = el('div', 'note-item', c.prefer.join('\n'))
      box.appendChild(d)
    }
    if (c.comments && c.comments.length) {
      box.appendChild(el('h3', null, `Last ${c.comments.length} Sessions' Review`))
      for (const cm of c.comments) {
        const d = el('div', 'comment', `[${cm.date}${cm.conName ? ' · ' + cm.conName : ''}]\n${cm.comment}`)
        box.appendChild(d)
      }
    }
    if (c.taSuggestions && c.taSuggestions.length) {
      box.appendChild(el('h3', null, 'Teachers\' notes for Teaching Assistant'))
      for (const t of c.taSuggestions) {
        const tag = t.tags && t.tags.length ? ` [${t.tags.join(', ')}]` : ''
        box.appendChild(el('div', 'comment', `[${t.date}${t.conName ? ' · ' + t.conName : ''}]${tag}\n${t.content}`))
      }
    }
  }
  if (r.material) {
    box.appendChild(el('h3', null, `课件：${r.material.title || '—'}（${r.material.slideCount} 张）`))
    for (const n of r.material.notes || []) {
      box.appendChild(el('div', 'note-item', `P${n.page}\n${n.text}`))
    }
  }
  $('contextPanel').hidden = false
}

// ---------- 收集表单 ----------
function collectFields() {
  // 课件评分（整节课一份）
  const ratings = {}
  for (const k of RATING_ROWS) {
    const v = getRating(k)
    if (v !== null) ratings[k] = v
  }
  const matRatings = {}
  for (const k of ['length', 'purpose', 'usability']) {
    const v = getRating(k)
    if (v !== null) matRatings[k] = v
  }

  // 每位学生一块
  const students = []
  reportBlocks.forEach((block, i) => {
    const sr = {}
    for (const k of RATING_ROWS) {
      const v = getRating(k, block)
      if (v !== null) sr[k] = v
    }
    const presence = block.querySelector('input[name$="presence"]:checked')?.value || 'onTime'
    const tags = [...block.querySelectorAll('input[name=tag]:checked')].map((x) => x.value).join(',')
    const client = reportClients[i] || {}
    students.push({
      clientSn: client.clientSn || block.dataset.clientSn || '',
      name: client.name || block.querySelector('.client-name')?.textContent || '',
      clientProgress: block.querySelector('.client-progress')?.value || '',
      teachersNote: block.querySelector('.teachers-note')?.value || '',
      ratings: sr,
      presenceStatus: presence,
      hasTechnicalProblem: !!block.querySelector('.tech-problem')?.checked,
      suggestionTag: tags,
      goalRatings: collectGoalRatings(block),
    })
  })

  const material = {
    length: matRatings.length,
    purpose: matRatings.purpose,
    usability: matRatings.usability,
    containsError: document.querySelector('input[name=containsError]:checked')?.value === 'true',
    comments: $('materialComments').value,
  }

  // 单人课时保持扁平字段（兼容旧接口）；多人时用 students
  if (students.length <= 1) {
    const s = students[0] || {}
    return {
      clientProgress: s.clientProgress || '',
      teachersNote: s.teachersNote || '',
      ratings: s.ratings || {},
      material,
      presenceStatus: s.presenceStatus || 'onTime',
      hasTechnicalProblem: !!s.hasTechnicalProblem,
      suggestionTag: s.suggestionTag || '',
      goalRatings: s.goalRatings || {},
      students,
    }
  }
  return { students, material }
}

function updateCount() {
  // 每块各有一个计数器
  for (const block of reportBlocks) {
    const ta = block.querySelector('.client-progress')
    const cnt = block.querySelector('.char-count')
    if (!ta || !cnt) continue
    const n = ta.value.length
    cnt.textContent = String(n)
    const wrap = cnt.parentElement
    if (wrap) wrap.classList.toggle('warn', n > 950 || (n > 0 && n < 50))
  }
}

// 表单任何字段变化都自动缓存，这样"上次编辑结果"始终是最新的
function autoSaveReport() {
  const sn = currentSessionSn()
  if (!sn) return
  writeReportCache(sn, collectFields())
}

// ---------- 校验 / 提交 ----------
async function send(confirm) {
  const sn = currentSessionSn()
  const out = $('output')
  out.hidden = false
  out.textContent = confirm ? '提交中…' : '校验中…'
  try {
    const r = await fetchJson(`${API}/submit`, {
      method: 'POST',
      headers: { 'content-type': 'application/json' },
      body: JSON.stringify({ sessionSn: sn, fields: collectFields(), confirm }),
    })
    out.textContent = JSON.stringify(r, null, 2)
    if (r.ok && r.submitted) {
      setState('已提交', 'ok')
    } else if (r.ok && r.dryRun) {
      setState('校验通过（未提交）', 'ok')
    } else {
      setState('未通过：' + (r.error || ''), 'bad')
    }
  } catch (e) {
    out.textContent = '请求失败：' + (e && e.name === 'AbortError' ? `超时（${LONG_TIMEOUT_MS / 1000} 秒）` : e.message)
    setState('请求失败', 'bad')
  }
}

// ---------- 讲稿生成 ----------
// ---------- AI 调用监视器 ----------
let monitorTimer = null
function esc(s) {
  return String(s ?? '').replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]))
}
async function loadMonitor() {
  const body = $('monitorBody')
  try {
    const r = await fetch(`${API}/monitor`).then((x) => x.json())
    if (!r.ok) { body.textContent = '读取失败：' + (r.error || '未知'); return }
    const entries = r.entries || []
    if (!entries.length) { body.innerHTML = '<span class="hint">（暂无记录）——点「生成讲稿」后这里会显示 AI 的输入与输出</span>'; return }
    body.innerHTML = entries.slice().reverse().map((e) => {
      const ts = (e.ts || '').replace('T', ' ').slice(0, 19)
      const err = e.error ? `<span class="badge err">error</span><pre>${esc(e.error)}</pre>` : ''
      if (e.kind === 'material') {
        const keys = (e.fileKeysSample || []).map((k) => esc(k)).join(', ') || '（无）'
        const found = (e.audioByPage || []).map((a) => `P${a.page}: ${esc(a.url)}`).join('\n') || '（未从字段发现音频 URL）'
        const cap = (e.audioCaptured || []).map((a) => `P${a.page}: ${Math.round((a.bytes || 0) / 1024)}KB ${a.error ? '[失败:' + esc(a.error) + ']' : ''} ${esc(a.url)}`).join('\n') || '（未发现 / 未下载音频）'
        return `<div class="monitor-entry"><div class="meta"><span class="badge call">MATERIAL</span>${esc(e.sessionSn || '')} · ${ts}</div>` +
          `<div class="monitor-part"><span class="role">文件字段:</span> ${keys}</div>` +
          `<div class="monitor-part"><span class="role">字段发现的音频:</span><pre>${found}</pre></div>` +
          `<div class="monitor-part"><span class="role">实际下载:</span><pre>${cap}</pre></div></div>`
      }
      if (e.kind === 'call') {
        const parts = (e.messages || []).map((m) =>
          `<div class="monitor-part"><span class="role">[${esc(m.role)}]</span> ` +
          (m.parts || []).map((p) => p.type === 'image' ? `<span class="txt">${esc(p.text)}</span>` : `<pre>${esc(p.text)}</pre>`).join('') +
          `</div>`
        ).join('')
        const model = `${esc(e.provider || '?')}/${esc(e.model || '?')}`
        const sysFlag = e.supportsImages === true ? '图片能力:是' : (e.supportsImages === false ? '图片能力:否' : '')
        return `<div class="monitor-entry"><div class="meta"><span class="badge call">CALL</span>${esc(e.purpose || '')} · ${ts} · ${model} · ${sysFlag} · 系统提示 ${(e.system || '').length} 字</div>${parts}${err}</div>`
      }
      const pages = e.pages != null ? ` · ${e.pages} 页` : ''
      return `<div class="monitor-entry"><div class="meta"><span class="badge result">RESULT</span>${esc(e.purpose || '')} · ${ts} · ${esc(e.provider || '?')}/${esc(e.model || '?')}${pages} · ok=${e.ok}</div><pre>${esc(e.raw || '')}</pre>${err}</div>`
    }).join('')
  } catch (e) {
    body.textContent = '读取异常：' + e.message
  }
}

// 讲稿生成：由「生成讲稿」按钮显式触发，不与「刷新备课资料」耦合。
// 后端会通读真实课件图片（视觉模型）+ 教学指南，先把握整节课再逐页写稿；
// refresh=true 时即使已有讲稿也会重新生成。
async function generateScript({ refresh = false } = {}) {
  const sn = currentSessionSn()
  if (!sn) { alert('先选一节课'); return false }
  if (!materialContext || !materialContext.slides || !materialContext.slides.length) {
    alert('请先点「刷新备课资料」下载这节课的课件，再生成讲稿'); return false
  }
  const hasScript = !!materialContext.scriptUrl
  if (hasScript && !refresh) {
    if (!confirm('这节课已有讲稿。重新生成会用视觉 AI 覆盖当前讲稿（改编过的版本也会丢失），确定继续？')) return false
    refresh = true
  }
  const btn = $('genScriptBtn')
  const status = $('scriptStatus')
  const prevDisabled = btn.disabled
  btn.disabled = true
  status.textContent = '生成讲稿中…（视觉 AI 通读课件，通常几十秒到一两分钟）'
  setState('生成讲稿中…')
  try {
    const r = await fetchJson(`${API}/script-generate`, {
      method: 'POST',
      headers: { 'content-type': 'application/json' },
      body: JSON.stringify({ sessionSn: sn, refresh }),
    }, (sec) => { status.textContent = `生成讲稿中…（已等 ${sec} 秒）` })
    if (!r.ok) {
      // 失败时把「每个模型为什么不合适」列出来，方便用户判断该换哪个模型
      let msg = r.error || '未知'
      if (Array.isArray(r.attempts) && r.attempts.length) {
        msg += '\n尝试过的模型：\n' + r.attempts.map((a) => `  · ${a.provider}/${a.model}：${a.ok ? '成功' : a.note}`).join('\n')
      }
      if (r.hint) msg += '\n' + r.hint
      status.textContent = '生成失败：' + (r.error || '未知')
      setState('讲稿生成失败', 'bad')
      alert('讲稿生成失败：' + msg)
      return false
    }
    materialContext.scriptUrl = r.scriptUrl || `/tutorabc-report/data/${sn}/script.json`
    // 重新拉取讲稿并渲染当前页
    const fresh = await fetch(`${materialContext.scriptUrl}?t=${Date.now()}`).then((x) => x.json())
    scriptData = fresh
    renderScriptPage()
    const sp = currentScriptPage()
    $('scriptTime').hidden = !(sp && sp.talk)
    if (sp && sp.talk) $('scriptTime').textContent = `讲稿 ${sp.t0}–${sp.t1} min · 学生说 ~${sp.talk} min`
    status.textContent = (r.message || '讲稿已生成') + (r.model ? `（模型 ${r.provider}/${r.model}，${r.imageCount ?? '?'} 张图）` : '')
    setState('讲稿已就绪', 'ok')
    return true
  } catch (e) {
    status.textContent = '生成异常：' + (e && e.name === 'AbortError' ? '超时' : e.message)
    setState('讲稿生成失败', 'bad')
    return false
  } finally {
    btn.disabled = prevDisabled
  }
}

// ---------- 下载备课资料（图片 + 学生信息 + 备注） ----------
// silent=true 表示由「备课资料」tab 触发，不再递归调用 switchView。
async function loadMaterial({ silent = false, refresh = false } = {}) {
  const sn = currentSessionSn()
  if (!sn) { alert('先选一节课'); return }
  const materialId = selectedMaterialId()
  $('reloadMaterial').disabled = true
  const hint = $('viewHint')
  hint.textContent = '抓取备课资料中…'
  setState('下载备课资料…')
  try {
    const r = await fetchJson(`${API}/material`, {
      method: 'POST',
      headers: { 'content-type': 'application/json' },
      body: JSON.stringify({ sessionSn: sn, materialId, refresh }),
    }, (sec) => {
      if (sec >= 3) hint.textContent = `抓取备课资料中…（已等 ${sec} 秒）`
    })
    if (!r.ok) {
      hint.textContent = r.error || '下载失败'
      setState('下载失败：' + (r.error || ''), 'bad')
      return
    }
    materialContext = r
    renderStudent(r)
    renderReviews(r)
    renderGallery(r)
    $('materialPanel').hidden = false
    switchTab('courseware') // 默认落在课件 tab
    const bits = [`${r.slideCount} 张图片`]
    if (r.savedCount) bits.push(`已保存 ${r.savedCount} 张`)
    if (r.cached) bits.unshift('（缓存）')
    if (r.note) bits.push(r.note)
    hint.textContent = bits.join(' · ')
    setState('备课资料已就绪', 'ok')
    // 讲稿生成已分离为独立的「生成讲稿」按钮，这里只负责抓资料、不调用 AI。
    const st = $('scriptStatus')
    if (st) st.textContent = r.scriptUrl ? '本课已有讲稿——点「生成讲稿」可重新生成' : '本课还没有讲稿——点「生成讲稿」用视觉 AI 依据真实课件生成'
  } catch (e) {
    hint.textContent = '请求失败：' + (e && e.name === 'AbortError' ? '超时' : e.message)
    setState('下载失败', 'bad')
  } finally {
    $('reloadMaterial').disabled = false
  }
}

// ---------- 学生信息页（含往期评价） ----------
// 一节课可能有多位学生（clientBaseInfoList 每个元素一位），
// 旧版只显示第一位 —— 现在每位都单独成块展示。
function renderStudent(r) {
  const box = $('studentBody')
  box.innerHTML = ''
  const list = Array.isArray(r.clients) && r.clients.length ? r.clients : (r.client ? [r.client] : [])
  if (!list.length) {
    box.appendChild(el('div', 'muted', '没有取到学生档案'))
    return
  }
  if (list.length > 1) {
    box.appendChild(el('div', 'muted', `本节课共 ${list.length} 位学生`))
  }
  for (const c of list) {
    if (list.length > 1) box.appendChild(el('hr', 'sep'))
    // 基本信息
    box.appendChild(el('h3', null, `${c.name || '未知学生'}`))
    const kvBits = []
    if (c.level) kvBits.push(`Level ${c.level}`)
    if (c.age) kvBits.push(`${c.age} 岁`)
    if (c.gender) kvBits.push(c.gender)
    if (c.sessions && (c.sessions.total || c.sessions.withYou)) {
      kvBits.push(`累计 ${c.sessions.total} 节 · 与你 ${c.sessions.withYou} 节`)
    }
    if (kvBits.length) box.appendChild(el('div', 'kv', kvBits.join(' · ')))

    if (c.tags && c.tags.length) {
      box.appendChild(el('h3', null, '标签'))
      const wrap = el('div')
      for (const t of c.tags) {
        const name = typeof t === 'string' ? t : t.name
        if (name) wrap.appendChild(el('span', 'chip', name))
      }
      box.appendChild(wrap)
    }
    if (c.prefer && c.prefer.length) {
      box.appendChild(el('h3', null, '偏好（学生喜欢的教学方式）'))
      for (const p of c.prefer) box.appendChild(el('div', 'note-item', '• ' + p))
    }
    if (c.preferNote) {
      box.appendChild(el('h3', null, '平台备注'))
      box.appendChild(el('div', 'note-item', c.preferNote))
    }
    if (c.dislike && c.dislike.length) {
      box.appendChild(el('h3', null, '不喜欢'))
      for (const p of c.dislike) box.appendChild(el('div', 'note-item', '• ' + p))
    }
    if (c.interests && c.interests.length) {
      box.appendChild(el('h3', null, '兴趣'))
      box.appendChild(el('div', 'kv', c.interests.map((i) => String(i).trim()).filter(Boolean).join(' · ')))
    }
  }
}

// ---------- 教师评价（往期评语 + TA 内部备注）单独一个 tab ----------
// 多人一节课：每位学生的往期评价分段展示，别只显示第一位。
function renderReviews(r) {
  const box = $('reviewsBody')
  box.innerHTML = ''
  const list = Array.isArray(r.clients) && r.clients.length ? r.clients : (r.client ? [r.client] : [])
  if (!list.length) {
    box.appendChild(el('div', 'muted', '没有取到学生档案，也就没有往期评价'))
    return
  }
  let any = false
  for (const c of list) {
    const hasReviews = c.comments && c.comments.length
    const hasTa = c.taSuggestions && c.taSuggestions.length
    if (!hasReviews && !hasTa) continue
    any = true
    if (list.length > 1) box.appendChild(el('h3', 'review-student', c.name || '未知学生'))
    if (hasReviews) {
      box.appendChild(el('h3', null, `往期评价（Last ${c.comments.length} Sessions' Review）`))
      for (const cm of c.comments) {
        const d = el('div', 'comment')
        d.appendChild(el('div', 'comment-head', `[${cm.date || '日期未知'}${cm.conName ? ' · ' + cm.conName : ''}]`))
        d.appendChild(el('div', null, cm.comment || ''))
        box.appendChild(d)
      }
    }
    if (hasTa) {
      box.appendChild(el('h3', null, '内部备注（Teachers\' notes for TA）'))
      for (const t of c.taSuggestions) {
        const d = el('div', 'comment ta')
        const tag = t.tags && t.tags.length ? ` [${t.tags.join(', ')}]` : ''
        d.appendChild(el('div', 'comment-head', `[${t.date || '日期未知'}${t.conName ? ' · ' + t.conName : ''}]${tag}`))
        d.appendChild(el('div', null, t.content || ''))
        box.appendChild(d)
      }
    }
  }
  if (!any) box.appendChild(el('div', 'muted', '这些学生还没有往期评价'))
}

// ---------- tab 切换 ----------
function switchTab(name) {
  document.querySelectorAll('.tab').forEach((t) => t.classList.toggle('active', t.dataset.tab === name))
  const map = { student: 'tabStudent', reviews: 'tabReviews', courseware: 'tabCourseware' }
  document.querySelectorAll('.tab-pane').forEach((p) => p.classList.toggle('active', p.id === map[name]))
  // 只有课件 tab 显示时，键盘左右方向键才翻页（不影响输入）
  activeTab = name
}
let activeTab = 'student'

// ---------- 课件图片浏览（横向箭头 + 键盘方向键切换） ----------
function renderGallery(r) {
  const slides = r.slides || []
  if (slides.length === 0) return
  galleryIndex = 0
  scriptData = null
  // 缩略图
  const thumbs = $('galleryThumbs')
  thumbs.innerHTML = ''
  slides.forEach((s, i) => {
    const img = el('img')
    img.src = s.url
    img.alt = `第 ${i + 1} 页`
    img.title = `第 ${i + 1} 页`
    img.addEventListener('click', () => showSlide(i))
    thumbs.appendChild(img)
  })
  // 有讲稿就去取 script.json（与课件同目录的静态文件）
  if (r.scriptUrl) {
    fetch(r.scriptUrl).then((x) => x.json()).then((data) => {
      scriptData = data
      renderScriptPage()
      // showSlide 可能早于讲稿加载完成，这里补一次页码/时长提示
      const sp = currentScriptPage()
      $('scriptTime').hidden = !(sp && sp.talk)
      if (sp && sp.talk) $('scriptTime').textContent = `讲稿 ${sp.t0}–${sp.t1} min · 学生说 ~${sp.talk} min`
    }).catch(() => { scriptData = null })
  } else {
    scriptData = null
  }
  showSlide(0)
}

// 当前页对应的讲稿页：pages[].slide 与幻灯片页码一一对应
function currentScriptPage() {
  if (!scriptData || !Array.isArray(scriptData.pages)) return null
  return scriptData.pages.find((p) => Number(p.slide) === galleryIndex + 1) || null
}

function renderScriptPage() {
  const box = $('scriptBody')
  box.innerHTML = ''
  const p = currentScriptPage()
  if (!p) {
    // 没有讲稿时，至少把这一页的 TutorABC teaching guides 显示出来
    box.appendChild(el('div', 's-empty', '这一页还没有讲稿脚本，下面是 TutorABC 的原始教学指南。'))
    appendGuidesSection(box)
    return
  }
  box.appendChild(el('h4', null, `${p.slide}. ${p.title || p.short || ''}`))
  const meta = [`${p.t0}–${p.t1} min`, `学生说 ~${p.talk} min`, p.role || ''].filter(Boolean).join(' · ')
  box.appendChild(el('div', 'script-meta', meta))

  if (p.say && p.say.length) {
    box.appendChild(el('div', 's-sec', 'Say'))
    for (const line of p.say) {
      const d = el('div', 's-say')
      d.innerHTML = line // 讲稿里用了 <b>/<i> 做强调，是可信的本地文件
      box.appendChild(d)
    }
  }
  if (p.ask && p.ask.length) {
    box.appendChild(el('div', 's-sec', 'Ask — invite her to speak'))
    for (const a of p.ask) {
      const d = el('div', 's-ask')
      const b = el('b'); b.innerHTML = a.q || ''
      d.appendChild(b)
      if (a.wait) d.appendChild(el('span', null, '↳ ' + a.wait))
      box.appendChild(d)
    }
  }
  if (p.cn) {
    box.appendChild(el('div', 's-sec', '中文提示'))
    const d = el('div', 's-cn'); d.innerHTML = p.cn; box.appendChild(d)
  }
  if (p.ipa && p.ipa.length) {
    box.appendChild(el('div', 's-sec', 'Boardwords / IPA（点一下复制）'))
    const d = el('div', 's-ipa')
    for (const [w, ipa] of p.ipa) {
      const chip = el('span', 'ipa-chip', `${w} ${ipa}`)
      chip.setAttribute('data-copy', `${w} ${ipa}`)
      chip.title = '点击复制'
      d.appendChild(chip)
    }
    box.appendChild(d)
  }
  if (p.pair) {
    box.appendChild(el('div', 's-sec', 'Word pair'))
    const d = el('div', 's-pair')
    const a = p.pair.a || {}, b = p.pair.b || {}
    d.innerHTML = `<b>${a.w || ''}</b> ${a.ipa || ''} — ${a.cn || ''} · ${a.gloss || ''}<br>` +
                  `<b>${b.w || ''}</b> ${b.ipa || ''} — ${b.cn || ''} · ${b.gloss || ''}` +
                  (p.pair.tip ? `<br><span class="muted">${p.pair.tip}</span>` : '')
    box.appendChild(d)
  }
  if (p.watch) {
    box.appendChild(el('div', 's-sec', 'Watch / correct'))
    const d = el('div', 's-watch'); d.innerHTML = p.watch; box.appendChild(d)
  }
  if (p.notes) {
    box.appendChild(el('div', 's-sec', 'Script notes'))
    const d = el('div', 's-notes'); d.innerHTML = p.notes; box.appendChild(d)
  }
  // TutorABC 原始教学指南并入讲稿（取代原来独立的 guides 面板）
  appendGuidesSection(box)
}

// ---------- AI 改编整篇讲稿 ----------
const ADAPT_PRESETS = {
  examples: 'For each key vocabulary word or phrase on every page, add 1-2 short example sentences the student can relate to. Keep the teacher lines brief.',
  answerAsk: 'For every Ask question, add a short sample answer after "wait" (the expected answer phrasing), so the teacher has the answer ready. Keep it natural and A2-level.',
  moreSpeaking: 'Create more chances for the student to speak: add one extra follow-up question per page that invites her to give a full sentence or a personal opinion. Shorten the teacher lines.',
  simplify: 'Simplify the vocabulary and sentence structures in say/ask to clearly A2 level. Keep the meaning, use shorter sentences.',
  boardwords: 'Add IPA for difficult-to-pronounce words and useful boardwords into "watch" or "notes" on each page where relevant.',
}

async function adaptScript() {
  const sn = currentSessionSn()
  if (!sn) { alert('先选一节课'); return }
  const instruction = $('adaptInstruction').value.trim()
  if (!instruction) { alert('先写改编指令'); return }
  if (!confirm('将按你的指令改编整篇讲稿（只改讲稿文字，不动课件/学生/报告）。这会调用 AI 并覆盖当前讲稿，确定继续？')) return

  const btn = $('adaptBtn')
  const status = $('adaptStatus')
  btn.disabled = true
  status.textContent = 'AI 改编中…（通常几十秒）'
  setState('AI 改编讲稿中…')
  try {
    const r = await fetchJson(`${API}/script-adapt`, {
      method: 'POST',
      headers: { 'content-type': 'application/json' },
      body: JSON.stringify({ sessionSn: sn, instruction }),
    }, (sec) => { if (sec >= 3) status.textContent = `AI 改编中…（已等 ${sec} 秒）` })
    if (!r.ok) {
      status.textContent = '改编失败：' + (r.error || '未知')
      setState('改编失败', 'bad')
      alert('改编失败：' + (r.error || '未知') + '\n原讲稿未被改动。')
      return
    }
    // 重新读取 script.json 显示最新内容
    const fresh = await fetch(`${materialContext.scriptUrl}?t=${Date.now()}`).then((x) => x.json())
    scriptData = fresh
    renderScriptPage()
    const sp = currentScriptPage()
    $('scriptTime').hidden = !(sp && sp.talk)
    if (sp && sp.talk) $('scriptTime').textContent = `讲稿 ${sp.t0}–${sp.t1} min · 学生说 ~${sp.talk} min`
    status.textContent = r.message || '已改编'
    setState('讲稿已更新', 'ok')
  } catch (e) {
    status.textContent = '改编失败：' + (e && e.name === 'AbortError' ? '超时' : e.message)
    setState('改编失败', 'bad')
  } finally {
    btn.disabled = false
  }
}

function appendGuidesSection(box) {
  const notes = (materialContext?.notes || []).filter((n) => Number(n.page) === galleryIndex + 1)
  box.appendChild(el('div', 's-sec', 'TutorABC teaching guides'))
  const d = el('div', 's-notes guide-original')
  d.textContent = notes.map((n) => n.text).join('\n\n') || '（这一页没有教学备注）'
  box.appendChild(d)
}

function showSlide(i) {
  const slides = materialContext?.slides || []
  if (slides.length === 0) return
  galleryIndex = Math.max(0, Math.min(slides.length - 1, i))
  const s = slides[galleryIndex]
  $('galleryImg').src = s.url
  $('galleryImg').alt = `课件第 ${galleryIndex + 1} 页`
  $('galleryCounter').textContent = `${galleryIndex + 1} / ${slides.length}`
  // 本页音频：materialContext.audio 里按 page 找，切页时切换音源并停掉上一页播放
  const player = $('audioPlayer')
  const bar = $('audioBar')
  const track = (materialContext?.audio || []).find((a) => Number(a.page) === galleryIndex + 1)
  player.pause()
  if (track && track.url) {
    if (player.getAttribute('src') !== track.url) player.src = track.url
    bar.hidden = false
  } else {
    bar.hidden = true
    player.removeAttribute('src')
    player.load()
  }
  $('galleryPrev').disabled = galleryIndex === 0
  $('galleryNext').disabled = galleryIndex === slides.length - 1
  // 高亮缩略图
  const thumbs = $('galleryThumbs').querySelectorAll('img')
  thumbs.forEach((t, idx) => t.classList.toggle('active', idx === galleryIndex))
  if (thumbs[galleryIndex]) thumbs[galleryIndex].scrollIntoView({ block: 'nearest', inline: 'nearest' })
  $('scriptPageLabel').textContent = `· P${galleryIndex + 1}`
  // Teacher script（含 TutorABC teaching guides 小节）
  const sp = currentScriptPage()
  $('scriptTime').hidden = !(sp && sp.talk)
  if (sp && sp.talk) $('scriptTime').textContent = `讲稿 ${sp.t0}–${sp.t1} min · 学生说 ~${sp.talk} min`
  renderScriptPage()
}

// ---------- 绑定 ----------
window.addEventListener('DOMContentLoaded', () => {
  buildRatingRows()
  // 切到本界面时只恢复上次缓存的课表，不自动查询站点（查询要用户点「刷新课表」）
  restoreSessions()
  // 没选到课时操作按钮都该禁用（restoreSessions 有缓存时会自己调一次）
  onSessionChanged()
  // 默认进入"备课资料"视图：有缓存就显示缓存，没有才抓取
  // （不自动读报告表单——报告只在用户明确点"课后报告"tab 时才加载/恢复）
  if (currentSessionSn()) switchView('material')

  $('reloadSessions').addEventListener('click', loadSessions)
  $('draftBtn').addEventListener('click', draft)
  $('reloadMaterial').addEventListener('click', () => loadMaterial({ refresh: true }))
  $('genScriptBtn').addEventListener('click', () => generateScript())
  $('reloadReport').addEventListener('click', loadReport)
  $('galleryPrev').addEventListener('click', () => showSlide(galleryIndex - 1))
  $('galleryNext').addEventListener('click', () => showSlide(galleryIndex + 1))
  // 选课变化
  $('sessionSelect').addEventListener('change', onSessionChanged)
  // 内部 tab 切换（学生信息 / 教师评价 / 课件）
  document.querySelectorAll('.tab').forEach((t) => t.addEventListener('click', () => switchTab(t.dataset.tab)))
  // AI 改编讲稿：展开/收起输入框
  $('adaptToggle').addEventListener('click', () => {
    const box = $('adaptBox')
    box.hidden = !box.hidden
    $('adaptToggle').textContent = box.hidden ? 'AI 改编' : '收起'
    if (!box.hidden) $('adaptInstruction').focus()
  })
  $('adaptBtn').addEventListener('click', adaptScript)
  // 预设指令按钮：点一下把指令写进输入框（可再编辑）
  document.querySelectorAll('.preset').forEach((b) => b.addEventListener('click', () => {
    const key = b.dataset.preset
    const text = ADAPT_PRESETS[key] || ''
    const ta = $('adaptInstruction')
    // 多选叠加：已选的预设指令拼在一起
    if (b.classList.contains('active')) {
      b.classList.remove('active')
      ta.value = ta.value.split('\n').filter((line) => line !== text).join('\n')
    } else {
      b.classList.add('active')
      ta.value = ta.value.trim() ? ta.value.trim() + '\n' + text : text
    }
    if (ta.value) $('adaptBox').hidden = false
  }))
  // IPA / 词表 chip 点击复制
  document.getElementById('scriptBody').addEventListener('click', (e) => {
    const chip = e.target.closest('.ipa-chip')
    if (!chip) return
    const val = chip.getAttribute('data-copy') || chip.textContent
    if (navigator.clipboard && navigator.clipboard.writeText) {
      navigator.clipboard.writeText(val).then(() => {
        chip.style.background = '#cfe8cf'
        setTimeout(() => { chip.style.background = '' }, 800)
      }).catch(() => {})
    }
  })
  // 主视图切换（备课资料 / 课后报告），点 tab 即触发加载或恢复缓存
  document.querySelectorAll('.view-btn').forEach((b) => b.addEventListener('click', () => switchView(b.dataset.view)))
  // 表单任意编辑 → 自动缓存"上次编辑结果"
  // sessionSelect 是选课用的，不属于表单字段，跳过（否则会用空表单覆盖缓存）
  document.querySelectorAll('input, textarea, select').forEach((node) => {
    if (node.id === 'sessionSelect') return
    node.addEventListener('input', autoSaveReport)
    node.addEventListener('change', autoSaveReport)
  })
  // 键盘左右方向键翻页：仅在课件 tab 且焦点不在输入框/文本域时生效
  document.addEventListener('keydown', (e) => {
    if (currentView !== 'material' || activeTab !== 'courseware' || !materialContext?.slides?.length) return
    const tag = (e.target.tagName || '').toLowerCase()
    if (tag === 'input' || tag === 'textarea' || tag === 'select') return
    if (e.key === 'ArrowLeft') { e.preventDefault(); showSlide(galleryIndex - 1) }
    else if (e.key === 'ArrowRight') { e.preventDefault(); showSlide(galleryIndex + 1) }
  })
  // 每位学生的正文输入框各自更新计数（块是动态生成的，用事件委托）
  $('clientBlocks').addEventListener('input', (e) => {
    if (e.target && e.target.classList.contains('client-progress')) updateCount()
  })
  $('dryRun').addEventListener('click', () => send(false))
  $('submitBtn').addEventListener('click', () => {
    // 每位学生的 Client's Progress 都要在 50~950 字符内
    const bad = []
    reportBlocks.forEach((block, i) => {
      const ta = block.querySelector('.client-progress')
      const n = ta ? ta.value.length : 0
      if (n < 50 || n > 950) {
        const name = block.querySelector('.client-name')?.textContent || `第 ${i + 1} 位学生`
        bad.push(`${name}：${n} 字符`)
      }
    })
    if (bad.length) {
      alert(`Client\'s Progress 需要 50~950 字符。\n${bad.join('\n')}`)
      return
    }
    if (!confirm('确认提交这份报告？提交后客户端可见，且站点不允许重复提交。')) return
    send(true)
  })
  $('toggleContext').addEventListener('click', () => {
    const b = $('contextBody')
    b.hidden = !b.hidden
    $('toggleContext').textContent = b.hidden ? '展开' : '收起'
  })
  // AI 监视器
  $('monitorToggle').addEventListener('click', () => {
    const p = $('monitorPanel')
    p.hidden = !p.hidden
    if (!p.hidden) { loadMonitor(); if (!monitorTimer) monitorTimer = setInterval(loadMonitor, 3000) }
  })
  $('monitorClose').addEventListener('click', () => {
    $('monitorPanel').hidden = true
    if (monitorTimer) { clearInterval(monitorTimer); monitorTimer = null }
  })
  $('monitorRefresh').addEventListener('click', loadMonitor)
  $('monitorClear').addEventListener('click', async () => {
    if (!confirm('清空 AI 监视器记录？')) return
    await fetch(`${API}/monitor`, { method: 'DELETE' })
    loadMonitor()
  })
})
