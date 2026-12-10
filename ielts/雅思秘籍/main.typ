#import "@preview/bookly:5.2.0": *
#import "utils.typ": *

#let config-colors = (
  primary: rgb("#1d90d0"),
  secondary: rgb("#dddddd").darken(15%)
)

#let version-usage = [
  #set text(size: 0.75em)
  最近更新：2026年12月9日
]

#show: bookly.with(
  title: "雅思学术写作秘籍（草稿）",
  author: "张晨晖",
  fonts: (
    size: 11pt,
    body: "Noto Serif SC",
    //  math: ("Fira Math", "LXGW WenKai"),
    raw: ("Fira Code", "LXGW WenKai Mono"),
  ),
  // theme: custom,
  // theme: classic,
  // theme: fancy,
  // theme: modern,
  // theme: obook,
  theme: orly,
  // theme: pretty,
  // tufte: true,
  lang: "zh",
  // colors: config-colors,
  title-page: book-title-page(
    series: none, //"华华雅思系列",
    institution: "华华留美",
    subtitle: "内功与招式",
    edition: none, // "2026年11月9日更新",
    logo: image("images/huahua.png"),
    // cover: image("images/book-cover.jpg", width: 45%),
    show-cover-author: false,
    version-usage: version-usage,
    copyright: "张晨晖" // "© 2024 Author Name. All rights reserved."
  ),
  config-options: (
    open-right: false,
    // par-indent: true,
    // show-cover-author: true,
    paper-size: "a4",
    // alt-margins: true,
    part-numbering: none
  )
)

#set page(background: rotate(-24deg,
  text(72pt, fill: color.red.lighten(80%))[
    *CONFIDENTIAL*
  ]
))

#set figure(placement: auto)
#show figure: set text(font: "Noto Sans SC", size: 10pt)
#show figure.where(kind: table): set block(breakable: true)
#show figure.where(kind: image): set figure(supplement: [图])
#show figure.where(kind: table): set figure(supplement: [表])

#show heading.where(level: 2): it => pagebreak(weak: true) + it

#set ref(supplement: auto)

// Noto Serif SC 的 U+2019 按全角设计（1em 宽，墨迹只占左侧一小条），
// 未转义的单引号被 Typst 智能引号转成 U+2019 后会撑出大空隙。
// 统一换回正常宽度的直撇号 U+0027。
#show "'": [\']

#set table(row-gutter: 0.3em, stroke: none, align: left + horizon)


// #show: front-matter

// #include "front_matter/front_main.typ"

#show: main-matter

#tableofcontents

#listoftables

#listoffigures

#part([内功篇])

todo

// #include "chapters/备考路线.typ"

// #include "chapters/词汇搭配.typ"

#part([招式篇])


// #include "chapters/游戏规则.typ"

#include "chapters/小作文.typ"

#include "chapters/大作文.typ"

#show: appendix

#include "appendix/精选词汇搭配.typ"

#include "appendix/雅思考试简介.typ"


// #bibliography("bibliography/sample.yml")
// #bibliography("bibliography/sample.bib")

// #let abstracts-fr-en = (
//   (
//     title: [#set text(lang: "fr"); Résumé :],
//     text: [#lorem(100)]
//   ),
//   (
//     title: [#set text(lang: "en", region: "gb"); Abstract:],
//     text: [#lorem(100)]
//   ),
// )

// #let logos = (
//   image("images/typst-logo.svg", width: 75%),
//   image("images/typst-logo.svg", width: 75%)
// )

// #back-cover(abstracts: abstracts-fr-en, logo: logos)










