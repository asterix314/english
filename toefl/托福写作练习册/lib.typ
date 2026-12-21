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
    badge([#fa-icon("pen", solid: true, size: 0.95em) #h(0.2em) 据回忆整理], color: amber)
  } else if fidelity == "题库版" {
    badge([#fa-icon("database", solid: true, size: 0.95em) #h(0.2em) 题库版], color: blue)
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
// 来源行
// ---------------------------------------------------------------------------
#let source-line(source: none, url: none) = {
  if source != none {
    block(above: 0.35em, text(size: 0.64em, fill: mute, {
      fa-icon("link", solid: true, size: 0.95em, fill: mute)
      h(0.25em)
      [来源：]
      if url != none { link(url)[#source] } else { source }
    }))
  }
}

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
// 思路提示框
// ---------------------------------------------------------------------------
#let note-box(body) = block(
  width: 100%,
  fill: amber.lighten(93%),
  radius: 3pt,
  inset: (x: 9pt, y: 6pt),
  breakable: false,
  {
    fa-icon("lightbulb", solid: true, size: 0.95em)
    h(0.35em)
    text(size: 0.78em, fill: ink, body)
  },
)

// ---------------------------------------------------------------------------
// 参考范文框
// ---------------------------------------------------------------------------
#let sample-box(body, source: none, title: "参考范文（本书编写，非官方）") = block(
  width: 100%,
  fill: green.lighten(94%),
  radius: 3pt,
  stroke: (left: 2.4pt + green, rest: 0.5pt + rule),
  inset: (x: 10pt, y: 8pt),
  breakable: false,
  {
    block(below: 3pt, text(size: 0.72em, weight: "bold", fill: green, {
      fa-icon("pen-to-square", solid: true, size: 0.95em)
      h(0.25em)
      title
    }))
    set text(font: en-font, size: 0.84em, lang: "en")
    body
    if source != none {
      block(above: 4pt, text(size: 0.64em, fill: mute, source))
    }
  },
)

// ---------------------------------------------------------------------------
// 题目头部
// ---------------------------------------------------------------------------
#let q-header(id: "", date: "", title: "", fidelity: "原文", icon: "envelope", icon-color: ink) = {
  line(length: 100%, stroke: 0.6pt + rule)
  v(0.3em)
  grid(
    columns: (1fr, auto),
    align: (left + bottom, right + bottom),
    column-gutter: 10pt,
    text(size: 0.95em, weight: "bold", fill: navy, {
      fa-icon(icon, solid: true, fill: icon-color, size: 0.95em)
      h(0.4em)
      [#id #h(0.45em) #title]
    }),
    text(size: 0.66em, fill: mute, date),
  )
  v(0.3em)
  fidelity-badge(fidelity)
  v(0.25em)
}

// ---------------------------------------------------------------------------
// 邮件题
// ---------------------------------------------------------------------------
#let email-q(
  id: "",
  date: "",
  title: "",
  to: none,
  prompt: [],
  tasks: (),
  fidelity: "原文",
  source: none,
  url: none,
  note: none,
  sample: none,
  sample-source: none,
  sample-title: "参考范文（本书编写，非官方）",
  extra-sample: none,
  extra-sample-source: none,
  extra-sample-title: "参考范文（题库，非官方）",
) = {
  block(breakable: false, width: 100%, below: 1.35em, {
    q-header(id: id, date: date, title: title, fidelity: fidelity, icon: "envelope")
    prompt-box({
      if to != none {
        block(below: 3pt, text(size: 0.7em, fill: mute)[To: #to])
      }
      set text(font: en-font, size: 0.86em, lang: "en")
      prompt
      if tasks.len() > 0 {
        v(0.3em)
        for t in tasks {
          block(below: 1.5pt, text(size: 0.84em)[- #t])
        }
      }
    })
    if note != none {
      v(0.3em)
      note-box(note)
    }
    if sample != none {
      v(0.35em)
      sample-box(sample, source: sample-source, title: sample-title)
    }
    if extra-sample != none {
      v(0.35em)
      sample-box(extra-sample, source: extra-sample-source, title: extra-sample-title)
    }
    source-line(source: source, url: url)
  })
}

// ---------------------------------------------------------------------------
// 学术讨论题
// ---------------------------------------------------------------------------
#let disc-q(
  id: "",
  date: "",
  title: "",
  professor: (name: "", text: []),
  students: (),
  fidelity: "原文",
  source: none,
  url: none,
  note: none,
  sample: none,
  sample-source: none,
  sample-title: "参考范文（本书编写，非官方）",
  extra-sample: none,
  extra-sample-source: none,
  extra-sample-title: "参考范文（题库，非官方）",
) = {
  block(breakable: false, width: 100%, below: 1.35em, {
    q-header(id: id, date: date, title: title, fidelity: fidelity, icon: "comments")
    prompt-box(accent: blue, {
      set text(font: en-font, size: 0.86em, lang: "en")
      block(below: 5pt, {
        text(weight: "bold", size: 0.84em, professor.name)
        v(0.18em)
        professor.text
      })
      for s in students {
        block(below: 4pt, {
          text(weight: "bold", size: 0.84em, s.name)
          v(0.15em)
          s.text
        })
      }
    })
    if note != none {
      v(0.3em)
      note-box(note)
    }
    if sample != none {
      v(0.35em)
      sample-box(sample, source: sample-source, title: sample-title)
    }
    if extra-sample != none {
      v(0.35em)
      sample-box(extra-sample, source: extra-sample-source, title: extra-sample-title)
    }
    source-line(source: source, url: url)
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
