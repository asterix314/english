#import "../globals.typ": *

// ============================================================================
// 01 —— 全景：改革后的写作
// ============================================================================

#chapter-slide(
  num: "01",
  name: [全景：改革后的写作],
  en-name: "THE NEW TOEFL WRITING SECTION",
  points: (
    [旧托福的两篇长作文已经不存在],
    [写作 = 3 类任务 / 12 题 / 23 分钟],
    [单题 0–5 分，写作 band 1–6 分],
  ),
  color: navy,
  note: [第一章先建立整体认知：考什么、考多久、怎么算分。],
)

== 2026 改革：写作变成了什么样

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.2em,
  align: (left + top, left + top),
  [
    #panel(title: [旧制（2026 年 1 月 21 日之前）], accent: mute, fill: wash)[
      #pts(
        (
          [两篇长作文：*Integrated Writing* + *Independent Essay*],
          [50 分钟以上，学术议论文写法],
          [单科 0–30，总分 0–120],
          [网上还在讲 “integrated writing / independent essay” 的资料，*描述的是旧考试*],
        ),
        color: mute,
        gap: 4pt,
        size: 0.84em,
      )
      #v(4pt)
      #en[“This is a major change from the old TOEFL, which had two long essays over 50 minutes.”]
    ]
  ],
  [
    #panel(title: [新制（2026 年 1 月 21 日起）], accent: navy)[
      #pts(
        (
          [*10 道 Build a Sentence* + *1 封邮件* + *1 条讨论回帖*],
          [写作 23 分钟（ETS 官方）；全考试约 1.5 小时],
          [单题 0–5 分；写作 band 1–6（0.5 递增），总分 = 四科平均],
          [成绩单同时给出 CEFR 等级与旧制对照分（过渡期两年）],
        ),
        color: navy,
        gap: 4pt,
        size: 0.84em,
      )
      #v(4pt)
      #en[“Instead of two long essays, you'll write two short responses … along with 10 Build a Sentence questions.”]
    ]
  ],
)

#v(7pt)
#grid(
  columns: (1.3fr, 1fr),
  column-gutter: 1.2em,
  align: (left + top, left + top),
  [
    #soft[
      #text(size: 0.8em, weight: "bold", fill: navy)[考试顺序（ETS 官方）]
      #v(3pt)
      #text(size: 0.86em)[阅读 → 听力 → *写作* → 口语；阅读与听力为多阶段自适应，写作、口语为固定题量。]
      #v(2pt)
      #text(size: 0.7em, fill: mute)[ETS：Reading 50 题 / 30 分钟 · Listening 47 题 / 29 分钟 · Writing 12 题 / 23 分钟 · Speaking 11 题 / 8 分钟]
    ]
  ],
  [
    #alert-bar(color: amber)[
      *写作不再是“写议论文”*：考的是真实场景下的清晰沟通——邮件、课堂论坛回帖、句子结构。
    ]
  ],
)

#src[Magoosh《How to Improve Your TOEFL Writing Score (2026 Format)》；ETS《Updated TOEFL iBT Test Overview》p.3–4]

#speaker-note[
  先把旧资料清掉：凡是说 integrated writing / independent essay 的都是旧托福。新写作只有三类任务。
]

== 写作部分结构：三类任务一张表

#dtable(
  (1.35fr, 0.6fr, 0.95fr, 0.95fr, 1.6fr),
  ([任务], [题量], [时间], [目标字数], [考什么 / 怎么算分]),
  (
    ([*Build a Sentence*], [10], [约 6 分 50 秒\ （≈41 秒/题）], [—], [语序与语法；客观题，全对 1 分、错一词 0 分]),
    ([*Write an Email*], [1], [7 分钟], [100–120 词], [任务完成度 + 语气；评分 0–5]),
    ([*Write for an\ Academic Discussion*], [1], [10 分钟], [≥100 词\ 目标 120–130], [观点 + 与同学互动；评分 0–5]),
    ([*合计*], [*12*], [*23 分钟*], [—], [写作原始分 0–20 → band 1–6]),
  ),
  accent: navy,
  size: 0.8em,
)

