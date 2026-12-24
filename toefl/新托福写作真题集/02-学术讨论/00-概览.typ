#import "@preview/fontawesome:0.6.2": *
#import "../lib.typ": *

= #fa-icon("comments", solid: true) 学术讨论概览

2026 年 1 月托福改革后，写作部分共三道题：Build a Sentence（造句）、Write an Email（邮件写作）和 Write for an Academic Discussion（学术讨论），合计约 23 分钟。学术讨论是最后一题，单独 10 分钟，按 0–5 分评分。你要读一位教授的提问和两位同学的观点，然后写一段自己的跟帖，至少 100 词。它考的是能不能像在课堂讨论区发帖一样，立场清楚、真正参与讨论、给出具体理由和例子。

== 读懂题目，选好立场

题目由三部分组成：教授的问题（约 70–75 词）、两位同学的回答（各约 50 词）和一段固定指令。指令每次都一样——“Express and support your opinion. Make a contribution to the discussion in your own words. An effective response will contain at least 100 words.”——练熟之后考试时扫一眼即可，把阅读时间留给教授的提问和两位同学的立场。

读题时先弄清教授在问什么：多数题目是两边对立的争论，偶尔是“问题—解决方案”型，但无论哪种都要求你明确表态。接着看两位同学各站哪边、各自给了什么理由。最后决定自己站哪边：不是选听起来更正确或更深刻的一边，而是选 10 分钟内最容易讲清、例子来得最快的一边。托福不设标准答案，只看你能否把立场说清楚并支撑住。“两边都有道理”“There are advantages and disadvantages” 都不是立场；可以承认另一方有合理之处，但最终要明确站定一边，或提出一个清晰的具体角度。

篇幅上，官方只要求至少 100 词，建议以 120–130 词为目标；写到 130 词以上通常没有必要，还会挤占检查时间。语气介于正式论文与日常消息之间，像课堂讨论区的发帖：说理清楚，但不必端起论文架子。单题按 0–5 分评分，目标 4–5 分；最终写作部分报告 1–6 分（每 0.5 分一档），两者尺度不同。

== 评分看重什么

评分看四件事：是否回应了教授的问题、立场是否清楚；是否和两位同学的观点发生互动，用自己的话加入了有意义的新内容；句子是否完整、语法和词汇是否有一定范围；拼写、标点和大小写是否基本准确。这几项里，论点与参与讨论最要紧，其次才是语言和书写。官方 5 分档要求解释、例证和细节充分，同时允许限时写作中常见的小笔误；一篇语法干净却立场模糊、只复述同学观点的回答，不会因为“没有错误”就拿到高分。

#table(
  columns: (auto, 1fr, 1fr),
  inset: (x: 7pt, y: 5pt),
  stroke: (x, y) => if y == 0 { none } else { 0.5pt + rule },
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { wash } else { white },
  align: (left + top, left + top, left + top),
  th(
    [分数],
    [典型表现],
    [提升方向],
  ),
  [5], [完全达成：立场清楚；点名两位同学并转述，加入新的推理或具体例子；解释、例证和细节充分；句式有变化，几乎没有错误。], [限时保持这个状态，继续积累具体例子和句式变化。],
  [4], [基本达成：立场清楚，与两位同学都有互动但深度略浅；解释和细节基本充分，词汇够用；有少量错误。], [补一个具体例子，把同学观点转述得更完整，而不只是点名。],
  [3], [部分达成：立场有了但支撑单薄，可能只回应一位同学；词汇有限，语言错误明显。], [点名并回应两位同学，用具体理由替换空泛断言。],
  [2], [大多未达成：观点几乎没有展开，很少参与同学讨论；词汇很有限，错误频繁。], [先完成基本任务：表态、点名两位同学、给出一个理由。],
  [1], [未达成：只是勉强回应任务，很短、碎片化，语言多来自题目；句式和词汇极其有限，错误严重。], [练完整句，用自己的话表达观点。],
  [0], [无可评分内容：空白、拒答、非英语、几乎全抄题目或同学发言，或与题目完全无关。], [写自己的话；哪怕只有几句原创回应也更好。],
)

最容易丢分的就是下面这几种：把题写成独立议论文，完全不提两位同学；两边都讲，结果立场不清；只写 “I agree with Paul” 却不补新理由或例子，等于没有参与讨论；直接照抄同学的话；篇幅低于 100 词、支撑单薄；在每次都一样的固定指令上耗时间；以及留白——若讨论题留白或内容无法理解，官方评分可能把整个写作部分判为无法评分。

