// ===========================================================================
// utils.typ — 华华雅思 的公共工具函数库
//
// 内容大致分为六组：
//   1. 评分仪表盘   band-dial / band
//   2. 图标与标签   awesome / topic / source / category
//   3. 版式工具     eqcolumns / plan
//   4. 引用与范文   prompt / resp
//   5. 点评         appraise
// 所有函数都只依赖 Typst 内置原语与下面两个字体/图标包。
// ===========================================================================

#import "@preview/bookly:5.2.0": *
#import "@preview/fontawesome:0.6.2": fa-icon

// ---------------------------------------------------------------------------
// 1. 评分仪表盘
// ---------------------------------------------------------------------------

/// 画一个半圆仪表盘（纯原生实现，不依赖任何图表包）。
///
/// 从左到右依次为：浅灰色底环、按成绩着色的进度弧、指针与中心圆点，
/// 表盘下方居中显示分值（grade）与标签（label）。刻意不绘制 5 / 9 两端的刻度文字。
///
/// - grade: 分数，取值 5–9；超出范围会被夹到两端
/// - label: 表盘下方的文字标签，如 "TA"；传 none 则不显示
/// - size: 表盘直径
/// - arc-color: 进度弧颜色（指针固定为黑色）
#let band-dial(grade, label, size: 1cm, arc-color: red) = {
  // 几何参数：外半径、内孔半径、圆心；分制跨度为 9 - 5 = 4。
  let r = size / 2
  let hole = r * 0.6
  let (cx, cy) = (r, r)
  let range = 4
  let norm = calc.clamp((grade - 5) / range, 0, 1)
  // 角度约定：0° 朝右，90° 朝下；表盘从 -180°（左）扫到 0°（右）。
  let needle-angle = (-180 + norm * 180) * 1deg

  // 沿圆弧取点，用于拼出圆环扇区。每 5° 一段，弧越短段数越少。
  let arc-pts(rad, start, end) = {
    let span = end - start
    let n = calc.max(int(calc.abs(span) / 5), 3)
    array.range(n + 1).map(i => {
      let a = (start + span * i / n) * 1deg
      (cx + rad * calc.cos(a), cy + rad * calc.sin(a))
    })
  }

  // 环形扇区（甜甜圈片）：外弧正向、内弧反向，首尾相连成多边形。
  // 跨度不足 0.01° 时返回 none，避免零值留下一条细线。
  let wedge(start, end, fill) = {
    let span = calc.abs(end - start)
    if span < 0.01 { none } else {
      polygon(fill: fill, stroke: none,
        ..arc-pts(r, start, end), ..arc-pts(hole, end, start))
    }
  }

  // 字号随表盘尺寸缩放，但设下限，保证 1cm 时仍可读。
  let cap-r = calc.max(2pt, size * 0.04)
  let val-sz = calc.max(8pt, calc.min(size * 0.15, 14pt))
  let lab-sz = calc.max(7pt, size * 0.1)
  // 总高度 = 上半圆 + 圆点 + 分值行 +（有标签时）标签行。
  // 注意：此式必须写在一行——markup 模式下以 `+` 开头的续行会被当成列表。
  let total-h = cy + cap-r + 3pt + val-sz + 1pt + (if label != none { lab-sz + 1pt } else { 0pt })

  // 所有内容都用 place() 绝对定位在一个固定尺寸的盒子里。
  box(width: size, height: total-h)[#{
    place(left + top, wedge(-180, 0, luma(230)))            // 底环
    place(left + top, wedge(-180, -180 + norm * 180, arc-color)) // 进度弧
    place(left + top, line(start: (cx, cy),                 // 指针
      end: (cx + r * 0.85 * calc.cos(needle-angle), cy + r * 0.85 * calc.sin(needle-angle)),
      stroke: 0.6pt + black))
    place(left + top, dx: cx - cap-r, dy: cy - cap-r,       // 中心圆点
      circle(radius: cap-r, fill: black, stroke: none))
    place(left + top, dx: 0pt, dy: cy + cap-r + 3pt,        // 分值
      box(width: size, align(center,
        text(size: val-sz, weight: "bold", fill: black)[#grade])))
    if label != none {                                       // 标签
      place(left + top, dx: 0pt, dy: cy + cap-r + 3pt + val-sz + 1pt,
        box(width: size, align(center,
          text(size: lab-sz, fill: luma(130))[#label])))
    }
  }]
}

/// 在行文中插入一个评分表盘，并按成绩给进度弧着色：
/// ≤6 红、≤7 橙、≤8 黄、其余绿。指针保持黑色。
///
/// - label: 表盘标签，如 "TA" / "CC" / "LR" / "GRA"
/// - grade: 对应分数
#let band(label, grade) = box(
  baseline: 0.3cm,
  band-dial(
    grade,
    label,
    arc-color: if grade < 6 { red }
      else if grade < 7 { orange }
      else if grade < 8 { yellow }
      else { green },
    size: 1cm,
  ))

// ---------------------------------------------------------------------------
// 2. 图标与标签
// ---------------------------------------------------------------------------

/// 按话题名给出对应 Font Awesome 图标；icon-only: true 时只出图标不出文字。
#let awesome(it, icon-only: false) = {
  let dict = (
    环境: "leaf",
    科技: "microchip",
    社会生活: "car-side",
    城市化与全球化: "globe",
    教育: "graduation-cap",
    媒体: "mobile-screen",
    表格: "table",
    柱状图: "chart-simple",
    曲线图: "chart-line",
    饼状图: "chart-pie",
    混合图: "mixer",
    地图: "location-dot",
    流程图: "diagram-project"
  )
  fa-icon(dict.at(it.text, default: none))
  if not icon-only {[ #it]}
}

/// 灰色话题标签（行内小盒子）。
#let topic(body) = box(
  fill: gray.lighten(80%),
  stroke: 1pt + gray,
  radius: 3pt,
  inset: (x: 2pt),
  outset: (y: 2pt),
  text(size: 9pt, body),
)

/// 黄色来源标签（行内小盒子）。
#let source(body) = box(
  fill: yellow.lighten(80%),
  stroke: 1pt + yellow,
  radius: 3pt,
  inset: (x: 2pt),
  outset: (y: 2pt),
  text(size: 9pt, body),
)

/// 蓝色分类标签（行内小盒子）。
#let category(body) = box(
  fill: blue.lighten(80%),
  stroke: 1pt + blue,
  radius: 3pt,
  inset: (x: 2pt),
  outset: (y: 2pt),
  text(size: 9pt, body),
)

// ---------------------------------------------------------------------------
// 3. 版式工具
// ---------------------------------------------------------------------------

/// 把内容排成 n 栏，并先测量单栏高度再设定总高度，使分栏上下对齐。
///
/// - n: 栏数
/// - gutter: 栏间距
/// - content: 待分栏内容
#let eqcolumns(n: 2, gutter: 5%, content) = {
  layout(size => [
    #let (height,) = measure(
      block(
        width: (1/n) * size.width * (1 - float(gutter)*n),
        content,
      ),
    )
    #block(
      height: height / n + 3%,
      columns(n, gutter: gutter, content),
    )
  ])
}

