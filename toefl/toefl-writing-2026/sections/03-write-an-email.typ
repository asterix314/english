#import "../globals.typ": *

// ============================================================================
// 03 —— Write an Email
// ============================================================================

#chapter-slide(
  num: "03",
  name: [Write an Email],
  en-name: "1 TASK · 7 MINUTES · 100–120 WORDS",
  points: (
    [三条 bullet 就是你的大纲：三段话，顺序作答],
    [分数是在正文三段里挣出来的],
    [内容与语气 > 语法 > 拼写],
  ),
  color: teal,
  note: [第三章：邮件题。核心是任务完成度与语气，不是学术写作。],
)

== 任务机制：7 分钟，3 条 bullet

#grid(
  columns: (1.1fr, 1fr),
  column-gutter: 1.2em,
  align: (left + top, left + top),
  [
    #panel(title: [屏幕上的题目长什么样], accent: teal)[
      #pts(
        (
          [一段约 *90 词*的真实场景（学校、工作、日常）],
          [*三条 bullet*，明确告诉你邮件要覆盖什么],
          [在文本框里作答，*屏幕上有字数统计*],
          [目的举例：提建议、发出邀请、提出解决方案],
        ),
        color: teal,
        gap: 4pt,
        size: 0.8em,
      )
      #v(4pt)
      #text(size: 0.78em, fill: mute)[动笔前先问两件事：#text(weight: "bold", fill: ink)[写给谁？]（决定正式程度）#text(weight: "bold", fill: ink)[目的是什么？]（决定语气）]
    ]
    #v(6pt)
    #sample(title: [官方样题（ETS Test Overview）], accent: teal)[
      A new poetry magazine has asked its readers for submissions … you had a problem using the online submission form.
      #v(3pt)
      Write an email to the editor. In your email, do the following:
      #v(2pt)
      • Tell the editor what you like about the new magazine.
      #v(1pt)
      • Describe the problem you experienced.
      #v(1pt)
      • Ask about the status of your submissions.
    ]
  ],
  [
    #panel(title: [时间怎么分（7 分钟）], accent: teal)[
      #grid(
        columns: (auto, 1fr),
        column-gutter: 8pt,
        row-gutter: 5pt,
        align: (left + horizon, left + horizon),
        tag[1 分钟], text(size: 0.8em)[读题：确认三条 bullet、收件人、目的],
        tag[4–5 分钟], text(size: 0.8em)[写作：*每个正文段约 90 秒*],
        tag[1–2 分钟], text(size: 0.8em)[校对：内容 → 语气 → 衔接 → 机械错误],
      )
      #v(4pt)
      #text(size: 0.74em, fill: mute)[称呼与落款合计*不超过 30 秒*——#en[“That is where your score is made.”]]
    ]
    #v(6pt)
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 8pt,
      kpi("100–120", [目标字数（词）], color: teal, note: [官方无上限要求；\<80 词几乎必然太薄]),
      kpi("3 段", [每条 bullet 一段], color: teal, note: [每段至少两个完整句子]),
    )
    #v(6pt)
    #alert-bar(color: amber)[
      #en[“The bullet points are your built-in outline. Each one becomes a body paragraph.”] 不需要自己设计结构，按顺序答完即可。
    ]
  ],
)

#src[ETS《Updated TOEFL iBT Test Overview》p.13–14；Magoosh《TOEFL Write an Email: A Complete Guide (2026)》]

#speaker-note[
  邮件题最容易被低估：7 分钟写 100–120 词，时间其实很紧。强调三段各 90 秒，称呼落款别磨蹭。
]

