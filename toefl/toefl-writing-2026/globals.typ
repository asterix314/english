// ============================================================================
// globals.typ —— 全局配置与可复用组件
// 新托福写作（2026 新格式）培训讲义
// ============================================================================

#import "@preview/touying:0.6.1": *
#import themes.simple: *

// ---------------------------------------------------------------------------
// 1. 调色板
// ---------------------------------------------------------------------------
#let navy = rgb("#12305B")
#let blue = rgb("#2B6CB0")
#let teal = rgb("#0E8A7E")
#let amber = rgb("#B7791F")
#let crimson = rgb("#B83A32")
#let slate = rgb("#3F4B5B")

#let ink = rgb("#1B2330")
#let mute = rgb("#6A7686")
#let rule = rgb("#DCE3EC")
#let wash = rgb("#F4F7FB")
#let wash-warm = rgb("#FDF6E9")

// 章节配色
#let chapter-colors = (navy, blue, teal, amber, slate)

// ---------------------------------------------------------------------------
// 2. 字体
// ---------------------------------------------------------------------------
#let zh-font = ("Fira Sans", "Source Han Sans SC")
#let en-font = ("Georgia", "Source Han Serif SC")
#let mono-font = ("Fira Code", "DejaVu Sans Mono")

// ---------------------------------------------------------------------------
// 3. 章节状态（供页眉显示当前章节）
// ---------------------------------------------------------------------------
#let chapter-state = state("chapter", (num: "", name: "", color: navy))

#let set-chapter(num: "01", name: [], color: navy) = chapter-state.update((
  num: num,
  name: name,
  color: color,
))

// ---------------------------------------------------------------------------
// 4. 页眉 / 页脚
// ---------------------------------------------------------------------------
#let header-left(self) = context {
  let c = chapter-state.get()
  if c.num == "" {
    []
  } else {
    box(
      fill: c.color,
      radius: 2pt,
      inset: (x: 5pt, y: 2.5pt),
      text(size: 0.62em, weight: "bold", fill: white, c.num),
    )
    h(7pt)
    text(size: 0.66em, fill: mute, c.name)
  }
}

#let header-right(self) = text(size: 0.62em, fill: mute, [新托福写作 · 2026 新格式])

#let footer-left(self) = text(
  size: 0.6em,
  fill: mute,
  [Magoosh TOEFL 官方博客 + ETS《Updated TOEFL iBT Test Overview》],
)

// ---------------------------------------------------------------------------
// 5. 幻灯片标题样式（由 == 标题自动生成）
// ---------------------------------------------------------------------------
#let title-preamble = context {
  let c = chapter-state.get()
  block(below: 0.8em, width: 100%, {
    set text(size: 1.45em, weight: "bold", fill: ink)
    utils.display-current-heading(level: 2)
    v(0.4em)
    line(length: 2.6em, stroke: 2.4pt + c.color)
  })
}

// ---------------------------------------------------------------------------
// 6. 基础组件
// ---------------------------------------------------------------------------

/// 小标签
#let tag(body, color: navy) = box(
  fill: color.lighten(88%),
  stroke: 0.5pt + color.lighten(62%),
  radius: 3pt,
  inset: (x: 5pt, y: 2pt),
  text(size: 0.74em, weight: "bold", fill: color, body),
)

/// 左侧色条面板
#let panel(title: none, accent: navy, fill: white, body) = block(
  width: 100%,
  fill: fill,
  radius: 4pt,
  stroke: (left: 3.2pt + accent, rest: 0.5pt + rule),
  inset: (x: 12pt, y: 10pt),
  breakable: false,
  {
    if title != none {
      block(below: 4pt, text(size: 0.84em, weight: "bold", fill: accent, title))
    }
    v(4pt)
    body
  },
)

/// 无标题浅底面板
#let soft(body, fill: wash, accent: none) = block(
  width: 100%,
  fill: fill,
  radius: 4pt,
  stroke: 0.5pt + rule,
  inset: (x: 12pt, y: 10pt),
  breakable: false,
  body,
)