/// 手抄计划块：居中的 PLAN 标题 + 正文，允许跨页。
#let plan(body) = {
  set text(size: 9pt)
  block(breakable: true)[
    #align(center, [#fa-icon("pen-to-square") PLAN])
    #body
    #v(1em)
  ]
}

// ---------------------------------------------------------------------------
// 4. 引用与范文
// ---------------------------------------------------------------------------

/// 题目/引文块；src 不为空时在末尾附一个来源标签。
#let prompt(body, src: none) = quote(
  text(body, weight: "medium"),
  block: true,
  quotes: true,
  attribution: if src != none {source(src)} else {none})

/// 参考范文的分隔标题 + 双栏正文，末尾附来源标签。
///
/// - body: 范文正文
/// - src: 来源，缺省显示「华华」
/// - ord: 范文序号，如「（2）」，为 none 时不显示
#let resp(body, src: none, ord: none) = {
  grid(
    columns: (1fr, auto, 1fr),
    align: center + horizon,
    line(length: 100%, stroke: (thickness: 0.6pt, dash: "dotted")),
    [#h(1em) 参考范文#if ord != none {[（#ord）]} #h(1em)],
    line(length: 100%, stroke: (thickness: 0.6pt, dash: "dotted")),
  )
  eqcolumns(text(font: ("Playwrite NZ Basic", "LXGW WenKai"), weight: "light", size: 10pt)[
    #body

    #h(1fr) #source(if src == none {"华华"} else {src}) #h(1em)
  ])
}

// ---------------------------------------------------------------------------
// 5. 点评
// ---------------------------------------------------------------------------

/// 点评块：虚线后接四项评分表盘，然后是点评正文。
///
/// - ta / cc / lr / gra: Task Response / Coherence / Lexical / Grammar 的分数
/// - 下方注释是整体分（四舍五入到 0.5）的旧算法，暂未启用。
#let appraise(body, ta: 0, cc: 0, lr: 0, gra: 0) = [
  // let mean = (ta + cc + lr + gra) / 4
  // let overall = calc.trunc(mean)
  // let f = calc.fract(mean)
  // if f > 0.7 {overall += 1}
  // else if f > 0.3 {overall += 0.5}

  #box(baseline: -0.2cm,
    line(length: 60%, stroke: (thickness: 0.6pt, dash: "dotted")))
  #h(1fr) 点评： #band("TA", ta) ~ #band("CC", cc) ~ #band("LR", lr) ~ #band("GRA", gra)

  #body
]


// // Information box
// #let info-box = custom-box.with(title: context states.localization.get().note)

// Tip box
#let tip(body) = custom-box(
  title: context states.localization.get().tip, 
  icon: "tip", 
  color: rgb(0, 166, 81))[
  #set text(font: "Noto Sans SC", size: 10pt)
  #body
]

// Warning box
#let warning(body) = custom-box(
  title: context states.localization.get().warning,
  icon: "alert", 
  color: orange)[
  #set text(font: "Noto Sans SC", size: 10pt)
  #body    
]

// // Important box
// #let important-box = custom-box.with(title: "Important", icon: "stop", color: rgb("#f74242"))

// // Proof box
// #let proof-box = custom-box.with(title: context states.localization.get().proof, icon: "report", color: eastern)

// // Question box
// #let question-box = custom-box.with(title: "Question", icon: "question", color: purple)

// // Code box
// #let code-box = custom-box.with(title: "Code", icon: "code", color: rgb(152, 101, 202))