#v(6pt)
#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 10pt,
  [
    #soft[
      #text(size: 0.78em, weight: "bold", fill: navy)[每个任务独立计时]
      #v(2pt)
      #text(size: 0.76em)[“Each task has its own timer, so you won't carry time between tasks.” 上一题省下的时间带不走。]
    ]
  ],
  [
    #soft[
      #text(size: 0.78em, weight: "bold", fill: navy)[字数有官方下限吗？]
      #v(2pt)
      #text(size: 0.76em)[邮件题只写 “Write as much as you can and in complete sentences.”；讨论题官方写 “at least 100 words”。100–120 / 120–130 是常见目标区间。]
    ]
  ],
  [
    #soft[
      #text(size: 0.78em, weight: "bold", fill: navy)[时长口径提醒]
      #v(2pt)
      #text(size: 0.76em)[ETS 官方写 23 分钟；另有资料按 7+7+10 写 “about 24 minutes”。本讲以 ETS 的 23 分钟为准。]
    ]
  ],
)

#src[ETS《Updated TOEFL iBT Test Overview》p.4、p.13–16；Magoosh《Free TOEFL Writing Practice》《TOEFL Build a Sentence: A Complete Guide》]

#speaker-note[
  这张表是全讲的骨架：题量、时间、字数、分制。强调三点：独立计时、字数目标的来源、23 与 24 分钟的口径差。
]

== 评分逻辑：两层分数，四条维度

#grid(
  columns: (1.15fr, 1fr),
  column-gutter: 1.2em,
  align: (left + top, left + top),
  [
    #panel(title: [两层分数], accent: navy)[
      #pts(
        (
          [*单题 0–5*：邮件与讨论各有一份 ETS 评分表；Build a Sentence 为客观题],
          [*写作 band 1–6*：0.5 递增；原始分满分 *0–20*（不是 30）],
          [总分 = 四科 band 的平均，四舍五入到 0.5],
          [评分方式：AI 评分 + 人工复核],
        ),
        color: navy,
        gap: 4pt,
        size: 0.82em,
      )
    ]
    #v(6pt)
    #panel(title: [ETS 官方测量目标（邮件与讨论各四条）], accent: teal)[
      #pts(
        (
          [achieves the designated communicative goal, following basic social conventions],
          [is adequately elaborated, clear, and cohesive],
          [accurate and appropriate use of a range of grammatical structures and vocabulary],
          [follows the mechanical conventions of English (spelling, punctuation, capitalization)],
        ),
        color: teal,
        gap: 4pt,
        size: 0.74em,
      )
    ]
    #v(6pt)
    #alert-bar(color: navy)[
      *核心哲学*：#en[“clarity beats complexity. A short, correct, well-organized response scores better than a long one full of impressive vocabulary and grammar mistakes.”]
    ]
  ],
  [
    #text(size: 0.8em, weight: "bold", fill: navy)[新旧分数对照（ETS Table 3 · 写作单科）]
    #v(4pt)
    #dtable(
      (0.7fr, 1fr, 1fr, 0.8fr),
      ([Band], [旧制写作], [旧制总分], [CEFR]),
      (
        ([6], [29–30], [114], [C2]),
        ([5.5], [27–28], [107+], [C1]),
        ([*5*], [*24–26*], [*95+*], [C1]),
        ([4.5], [21–23], [86+], [B2]),
        ([4], [17–20], [72+], [B2]),
        ([3.5], [15–16], [58+], [B1]),
        ([3], [13–14], [44+], [B1]),
      ),
      accent: navy,
      size: 0.78em,
      align: center,
    )
    #v(5pt)
    #soft[
      #text(size: 0.76em)[目标参考：多数研究生项目要求总分 4.5–5.0，且*单项不低于 4.0*——#en[“A program might require an overall 5.0 with no section below 4.0.”]]
      #v(2pt)
      #text(size: 0.68em, fill: mute)[注：市面常见换算表与 ETS Table 3 在单科区间上略有出入（如 band 5 写作 23–26 vs 24–26），以 ETS 为准。]
    ]
  ],
)

#src[ETS《Updated TOEFL iBT Test Overview》p.20–22（Table 1–3）；Magoosh《Good TOEFL Score: 2026 Guide to New & Old Scales》《How to Improve Your TOEFL Writing Score》]

#speaker-note[
  讲清两点：单题 0–5 与 band 1–6 不是一回事；写作原始分满分是 20。目标分用 ETS Table 3。
]
