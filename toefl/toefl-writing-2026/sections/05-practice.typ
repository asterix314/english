#import "../globals.typ": *

// ============================================================================
// 05 —— 通用能力与备考
// ============================================================================

#chapter-slide(
  num: "05",
  name: [通用能力与备考],
  en-name: "PRINCIPLES · LANGUAGE · PRACTICE LOOP",
  points: (
    [五条原则适用于全部三类任务],
    [过渡词与句型多样性是长期基本功],
    [读—写—改的闭环，比背模板有用],
  ),
  color: slate,
  note: [最后一章：把三类任务背后的共同能力讲完，并给出练习节奏。],
)

== 五条通用原则 + 语言基本功

#grid(
  columns: (1.05fr, 1fr),
  column-gutter: 1.2em,
  align: (left + top, left + top),
  [
    #panel(title: [五条通用原则], accent: slate)[
      #steps(
        (
          [*清晰 > 复杂*：简单清楚，胜过错误百出的复杂句],
          [*结构先于意义*：先看句子结构、语序与组织，再想内容（对 Build a Sentence 尤其关键）],
          [*具体细节更有力*：可以而且应该编造细节——只要合理],
          [*组织是最容易练的技能*：通用 → 具体 → 再回到通用],
          [*写是过程，不是捷径*：读 → 写 → 改 → 回看，不靠背模板],
        ),
        color: slate,
      )
    ]

    #alert-bar(color: slate)[
      评分看的是：*clear · organized · appropriate for the situation · easy to understand*。不需要完美语法，也不需要高级词汇。
    ]
  ],
  [
    #text(size: 0.8em, weight: "bold", fill: slate)[过渡词五类（原文）]
    #dtable(
      (auto, 1fr),
      ([功能], [常用词]),
      (
        ([相似], [similarly, like, likewise, in addition, plus]),
        ([转折], [nevertheless, yet, still, on the other hand, despite, although]),
        ([时间/列举], [first, second, next, then, at first, after that]),
        ([强调], [actually, even, indeed, especially, in fact]),
        ([结论], [in conclusion, finally, therefore, thus]),
      ),
      accent: slate,
      size: 0.74em,
    )
    #text(size: 0.7em, fill: mute)[同一类里的词*语法并不相同*（although 与 despite），要看例句确认用法。]

    #panel(title: [四种句型：评分的“多样性”来自这里], accent: slate)[
      #pts(
        (
          [*Simple*：一个独立从句],
          [*Compound*：两个独立从句 + 逗号 + FANBOYS（and / but / or / nor / so）],
          [*Complex*：独立从句 + 从属从句（because, although, when, if…）],
          [*Compound-complex*：两个独立从句 + 至少一个从属从句],
        ),
        color: slate,
        size: 0.76em,
      )
    ]
  ],
)

#src[Magoosh《TOEFL Writing Tips eBook》(2026)、《How to Improve Your TOEFL Writing Score》]

#speaker-note[
  五条原则里第 3 条最被低估：细节可以编。第 5 条决定备考方式：读—写—改的闭环，而不是背模板。
]

== 练习闭环、一个月节奏与考场红线

#grid(
  columns: (1.1fr, 1fr),
  column-gutter: 1.2em,
  align: (left + top, left + top),
  [
    #panel(title: [练习闭环], accent: slate)[
      #grid(
        columns: (auto, 1fr),
        column-gutter: 8pt,
        row-gutter: 6pt,
        align: (left + horizon, left + horizon),
        tag[每天], text(size: 0.76em)[*读* 15–20 分钟；*写* 15–20 分钟：5 分钟句子题，邮件/讨论*隔天交替*],
        tag[每周], text(size: 0.76em)[*改* 30 分钟：回改上周作文，先自己改（冠词、主谓一致、表达不清），再看 AI 反馈],
        tag[每两周], text(size: 0.76em)[整套写作限时模考（三种题型，约 24 分钟）],
      )
      #text(size: 0.7em, fill: mute)[记 error log：不仅记错在哪，更记*为什么错*。]
    ]

    #panel(title: [一个月计划里的写作节点], accent: slate)[
      #dtable(
        (auto, 1fr),
        ([时间], [任务]),
        (
          ([W1 · D6], [邮件专项：结构、语气、编细节]),
          ([W2 · D4], [讨论 1：结构、模板、选边]),
          ([W3 · D3], [讨论 2：参与讨论、支撑观点]),
          ([W4 · D2], [句子专项：10 道 Build a Sentence]),
        ),
        accent: slate,
        size: 0.74em,
      )
    ]
  ],
  [
    #panel(title: [自我评分四步], accent: slate)[
      #steps(
        (
          [限时写完，中途不看样例],
          [对照 rubric 四维重读：elaboration / syntax / conventions / accuracy],
          [每维度估 3、4 或 5；对比*同档*与*高一档*样例],
          [定 1–2 个下次要改的点],
        ),
        color: slate,
      )
    ]

    #panel(title: [考场时间表与红线], accent: crimson)[
      #dtable(
        (1fr, auto, 1.2fr),
        ([任务], [时间], [交卷前只查一件事]),
        (
          ([Build a Sentence ×10], [6′50″], [整句通读一遍]),
          ([Write an Email], [7′], [三条 bullet 都答了吗]),
          ([Academic Discussion], [10′], [两位同学都点名了吗]),
        ),
        accent: crimson,
        size: 0.74em,
      )
      #text(size: 0.72em)[*红线*：空白 / 无意义 → 写作部分不计分；照抄原话 → 0 分；漏答 bullet → 邮件最大失分点。]
    ]
  ],
)

#src[Magoosh《One-Month TOEFL Study Schedule (2026)》《How to Improve Your TOEFL Writing Score》《TOEFL Sample Responses and How to Grade Yourself》]

#speaker-note[
  练习节奏：每天读+写、每周回改、每两周整套模考。自我评分的价值在于校准——多数学生一开始自评偏高或偏低。
]
