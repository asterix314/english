#import "../globals.typ": *

// ============================================================================
// 04 —— Write for an Academic Discussion
// ============================================================================

#chapter-slide(
  num: "04",
  name: [Academic Discussion],
  en-name: "1 TASK · 10 MINUTES · 120–130 WORDS",
  points: (
    [把它当成一则课堂论坛回帖，而不是一篇作文],
    [选边、点名两位同学、每个论断都跟一个 why],
    [忽略同学发帖是最致命的失分点],
  ),
  color: amber,
  note: [第四章：讨论回帖。这是多数学生最容易丢分的一题。],
)

== 任务机制：教授提问 + 两位同学 + 你的 10 分钟

#grid(
  columns: (1.1fr, 1fr),
  column-gutter: 1.2em,
  align: (left + top, left + top),
  [
    #panel(title: [屏幕上的结构（每次固定）], accent: amber)[
      #pts(
        (
          [*教授发帖*：约 70–75 词，抛出两方对立的观点问题],
          [*两位同学各发一帖*：各约 50 词，立场相反],
          [*你在文本框里写自己的回帖*，屏幕有字数统计],
          [指令每次都一样，可快速跳过：#en[Express and support your opinion. Make a contribution to the discussion in your own words.]],
          [官方字数要求：#en[“An effective response will contain at least 100 words.”] 实用目标 120–130 词],
        ),
        color: amber,
        size: 0.8em,
      )
    ]
    #v(6pt)
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 8pt,
      kpi("10 分钟", [题目一出现就开始计时], color: amber, note: [读题、构思、写作、校对全在这 10 分钟里]),
      kpi("120–130", [目标字数（词）], color: amber, note: [超过 130 没必要，还会挤占校对时间]),
    )
  ],
  [
    #panel(title: [和邮件题的三点不同], accent: amber)[
      #pts(
        (
          [*没有称呼、没有落款*，也不必操心 register——结构纯功能化],
          [语域是 *informal-academic*：既不是正式论文，也不是短信],
          [必须*回应讨论*：要点名同学、转述其观点，再给出自己的立场],
        ),
        color: amber,
        gap: 4pt,
        size: 0.8em,
      )
    ]
    #v(6pt)
    #sample(title: [官方样题（ETS Test Overview）], accent: amber)[
      *[Dr. Achebe]* Should high school students be required to do volunteer work? Why or why not?
      #v(3pt)
      *Claire*：Yes — it builds a sense of civic responsibility …
      #v(2pt)
      *Andrew*：No — many students already have limited free time …
    ]
    #v(6pt)
    #alert-bar(color: navy)[
      #en[“Think of it as a class forum post, not a full essay.”] 绝大多数题目是辩论型；偶尔出现 problem-and-solution。
    ]
  ],
)

#src[ETS《Updated TOEFL iBT Test Overview》p.15–16；Magoosh《TOEFL Academic Discussion: A Complete Guide (2026)》]

#speaker-note[
  强调三点：计时从题目出现就开始；必须回应同学；字数 100 是下限、120–130 是目标。
]

== 高分策略：选边、接话、给细节

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.2em,
  align: (left + top, left + top),
  [
    #panel(title: [第一步：30 秒选边], accent: amber)[
      #pts(
        (
          [选*最好讲*的那一边，不是你认为“正确”的那一边],
          [#en[“The TOEFL does not care which side you pick. There is no 'right answer.'”]],
        ),
        color: amber,
        gap: 4pt,
        size: 0.8em,
      )
    ]
    #v(6pt)
    #panel(title: [时间分配（合计 10 分钟）], accent: amber)[
      #grid(
        columns: (auto, 1fr),
        column-gutter: 8pt,
        row-gutter: 4pt,
        align: (left + horizon, left + horizon),
        tag[1–2 分钟], text(size: 0.78em)[读题 + 选边，只写关键词],
        tag[6–7 分钟], text(size: 0.78em)[写作：三块各约两分钟，每块 2–3 句],
        tag[1–2 分钟], text(size: 0.78em)[校对：论点 → 支撑 → 衔接 → 拼写],
      )
    ]
    #v(6pt)
    #alert-bar(color: crimson)[
      *最常见的失分*：忽略同学发帖；想两头都占；太短太空；照抄原话。
    ]
  ],
  [
    #panel(title: [三块结构（顺序可换）], accent: amber)[
      #steps(
        (
          [*同意一位同学*：点名 → 转述 → 补一个新细节],
          [*反对另一位*：先承认再反驳（acknowledge-then-counter）],
          [*给出自己的主论点*：直接回答教授的问题 + 解释或例子],
        ),
        color: amber,
        gap: 4pt,
      )
      #v(2pt)
      #text(size: 0.72em, fill: mute)[套用句式：#en[I agree with [Name]'s point that [paraphrase]. …] / #en[[Name] makes a fair point about [paraphrase]. However, …]]
    ]
    #v(6pt)
    #panel(title: [每个论断都要跟一个 why], accent: amber)[
      #wrong[#en[I think individual actions are more important… People should do their part.]]
      #v(2pt)
      #right[#en[When consumers buy from sustainable companies, it creates market pressure that forces businesses to change their practices…]]
    ]
  ],
)

#src[Magoosh《TOEFL Academic Discussion: A Complete Guide (2026)》《TOEFL Writing Templates: Academic Discussion Task》]

#speaker-note[
  策略三句话：选最好讲的一边；两位同学都要点名并转述；每个论断后面跟 why。练习时要求学生 30 秒内决定立场。
]