== 十分钟怎么安排

先用 1–2 分钟读教授的问题和两位同学，选定一边，记下一两个关键词：主理由是什么、同意谁、反驳谁。接着用 6–7 分钟写作，按“开场表态 → 点名一位同学表示同意并补充 → 点名另一位，先承认再反驳 → 用理由和例子支撑 → 一句话收束（可选）”展开，每个部分写两三句。最后留 1–2 分钟检查：立场是否一眼可见，两位同学是否都提到了，每个观点有没有理由，逻辑是否连贯，有没有明显的语法或拼写错误。

过渡词不必处处加，120–130 词的回答里用上一两处就够；连续堆 “Furthermore… Moreover… Additionally…” 会让段落像清单，不像讨论。

== 怎么把立场讲清楚

10 分钟、120–130 词的篇幅，只够把一边讲透；两边都讲，往往两边都浅。把话说清楚比说复杂更要紧：一个简单、支持充分的论点，比一个绕口却自以为深刻的论点得分更高。每提出一个观点，都追问一句“为什么”，这个答案就是支撑；只表态不解释，通常落在 3 分上下。

表明立场的表达可以备几句顺手的，比如 “In my opinion, \[position\].”、“I strongly believe that \[position\].”、“From my perspective, \[position\].”、“I think \[Name\] is right that \[paraphrase\], and I would take it even further.”、“Based on my own experience, I would argue that \[position\].”。如果题目微妙、自己确实觉得两边都有道理，也可以用 “While both sides have merit, I believe \[position\].” 先带一笔，但随后仍要落到明确的一边。

== 怎么与两位同学互动

这是本题和独立议论文最大的区别：完全不提两位同学，就没有完成“参与讨论”。最稳妥的做法是同意一位、反驳另一位。用一个句子转述同学的观点，紧接着补上自己的理由或例子；转述要换成自己的话，引用同学是为了推进自己的论证，不是为了替他们做总结。

同意时可以这样起句：

- “I agree with \[Name\]'s point that \[paraphrase\].”
- “\[Name\] makes a strong argument when \[he/she\] says that \[paraphrase\].”
- “I share \[Name\]'s view that \[paraphrase\].”
- “Like \[Name\], I believe that \[paraphrase in your own words\].”
- “In addition to what \[Name\] mentioned, I would add that…”
- “To build on \[Name\]'s point, …”

反驳时先承认对方合理之处，再说明自己为什么看法不同，比直接说 “You are wrong” 更有效；你不需要证明对方错，只需要解释分歧在哪里：

- “While \[Name\] raises a fair point about \[paraphrase\], I believe…”
- “I understand \[Name\]'s argument that \[paraphrase\], but I think…”
- “\[Name\] makes an interesting observation about \[topic\]. However, …”
- “Although \[Name\]'s perspective is understandable, I would argue that…”
- “I respectfully disagree with \[Name\]'s claim that \[paraphrase\].”
- “What this argument overlooks is…”
- “In practice, however, …”

== 怎么把理由写具体

官方 5 分档要求解释、例证和细节都到位，所以每个观点后面都要跟上“为什么”和“比如”。同样谈环保，写 “I think individual actions are more important for the environment. People should do their part and try to make better choices.” 只是重复立场；换成 “When consumers choose to buy from sustainable companies, it creates market pressure that forces businesses to change their practices. In my own experience, switching to reusable bags and bottles was a small change, but it also made me more aware of how much packaging I was wasting.”，就既有机制也有例子。

细节不必真实，只要合理、具体、相关；评分看的是沟通质量，不会去核实你的经历。一个短例子——“my friend…”、“in my city…”、“last semester…”——通常比空泛说理更有说服力。展开、过渡和收束可以借这些句式：

- 给出理由：“The reason I feel this way is that…”、“This is because…”、“One important factor to consider is…”、“This is particularly important because…”
- 举例：“For example, …”、“For instance, in my own experience, …”、“A good illustration of this is…”、“To illustrate,”、“This is evident when you consider…”
- 换一种说法：“In other words, …”、“The reason for this is straightforward.”、“Not only \[X\], but also \[Y\].”
- 过渡与收束：“That said,”、“On the other hand,”、“However, I see things differently when it comes to \[Name\]'s argument.”、“While I agree with \[Name\], I take a different view on \[Name\]'s point.”、“Ultimately,”、“For these reasons,”、“This is why I believe…”、“All of this points to the same conclusion:”