== 结构骨架与语气：让它读起来像一封邮件

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.2em,
  align: (left + top, left + top),
  [
    #panel(title: [七步骨架（每封邮件通用）], accent: teal)[
      #steps(
        (
          [*Greeting* 称呼：按收件人的正式程度选],
          [*Opening* 一句话交代背景（可选但推荐）],
          [*Body ×3*：一条 bullet 一段，每段约两句],
          [*Closing* 一句话收束],
          [*Sign-off + 名字*：与称呼的 register 匹配],
        ),
        color: teal,
        gap: 4pt,
      )
      #text(size: 0.7em, fill: mute)[正文段才是得分点。]
    ]

    #panel(title: [称呼 / 落款怎么选], accent: teal)[
      #dtable(
        (1.1fr, 1.5fr),
        ([收件人], [称呼]),
        (
          ([朋友、同伴], [Hi Alex, / Hello Alex,]),
          ([半正式：同事、邻居], [Hi Alex, / Dear Alex,]),
          ([权威：教授、主管], [Dear Dr. Schulz, / Hello Dr. Schulz,]),
          ([按角色：编辑、协调员], [Dear Editor, / Hello,]),
        ),
        accent: teal,
        size: 0.7em,
      )
      #text(size: 0.7em, fill: mute)[落款：Best / Best regards / Sincerely]
    ]
  ],
  [
    #grid(
      columns: (1fr, 1fr, 1fr),
      column-gutter: 8pt,
      [
        #panel(title: [太随意 ✗], accent: crimson, fill: crimson.lighten(95%))[
          #text(size: 0.72em)[gonna / tbh / lol；#en[“OMG!!!”]]
        ]
      ],
      [
        #panel(title: [刚好 ✓], accent: teal, fill: teal.lighten(95%))[
          #text(size: 0.72em)[#en[I wanted to let you know…] / #en[Would it be possible to…]；*可用缩写*（I'm / can't）]
        ]
      ],
      [
        #panel(title: [太正式 ✗], accent: crimson, fill: crimson.lighten(95%))[
          #text(size: 0.72em)[#en[I am writing to hereby inform you…]；#en[To Whom It May Concern]]
        ]
      ],
    )

    #panel(title: [两条最实用的语气技巧], accent: teal)[
      #pts(
        (
          [*反馈要软化*：#en[The sound quality was terrible] → #en[I did notice that the sound quality could have been better.] 描述问题，而不是评判。],
          [*请求用疑问/条件式*：#en[Would you…?] / #en[Could we…?] / #en[I was wondering if…] 直接命令在英语邮件里显得强硬，而 rubric 明确给礼貌打分。],
          [*拒绝先说事实*：#en[Unfortunately, the schedule has already been set] 比长篇道歉更干净。],
        ),
        color: teal,
        gap: 1em,
        size: 0.8em,
      )
    ]
  ],
)

#src[Magoosh《TOEFL Write an Email: A Complete Guide (2026)》《TOEFL Writing Templates: Write an Email Task》]

#speaker-note[
  骨架固定、语气三分区。提醒学生：ETS 评分表里 social conventions 是邮件独有的维度，礼貌与 register 是硬指标。
]

== 官方评分表：5 分和 3 分差在哪

#dtable(
  (0.55fr, 1.6fr, 1.6fr),
  ([分数], [ETS 官方描述（Write an Email）], [关键差异]),
  (
    ([*5*], [A fully successful response：*elaboration that effectively supports the communicative purpose*；*effective syntactic variety and precise, idiomatic word choice*；*consistent use of appropriate social conventions*；几乎无错误],
      [三条 bullet 都有细节支撑；句式多样、用词地道；语气得体]),
    ([*4*], [A generally successful response：*adequate elaboration*；syntactic variety and appropriate word choice；*mostly appropriate social conventions*；few errors],
      [该答的都答了，但展开偏薄；语气大体得体；错误少]),
    ([*3*], [A partially successful response：elaboration *partially* supports the purpose；*moderate range* of syntax and vocabulary；*some noticeable errors*（含 social conventions）],
      [要点只做了表面回应；词汇句式有限；语气跑偏]),
    ([*1*], [An unsuccessful response：very little elaboration；telegraphic language；*minimal original language; any coherent language is mostly borrowed from the stimulus*],
      [几乎没有展开；电报式短语；大量照抄题干]),
  ),
  accent: teal,
  size: 0.72em,
)