/// 关键数字
#let kpi(value, label, color: navy, note: none) = block(
  width: 100%,
  fill: color.lighten(93%),
  radius: 4pt,
  inset: (x: 10pt, y: 9pt),
  breakable: false,
  grid(
    rows: (auto, auto, auto),
    row-gutter: 6pt,
    align: center,
    text(size: 1.5em, weight: "bold", fill: color, value),
    text(size: 0.72em, fill: ink, label),
    if note != none { text(size: 0.6em, fill: mute, note) } else { [] },
  ),
)

/// 英文原文片段（衬线体，与中文正文区分）
#let en(body) = text(font: en-font, size: 0.95em, fill: ink, body)

/// 英文例句/样答框
#let sample(title: none, accent: navy, body) = block(
  width: 100%,
  fill: accent.lighten(95%),
  radius: 4pt,
  stroke: (left: 3.2pt + accent, rest: 0.5pt + rule),
  inset: (x: 12pt, y: 9pt),
  breakable: false,
  {
    if title != none {
      block(below: 1em, text(size: 0.76em, weight: "bold", fill: accent, title))
    }
    set text(font: en-font, size: 0.82em, fill: ink)
    body
  },
)

/// 对错对照行
#let right(body) = block(
  width: 100%,
  inset: (x: 8pt, y: 5pt),
  radius: 3pt,
  fill: teal.lighten(92%),
  text(size: 0.84em, fill: ink, [#sym.checkmark #h(4pt) #body]),
)

#let wrong(body) = block(
  width: 100%,
  inset: (x: 8pt, y: 5pt),
  radius: 3pt,
  fill: crimson.lighten(92%),
  text(size: 0.84em, fill: ink, [#sym.crossmark #h(4pt) #body]),
)

/// 编号步骤
#let steps(items, color: navy, gap: 5pt) = {
  for (i, it) in items.enumerate() {
    block(below: gap, width: 100%, {
      box(
        width: 1.35em,
        height: 1.35em,
        radius: 50%,
        fill: color,
        align(center + horizon, text(size: 0.7em, weight: "bold", fill: white, str(i + 1))),
      )
      h(7pt)
      text(size: 0.88em, it)
    })
  }
}

/// 要点列表（方块项目符号）
#let pts(items, color: navy, gap: 5pt, size: 0.9em) = {
  for it in items {
    block(below: gap, width: 100%, {
      box(width: 0.42em, height: 0.42em, radius: 1pt, fill: color, baseline: 0.1em)
      h(7pt)
      text(size: size, it)
    })
  }
}

/// 数据表：head 为表头单元格数组，rows 为行数组（每行是单元格数组）
#let dtable(cols, head, rows, accent: navy, size: 0.8em, align: left) = {
  set text(size: size)
  table(
    columns: cols,
    inset: (x: 8pt, y: 7pt),
    stroke: (x, y) => if y == 0 { none } else { 0.5pt + rule },
    fill: (x, y) => if y == 0 { accent } else if calc.odd(y) { wash } else { white },
    align: (x, y) => align + horizon,
    table.header(..head.map(c => text(weight: "bold", fill: white, c))),
    ..rows.flatten(),
  )
}

/// 来源脚注
#let src(body) = context {
  v(0.1em)
  text(size: 0.58em, fill: mute, [来源：#body])
}

/// 重点提示条
#let alert-bar(body, color: crimson) = block(
  width: 100%,
  fill: color.lighten(92%),
  radius: 4pt,
  stroke: (left: 3.2pt + color, rest: 0.5pt + color.lighten(60%)),
  inset: (x: 12pt, y: 9pt),
  breakable: false,
  text(size: 0.86em, fill: ink, body),
)

// ---------------------------------------------------------------------------
// 7. 特殊版式
// ---------------------------------------------------------------------------