#block(breakable: false)[
  == 范文与官方练习

  下面这段约 127 词，讨论的是城市公共空间该优先建绿地公园（Tanya 看重健康、放松和空气），还是社区中心与文化场馆（Marco 看重社交连接）：

  #sample(title: [范文])[
    I agree with Tanya that green spaces should be the priority for cities. Access to parks and gardens gives residents a free and convenient way to stay active, which is especially important in urban areas where gym memberships can be expensive.

    While Marco raises a good point about the social value of community centers, I think green spaces can serve a similar role. In my neighborhood, the local park hosts weekend farmers' markets and outdoor yoga classes, which bring people together just as effectively as an indoor venue. The difference is that parks also provide environmental benefits like cleaner air and lower temperatures during the summer.

    For these reasons, I believe investing in green spaces offers a wider range of benefits for city residents, from health to community to the environment.
  ]
]

第一句亮明立场，接着点名 Tanya 表示同意并补充理由，再点名 Marco，用 “raises a good point” 先承认再反驳，最后收束；farmers' markets、outdoor yoga、gym memberships、cleaner air 这些细节是编的但很自然，全篇靠 “While…” 和 “For these reasons” 衔接。

*官方练习（TOEFL iBT Practice Test 1）*：Your professor is teaching a class on social studies. Write a post responding to the professor's question. In your response, you should do the following: Express and support your opinion. Make a contribution to the discussion in your own words. An effective response will contain at least 100 words.

*Volunteerism* 是指自愿贡献时间与服务、不拿报酬来帮助社区、组织或事业。有些机构设有强制志愿服务项目，例如高中要求学生完成一定志愿时数才能毕业。你怎么看？高中是否应该要求学生做志愿服务？为什么？

*同学 A*：Yes, I think high schools should require volunteer hours because it helps students build a sense of civic responsibility. Many teenagers don't naturally think about helping others, and this requirement can introduce them to the idea that their time and effort can make a real difference in the lives of others.

*同学 B*：I don't think volunteer hours should be required because many students already have limited free time. Some have part-time jobs or take care of younger siblings after school. Adding a mandatory volunteer requirement could create extra stress and make it harder for those students to balance their existing responsibilities.

== 怎么练、怎么自评

+ *限时写*：按 10 分钟计时，不看范文、不查词典。
+ *自检四问*：立场清楚吗？提到两位同学了吗？每个观点都有“为什么”吗？篇幅大致在 120–130 词吗？
+ *隔一天再读*：只看论证，暂时不管语法——读者能从第一句看出你站哪边吗？同意和反驳是否自然？
+ *三稿练习*：同一道题写三遍，第一遍对照句型，第二遍换一批表达，第三遍完全不看提示。建议至少练 5 道题、共写 15 篇回应。
+ *攒自己的短语库*：每种功能挑 2–3 个顺手的句式练到自动化，不要背整本模板。
+ *每周回看*：挑上周写的讨论先自己改，再对照评分标准或样答，只找 1–2 个最值得改的点。

自评时按固定顺序来：限时写完 → 至少离开 30 分钟 → 按上面四个维度逐项读，每项估一个 3、4 或 5 分 → 对照自己估计的档位和高一档的样答 → 只定 1–2 个下次重点。记上几次，反复出现的问题就会浮出来，比如展开总偏弱、总只回应一位同学。

== 本书分类

#table(
  columns: (auto, 1fr),
  inset: (x: 7pt, y: 5pt),
  stroke: (x, y) => if y == 0 { none } else { 0.5pt + rule },
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { wash } else { white },
  align: (left + horizon, left + horizon),
  th(
    [分类],
    [常见话题],
  ),
  [教育], [项目式学习 vs 讲授、评估方式、教育科技、大学课程、财商教育、课堂讨论],
  [科技与媒体], [VR 教育、儿童与科技、社交媒体、AI 伦理、个性化推荐、网络新闻],
  [商业与经济], [最低工资、政府监管、企业透明度、品牌忠诚度、客户反馈、全球化、自动化],
  [工作与领导力], [远程办公、工作生活平衡、领导风格、情商 vs 专业技能、招聘背景、多任务处理],
  [社会与文化], [从众、历史人物 vs 社会环境、文化多样性、土著文化、社会流动、国际组织],
  [环境], [气候变化教育、自然保护区 vs 农业、快时尚污染、塑料污染、个人 vs 企业责任],
  [艺术与传播], [公共艺术、广告影响、文学的作用、讲故事 vs 直接表达、艺术的社会角色],
)
