#import "../globals.typ": *

// ============================================================================
// 00 —— 封面与路线图
// ============================================================================

#cover-slide(
  title: [新托福写作全解],
  subtitle: [三类任务 · 12 道题 · 23 分钟 · 1–6 分制],
  kpis: (
    ("10 + 1 + 1", [三类任务题量]),
    ("23 min", [写作部分时长]),
    ("0–5", [单题评分]),
    ("1–6", [写作 band]),
  ),
  meta: [培训讲义 · 内容依据 Magoosh TOEFL 官方博客（2026 新格式系列）与 ETS《Updated TOEFL iBT Test Overview》],
  note: [开场：2026 年 1 月 21 日起，托福写作彻底改版——两篇长作文消失了。今天用 20 多页把新写作的三类任务讲透。],
)

== 本讲路线图

#grid(
  columns: (1.55fr, 1fr),
  column-gutter: 1.4em,
  align: (left + top, left + top),
  {
    let chapters = (
      ("01", "全景：改革后的写作", "考试结构、任务清单、评分与分数换算", navy),
      ("02", "Build a Sentence", "10 道语法拼图：线索、模式、六步法", blue),
      ("03", "Write an Email", "7 分钟邮件：结构、语气、评分、句型菜单", teal),
      ("04", "Academic Discussion", "10 分钟回帖：选边、互动、评分、模板", amber),
      ("05", "通用能力与备考", "五条原则、语言基本功、练习闭环与红线", slate),
    )
    for c in chapters {
      block(below: 8pt, width: 100%, grid(
        columns: (auto, 1fr),
        column-gutter: 10pt,
        align: (left + horizon, left + horizon),
        box(
          width: 2.1em,
          height: 2.1em,
          radius: 4pt,
          fill: c.at(3),
          align(center + horizon, text(size: 0.9em, weight: "bold", fill: white, c.at(0))),
        ),
        grid(
          rows: (auto, auto),
          row-gutter: 5pt,
          text(size: 0.95em, weight: "bold", fill: ink, c.at(1)),
          text(size: 0.74em, fill: mute, c.at(2)),
        ),
      ))
    }
  },
  {
    panel(title: [本讲回答的四个问题], accent: navy)[
      #pts(
        (
          [写作到底考什么？三类任务各自的*时间、字数、评分*是什么？],
          [ETS 官方评分表里，5 分和 3 分差在哪一条？],
          [每类任务有哪些*可直接套用的句型*，边界在哪里？],
          [一个月内怎么练？考场上的*红线*是什么？],
        ),
        color: navy,
        gap: 4pt,
        size: 0.84em,
      )
    ]
    v(6pt)
    soft[
      #text(size: 0.78em, weight: "bold", fill: crimson)[一句话总纲]
      #v(3pt)
      #text(size: 0.82em)[三类任务考三种不同的能力：#tag[语法准确] #tag[语气与任务完成] #tag[组织与互动]。]
      #v(3pt)
      #en[“Build a Sentence is almost entirely about grammar accuracy. Write an Email emphasizes tone and instruction-following. Academic Discussion weighs organization and engagement with the conversation.”]
      #v(2pt)
      #text(size: 0.66em, fill: mute)[— 托福写作提分指南（2026）]
    ]
  },
)

#speaker-note[
  路线图：先讲全景，再按题型逐个拆，最后回到通用能力与备考节奏。每章都给出官方口径与实操建议。
]
