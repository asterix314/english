#import "@preview/bookly:5.3.2": *
#import "utils.typ": *

// #text(font: "Fira Math")

#show: bookly.with(
  title: "雅思作文秘籍（草稿）",
  author: "张晨晖",
  lang: "zh",
  theme: orly, // classic, fancy, obook, orly, pretty
  fonts: (
    size: 10.5pt,
    body: ("Noto Serif", "Source Han Serif SC"),
    math: "Fira Math",
    raw: ("Fira Code", "LXGW WenKai Mono"),
  ),
  // tufte: true,
  // colors: config-colors,
  title-page: book-title-page(
    series: "IELTS Writing · 2026",
    institution: "华华留美",
    subtitle: "内功 · 招式 · 真题库",
    edition: datetime.today().display(),
    logo: image("images/huahua-logo.svg"),
    cover: image("images/book-cover.svg", width: 60%),
    show-cover-author: false,
    version-usage: "",
    copyright: "供自学使用 · 题目来自公开考情回忆",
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

#set page(foreground: rotate(-24deg,
  text(72pt, fill: color.fuchsia.transparentize(85%))[
    *CONFIDENTIAL*
  ]
))

#set figure(placement: auto)
#show figure: set text(font: ("Noto Sans", "Noto Sans SC"), size: 9.5pt, weight: "light")
#show figure.where(kind: table): set block(breakable: true)
#show figure.where(kind: image): set figure(supplement: [图])
#show figure.where(kind: table): set figure(supplement: [表])

#show heading.where(level: 2): it => pagebreak(weak: true) + it

#set ref(supplement: auto)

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

#include "appendix/雅思考试简介.typ"
#include "appendix/精选词汇搭配.typ"
#include "appendix/小作文真题库.typ"
#include "appendix/大作文真题库.typ"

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










