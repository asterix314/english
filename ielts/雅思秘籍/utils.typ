#import "@preview/bookly:5.2.0": *
#import "@preview/fontawesome:0.6.2": fa-icon
#import "@preview/primaviz:0.12.1": gauge-chart, minimal-theme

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

#let topic(body) = box(
  fill: gray.lighten(80%),
  stroke: 1pt + gray,
  radius: 3pt,
  inset: (x: 2pt),
  outset: (y: 2pt),
  text(size: 9pt, body),
)

#let source(body) = box(
  fill: yellow.lighten(80%),
  stroke: 1pt + yellow,
  radius: 3pt,
  inset: (x: 2pt),
  outset: (y: 2pt),
  text(size: 9pt, body),
)

#let category(body) = box(
  fill: blue.lighten(80%),
  stroke: 1pt + blue,
  radius: 3pt,
  inset: (x: 2pt),
  outset: (y: 2pt),
  text(size: 9pt, body),
)


// #let band(body) = box(
//   fill: lime.lighten(80%),
//   stroke: 1pt + lime,
//   radius: 3pt,
//   inset: (x: 2pt),
//   outset: (y: 2pt),
//   text(size: 9pt, body),
// ) 
#let band(label, grade) = box(
  baseline: 0.3cm,
  gauge-chart(
    grade,
    min-val: 5, 
    max-val: 9,
    label: label,
    theme: minimal-theme,
    size: 1cm,
  ))


// text(["],
//   size: 24pt, 
//   fill: gray, 
//   baseline: 8pt, 
//   weight: "black",
//   top-edge: "baseline")
#let prompt(body, src: none) = quote(
  text(body, font: ("STIX Two Text", "Noto Sans SC"), style: "italic"),
  block: true,
  quotes: true,
  attribution: if src != none {source(src)} else {none})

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

#let plan(body) = {
  set text(font:"Edu QLD Beginner")
  block(breakable: true)[
    #align(center, [#fa-icon("pen-to-square") PLAN])
    #body
    #v(1em)
  ]
}

#let resp(body, src: none, ord: none) = {
  grid(
    columns: (1fr, auto, 1fr),
    align: center + horizon,
    line(length: 100%, stroke: (thickness: 0.6pt, dash: "dotted")),
    [#h(1em) 参考范文#if ord != none {[（#ord）]} #h(1em)],
    line(length: 100%, stroke: (thickness: 0.6pt, dash: "dotted")),
  )
  eqcolumns(text(font: "Edu QLD Beginner", weight: "light", size: 10pt)[
    #body

    #h(1fr) #source(if src == none {"华华"} else {src}) #h(1em)
  ])
}

#let appraise(body, ta: 0, cc: 0, lr: 0, gra: 0) = [
  // let mean = (ta + cc + lr + gra) / 4
  // let overall = calc.trunc(mean)
  // let f = calc.fract(mean)
  // if f > 0.7 {overall += 1}
  // else if f > 0.3 {overall += 0.5}
    
  #box(baseline: -0.2cm,
    line(length: 50%, stroke: (thickness: 0.6pt, dash: "dotted")))
  #h(1fr) 点评： #band("TA", ta) #band("CC", cc) #band("LR", lr) #band("GRA", gra)

  #body
]