== 官方评分表与分数段：从 3 分到 5 分怎么走

#grid(
  columns: (1.15fr, 1fr),
  column-gutter: 1.2em,
  align: (left + top, left + top),
  [
    #dtable(
      (auto, 1fr),
      ([分数], [ETS 官方描述（Write for an Academic Discussion）]),
      (
        ([*5*], [*relevant and well-elaborated explanations, exemplifications and/or details*；*effective use of a variety of syntactic structures and precise, idiomatic word choice*；几乎无错误（限时写作下的常见笔误除外）]),
        ([*4*], [relevant contribution，观点易于理解；*adequately elaborated*；句式多样、用词恰当；few errors]),
        ([*3*], [mostly relevant and mostly understandable；展开中*有部分解释、例子或细节缺失、不清或无关*；句式词汇*有些*变化；错误开始明显]),
        ([*1*], [*few or no coherent ideas*；句式词汇严重受限；严重且频繁的错误；*minimal original language; any coherent language is mostly borrowed from the stimulus*]),
      ),
      accent: amber,
      size: 0.72em,
    )
    #v(5pt)
    #alert-bar(color: navy)[
      #en[“Grammar alone doesn't determine your score.”] 观点展开充分但有几个笔误，仍可拿 5；语法干净但内容空洞，通常上不了 4。
    ]
  ],
  [
    #text(size: 0.8em, weight: "bold", fill: amber)[分数段与提分动作]
    #dtable(
      (auto, 1.5fr),
      ([分数], [要往上走，先做什么]),
      (
        ([5], [保持：限时 10 分钟反复练]),
        ([4], [补一个*具体例子*；把同学的观点*转述*得更充分，而不是只点名]),
        ([3], [*两位同学都要点名回应*；把笼统断言（it is very unfair）换成具体理由]),
        ([2], [先完成任务：表明立场、点名两位同学、给一条理由]),
        ([1], [练完整句：用自己的话表达观点]),
        ([0], [用自己的话写——再短的原创尝试也胜过照抄]),
      ),
      accent: amber,
      size: 0.74em,
    )
    #v(5pt)
    #alert-bar(color: crimson)[
      *红线*：照抄题干或同学原话，分数可能*直接掉到 0*；空白或无意义作答，整个写作部分可能*不计分*。
    ]
  ],
)

#src[ETS《Writing Scoring Guide: Write for an Academic Discussion》；Magoosh《TOEFL Writing Academic Discussion Sample Responses》《TOEFL Sample Responses and How to Grade Yourself》]

#speaker-note[
  3 分到 4 分的两件事：是否真正回应了两位同学、支撑是否具体。0 分样例最典型：通顺但全是题干原句。
]

== 模板骨架、句型菜单与 127 词范答

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.2em,
  align: (left + top, left + top),
  [
    #panel(title: [通用骨架（5 块）], accent: amber)[
      #pts(
        (
          [*Opening*（1 句）：表明立场或直接站队],
          [*Agreement*（2–3 句）：点名、转述、补新细节],
          [*Disagreement*（2–3 句）：点名、承认、说明为何不同],
          [*Support & elaboration*（贯穿全文）：字数主要花在这里],
          [*Closing*（1 句，可选）：重申立场或回到教授的问题],
        ),
        color: amber,
        gap: 4pt,
        size: 0.78em,
      )
    ]
    #v(5pt)
    #dtable(
      (auto, 1fr),
      ([功能], [代表句型（原文）]),
      (
        ([表态], [#en[In my opinion, [position].] / #en[While both sides have merit, I believe [position].]]),
        ([同意], [#en[I agree with [Name]'s point that…] / #en[To build on [Name]'s point,…]]),
        ([反对], [#en[While [Name] raises a fair point about…, I believe…] / #en[What this argument overlooks is…]]),
        ([支撑], [#en[The reason I feel this way is that…] / #en[For instance, in my own experience,…]]),
        ([过渡], [#en[That said,] / #en[To illustrate,] / #en[Ultimately,]（每篇 1–2 个足够）]),
      ),
      accent: amber,
      size: 0.72em,
    )
  ],
  [
    #sample(title: [范答（127 词 · 城市绿地题）], accent: amber)[
      I agree with Tanya that green spaces should be the priority for cities. Access to parks and gardens gives residents a free and convenient way to stay active …
      #v(2pt)
      While Marco raises a good point about the social value of community centers, I think green spaces can serve a similar role. In my neighborhood, the local park hosts weekend farmers' markets and outdoor yoga classes …
      #v(2pt)
      For these reasons, I believe investing in green spaces offers a wider range of benefits for city residents.
    ]
    #v(5pt)
    #panel(title: [为什么它是高分（原文 6 点）], accent: amber)[
      #pts(
        (
          [第一句就表明立场],
          [两位同学都被点名，且用 acknowledge-then-counter 反驳],
          [细节具体：farmers' markets、outdoor yoga、gym memberships——#en[“None of them need to be true.”]],
          [过渡自然（While Marco raises a good point / For these reasons）],
          [字数约 127 词，落在目标区间],
        ),
        color: amber,
        gap: 4pt,
        size: 0.74em,
      )
    ]
  ],
)

#src[Magoosh《TOEFL Writing Templates: Academic Discussion Task》《TOEFL Academic Discussion: A Complete Guide (2026)》]

#speaker-note[
  范答可以现场带读：注意它如何用一句话站队、如何把反对意见变成自己的论据。模板只是脚手架，每个功能挑 2–3 个顺手的即可。
]