/// 封面
#let cover-slide(title: [], subtitle: [], meta: [], kpis: (), note: none) = slide(
  config: utils.merge-dicts(
    config-page(header: none, footer: none, fill: navy),
    config-common(subslide-preamble: none),
  ),
  {
    set text(fill: white)
    block(below: 1.9em, text(size: 0.76em, fill: white.transparentize(40%), tracking: 0.16em)[TOEFL iBT® WRITING · 2026 新格式])
    block(below: 1.25em, text(size: 2.7em, weight: "bold", title))
    block(below: 2.2em, text(size: 1.08em, fill: white.transparentize(25%), subtitle))
    line(length: 4em, stroke: 3pt + amber.lighten(30%))
    v(2.0em)
    if kpis.len() > 0 {
      grid(
        columns: kpis.map(_ => 1fr),
        column-gutter: 12pt,
        ..kpis.map(k => block(
          fill: white.transparentize(90%),
          radius: 4pt,
          inset: (x: 11pt, y: 12pt),
          grid(
            rows: (auto, auto),
            row-gutter: 6pt,
            align: center,
            text(size: 1.45em, weight: "bold", fill: white, k.at(0)),
            text(size: 0.7em, fill: white.transparentize(35%), k.at(1)),
          ),
        )),
      )
    }
    v(2.2em)
    text(size: 0.72em, fill: white.transparentize(45%), meta)
    if note != none { speaker-note(note) }
  },
)

/// 章节页
#let chapter-slide(num: "01", name: [], en-name: "", points: (), color: navy, note: none) = {
  set-chapter(num: num, name: name, color: color)
  slide(
    config: utils.merge-dicts(
      config-page(header: none, footer: none, fill: color),
      config-common(subslide-preamble: none),
    ),
    {
      set text(fill: white)
      grid(
        columns: (auto, 1fr),
        column-gutter: 2.4em,
        align: (left + horizon, left + horizon),
        text(size: 5.4em, weight: "bold", fill: white.transparentize(80%), num),
        {
          if en-name != "" {
            block(below: 0.95em, text(size: 0.74em, fill: white.transparentize(45%), tracking: 0.12em, en-name))
          }
          block(below: 0.95em, text(size: 2.1em, weight: "bold", name))
          line(length: 3em, stroke: 2.4pt + white.transparentize(55%))
          if points.len() > 0 {
            v(1.2em)
            for p in points {
              block(below: 0.5em, text(size: 0.82em, fill: white.transparentize(22%), [— #p]))
            }
          }
        },
      )
      if note != none { speaker-note(note) }
    },
  )
}

/// 结尾页
#let closing-slide(title: [], items: (), sources: (), note: none, tail: none) = slide(
  config: utils.merge-dicts(
    config-page(header: none, footer: none, fill: navy),
    config-common(subslide-preamble: none),
    config-methods(alert: (self: none, body) => text(fill: white, weight: "bold", body)),
  ),
  {
    set text(fill: white)
    block(below: 1.1em, text(size: 1.9em, weight: "bold", title))
    line(length: 3em, stroke: 2.4pt + amber.lighten(30%))
    v(1.2em)
    grid(
      columns: (1.25fr, 1fr),
      column-gutter: 1.6em,
      align: (left + top, left + top),
      {
        for (i, it) in items.enumerate() {
          block(below: 0.75em, {
            box(
              width: 1.3em,
              height: 1.3em,
              radius: 50%,
              fill: white.transparentize(82%),
              align(center + horizon, text(size: 0.66em, weight: "bold", fill: white, str(i + 1))),
            )
            h(7pt)
            text(size: 0.84em, fill: white.transparentize(12%), it)
          })
        }
      },
      {
        block(
          fill: white.transparentize(92%),
          radius: 4pt,
          inset: (x: 10pt, y: 9pt),
          {
            block(below: 5pt, text(size: 0.76em, weight: "bold", fill: white, [资料来源]))
            for s in sources {
              block(below: 5pt, text(size: 0.62em, fill: white.transparentize(30%), s))
            }
          },
        )
      },
    )
    if tail != none {
      v(1.6em)
      line(length: 100%, stroke: 0.6pt + white.transparentize(70%))
      v(1.0em)
      text(size: 0.9em, fill: white.transparentize(15%), tail)
    }
    if note != none { speaker-note(note) }
  },
)
