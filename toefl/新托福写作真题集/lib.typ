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
#let handwriting-font = ("Edu QLD Beginner", "LXGW WenKai")

// #text(font: "Edu QLD Beginner")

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
  } else if fidelity == "官方" {
    badge([#fa-icon("landmark", solid: true, size: 0.95em) #h(0.2em) 官方样题], color: navy)
  } else if fidelity == "模拟" {
    badge([#fa-icon("book", solid: true, size: 0.95em) #h(0.2em) 模拟题], color: blue)
  }
}

// ---------------------------------------------------------------------------
// 
// ---------------------------------------------------------------------------
#let th(..headers) = {
  table.header(..headers.pos().map(h => align(center, strong(h))))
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
#let sample(body, source: none, title: "习作") = block(
  width: 100%,
  // fill: green.lighten(94%),
  // radius: 3pt,
  stroke: (y: 0.5pt + rule),
  inset: (x: 10pt, y: 8pt),
  // breakable: false,
  below: 1.35em,
  {
    grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      column-gutter: 10pt,
      text(weight: "bold", fill: green, {
        fa-icon("pen-to-square", solid: true, size: 0.95em)
        h(0.25em)
        title
      }),
      if source != none { source-inline(source) },
    )
    set text(font: handwriting-font, lang: "en")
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
// 造句题（Build a Sentence）
//   title: 上一位说话人的句子（题干语境）
//   pattern: 待补回应句，用下划线表示空格、保留预填词
//   bank: 词块列表（可含干扰词块）
// ---------------------------------------------------------------------------
#let bs-blank() = box(width: 1.9em, stroke: (bottom: 0.5pt + ink), baseline: 0.1em)
#let bs-q(
  title: "",
  pattern: [],
  bank: (),
  fidelity: "模拟",
  source: none,
) = {
  block(breakable: false, width: 100%, below: 0.15em, {
    q-header(title: title, fidelity: fidelity, icon: "puzzle-piece", icon-color: ink, source: source)
    prompt-box(accent: teal, {
      set text(font: en-font, size: 0.86em, lang: "en")
      text(fill: mute, size: 0.82em)[回应：]
      h(0.3em)
      pattern
      v(0.35em)
      text(font: zh-font, size: 0.78em, fill: mute, lang: "zh")[词块：]
      h(0.3em)
      bank.join(" / ")
    })
  })
}

#let bs-answer(answer: "", cn: "", note: "") = block(
  width: 100%,
  stroke: (y: 0.5pt + rule),
  inset: (x: 10pt, y: 8pt),
  breakable: false,
  below: 1.15em,
  {
    text(weight: "bold", fill: green, size: 0.9em, {
      fa-icon("pen-to-square", solid: true, size: 0.95em)
      h(0.25em)
      [参考答案]
    })
    v(0.25em)
    set text(font: en-font, size: 0.86em, lang: "en")
    answer
    if cn != "" {
      v(0.2em)
      text(font: zh-font, size: 0.78em, fill: mute, lang: "zh", cn)
    }
    if note != "" {
      v(0.2em)
      text(font: zh-font, size: 0.78em, fill: slate, lang: "zh", [*要点：*] + note)
    }
  },
)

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