#v(6pt)
#grid(
  columns: (1fr, 1fr, 1.2fr),
  column-gutter: 10pt,
  [
    #soft[
      #text(size: 0.78em, weight: "bold", fill: teal)[权重排序]
      #v(2pt)
      #text(size: 0.76em)[内容与语气 > 语法 > 拼写。#en[“You do not need perfect grammar to score well.”]]
    ]
  ],
  [
    #soft[
      #text(size: 0.78em, weight: "bold", fill: teal)[5 分也会带错]
      #v(2pt)
      #text(size: 0.74em)[5 分样例约 115 词，含两个拼写错；rubric 容许 #en[“common typos”]。]
    ]
  ],
  [
    #alert-bar(color: crimson)[
      *两条红线*：漏答一条 bullet 是最大失分点；空白或无意义作答，ETS 可能把*整个写作部分*判为不可评分。
    ]
  ],
)

#src[ETS《Writing Scoring Guide: Write an Email》；Magoosh《TOEFL Write an Email Sample Responses》]

#speaker-note[
  让学生记住 5 分的四条：展开支撑、句式与用词、社交语域、几乎无错。3 分的典型问题是“答了但没展开 + 语气跑偏”。
]

== 句型菜单、编造细节与 5 分样答

#grid(
  columns: (1.25fr, 1fr),
  column-gutter: 1.2em,
  align: (left + top, left + top),
  [
    #dtable(
      (0.95fr, 1.7fr),
      ([任务类型（5 类）], [代表句型（原文）]),
      (
        ([① 请求帮助或行动], [#en[Would you be available to [action]?] / #en[I was wondering if you could…]]),
        ([② 反馈与建议], [#en[However, I did notice that…] / #en[One idea that might help is…]]),
        ([③ 提供建议或视角], [#en[In my opinion, [option] would be a good choice because…] / #en[Another thing you might want to consider is…]]),
        ([④ 招募、邀请或推荐], [#en[The reason I thought of you is that…] / #en[Would you be interested in joining us?]]),
        ([⑤ 分歧或受限], [#en[Unfortunately, [reason] makes it difficult to…] / #en[What I can do instead is…]]),
      ),
      accent: teal,
      size: 0.74em,
    )
    #text(size: 0.72em, fill: mute)[过渡：#en[With that in mind,] / #en[That said,]；每个功能挑 2–3 个顺手的即可。]
    #v(5pt)
    #sample(title: [5 分样答节选（全篇约 115 词）], accent: teal)[
      … the Northeast Regional Debate Tournament, held on April 12th in Boston. …
      #v(2pt)
      We estimate the total costs will be approximately \$2,400: \$800 for van rental and gas, \$1,200 for two hotel rooms, and \$400 for registration and meals.
    ]
  ],
  [
    #panel(title: [细节可以编，而且应该编], accent: teal)[
      #text(size: 0.72em, fill: mute)[同一条 bullet（社区花园：你想种什么）]
      #v(2pt)
      #wrong[#en[I would like to grow some vegetables. I think it would be fun and I could learn a lot.]]
      #v(2pt)
      #right[#en[I would love to grow tomatoes and peppers, since those are what my family cooks with most. I also tried growing herbs on my windowsill last summer…]]
      #v(2pt)
      #text(size: 0.7em)[#en[“They don't need to be true — they need to be realistic.”]]
    ]
    #v(5pt)
    #panel(title: [模板是脚手架，不是脚本], accent: teal)[
      #pts(
        (
          [模板给你*语言*，不给你*内容*：5 分要的是 #en[“relevant and well-elaborated explanations”] 和 #en[“precise, idiomatic word choice”]。],
          [练习三稿法：看着菜单写 → 换一套句型重写 → 合上资料独立写；5 个题目 × 3 稿 = 15 篇。],
        ),
        color: teal,
        gap: 1em,
        size: 0.76em,
      )
    ]
  ],
)

#src[Magoosh《TOEFL Writing Templates: Write an Email Task》《TOEFL Write an Email Sample Responses》]

#speaker-note[
  五类任务对应五套句型，但结构不变。样答的三个细节：具体日期地点、分项报价、明确截止日期——这就是 5 分与 4 分的差距。
]
