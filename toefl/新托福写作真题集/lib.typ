#import "@preview/fontawesome:0.6.2": *
// ============================================================================
// lib.typ —— 新托福写作练习册的公共样式与组件
// ============================================================================

#let navy = rgb("#12305B")
#let blue = rgb("#2B6CB0")
#let teal = rgb("#0E8A7E")
#let amber = rgb("#B7791F")
#let crimson = rgb("#B83A32")
#let green = rgb("#2F7D4F")
#let slate = rgb("#3F4B5B")

#let ink = rgb("#1B2330")
#let mute = rgb("#6A7686")
#let rule = rgb("#DCE3EC")
#let wash = rgb("#F4F7FB")
#let wash-warm = rgb("#FDF6E9")

#let zh-font = ("Fira Sans", "Source Han Sans SC")
#let en-font = ("Georgia", "Source Han Serif SC")
#let handwriting-font = ("Bad Script", "LXGW WenKai")

// ---------------------------------------------------------------------------
// 小标签
// ---------------------------------------------------------------------------
#let badge(body, color: navy) = box(
  fill: color.lighten(88%),
  stroke: 0.5pt + color.lighten(60%),
  radius: 2pt,
  inset: (x: 4pt, y: 1.5pt),
  text(size: 0.66em, weight: "bold", fill: color, body),
)

#let fidelity-badge(fidelity) = {
  if fidelity == "原文" {
    badge([#fa-icon("circle-check", solid: true, size: 0.95em) #h(0.2em) 考场原文], color: teal)
  } else if fidelity == "整理" {
    badge([#fa-icon("pen", solid: true, size: 0.95em) #h(0.2em) 回忆整理], color: amber)
    } else {
    badge([#fa-icon("language", solid: true, size: 0.95em) #h(0.2em) 中文回忆], color: crimson)
  }
}

// ---------------------------------------------------------------------------
// 表头单元格（深色底、白字、水平垂直居中）
// ---------------------------------------------------------------------------
#let th(body) = {
  set align(center + horizon)
  text(fill: white, weight: "bold", body)
}

// ---------------------------------------------------------------------------
// 来源（行内，置于标题行右侧）
// ---------------------------------------------------------------------------
#let source-inline(source) = text(size: 0.64em, fill: mute, {
  fa-icon("link", solid: true, size: 0.95em, fill: mute)
  h(0.25em)
  [来源：]
  source
})

// ---------------------------------------------------------------------------
// 题目框
// ---------------------------------------------------------------------------
#let prompt-box(body, accent: navy) = block(
  width: 100%,
  fill: wash,
  radius: 3pt,
  stroke: (left: 2.4pt + accent, rest: 0.5pt + rule),
  inset: (x: 10pt, y: 8pt),
  breakable: false,
  body,
)

// ---------------------------------------------------------------------------
// 参考范文框
// ---------------------------------------------------------------------------
#let sample(body, source: none, title: "练习") = block(
  width: 100%,
  fill: green.lighten(94%),
  radius: 3pt,
  stroke: (left: 2.4pt + green, rest: 0.5pt + rule),
  inset: (x: 10pt, y: 8pt),
  breakable: false,
  below: 1.35em,
  {
    grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      column-gutter: 10pt,
      text(size: 0.72em, weight: "bold", fill: green, {
        fa-icon("pen-to-square", solid: true, size: 0.95em)
        h(0.25em)
        title
      }),
      if source != none { source-inline(source) },
    )
    set text(font: handwriting-font, size: 0.84em, lang: "en")
    body
  },
)

// ---------------------------------------------------------------------------
// 题目头部
// ---------------------------------------------------------------------------
#let q-header(title: "", fidelity: "原文", icon: "envelope", icon-color: ink, source: none) = {
  line(length: 100%, stroke: 0.6pt + rule)
  v(0.3em)
  grid(
    columns: (1fr, auto),
    align: (left + horizon, right + horizon),
    column-gutter: 10pt,
    text(size: 0.95em, weight: "bold", fill: navy, {
      fa-icon(icon, solid: true, fill: icon-color, size: 0.95em)
      h(0.4em)
      title
      h(0.5em)
      fidelity-badge(fidelity)
    }),
    if source != none { source-inline(source) },
  )
  v(0.3em)
}

// ---------------------------------------------------------------------------
// 写作题（邮件与学术讨论统一）
// 讨论题的 prompt 用术语列表写出教授与同学发言：
//   / Professor: …
//   / Kelly: …
// ---------------------------------------------------------------------------

#let email-q(
  title: "",
  prompt: [],
  fidelity: "原文",
  source: none,
  icon: "envelope",
) = {
  block(breakable: false, width: 100%, below: 1.35em, {
    q-header(title: title, fidelity: fidelity, icon: icon, source: source)
    prompt-box(accent: if icon == "comments" { blue } else { navy }, {
      set text(font: en-font, size: 0.86em, lang: "en")
      prompt
    })
  })
}

#let disc-q(
  title: "",
  prompt: [],
  fidelity: "原文",
  source: none,
  icon: "comments",
) = {
  block(breakable: false, width: 100%, below: 1.35em, {
    q-header(title: title, fidelity: fidelity, icon: icon, source: source)
    prompt-box(accent: if icon == "comments" { blue } else { navy }, {
      set text(font: en-font, size: 0.86em, lang: "en")
      set terms(separator: [: ])
      prompt
    })
  })
}

// ---------------------------------------------------------------------------
// 章节导语
// ---------------------------------------------------------------------------
#let lead(body) = block(
  width: 100%,
  fill: wash-warm,
  radius: 3pt,
  stroke: (left: 2.4pt + amber, rest: 0.5pt + rule),
  inset: (x: 10pt, y: 8pt),
  breakable: false,
  sticky: true,
  grid(
    columns: (auto, 1fr),
    column-gutter: 8pt,
    align: (left + top, left + top),
    fa-icon("compass", solid: true, size: 1.05em),
    text(size: 0.84em, body),
  ),
)
