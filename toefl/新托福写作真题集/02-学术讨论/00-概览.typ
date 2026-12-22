#import "@preview/fontawesome:0.6.2": *
#import "@preview/bookly:5.3.1": *
#import "../lib.typ": *

= #fa-icon("comments", solid: true) 学术讨论概览

#lead[
  改革后的 *Write for an Academic Discussion* 是 1 道单独的讨论题：读一位教授的提问和两位同学的观点，写一段自己的跟帖。单独计时约 10 分钟，要求至少 100 词；任务级评分 0–5 分。目标不是写完整论文，而是像在课堂讨论区发帖一样：*立场清楚、真正参与讨论、有具体理由和例子*。
]

#info-box[
  *考试结构*：2026 年 1 月改革后，写作部分共 3 类任务：Build a Sentence、Write an Email、Write for an Academic Discussion；合计约 23 分钟（个别备考文章写“约 24 分钟”，以官方基准 23 分钟为准）。讨论题为最后 1 题，单独 10 分钟。
]

== 任务与时间

+ *题目构成*：教授的问题（约 70–75 词）+ 两位同学的回答（各约 50 词）+ 固定指令。
+ *指令*：Express and support your opinion. Make a contribution to the discussion in your own words. An effective response will contain at least 100 words.
+ *时间*：10 分钟，包括读题、读两位同学、构思、写作、检查。
+ *字数*：官方最低 100 词；建议目标 *120–130 词*。超过 130 词通常没有必要，还可能挤占检查时间。
+ *语域*：非正式学术（informal-academic）——像课堂讨论区发帖，不是正式论文，也不是短信。
+ *目标分数*：任务级 0–5 分，目标 4–5 分。最终写作 section 报告 1–6 band（0.5 递增）。

#tip-box[
  考试时指令每次都一样。平时要练到熟悉，考试时快速扫过指令，把阅读时间留给教授的提问和两位同学的立场。
]

== 评分：0–5 分与四个维度

#table(
  columns: (auto, auto, 1fr),
  inset: (x: 7pt, y: 5pt),
  stroke: (x, y) => if y == 0 { none } else { 0.5pt + rule },
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { wash } else { white },
  align: (left + top, left + top, left + top),
  table.header(
    th([#fa-icon("star", solid: true, size: 0.9em)]),
    th([官方档位]),
    th([典型表现]),
  ),
  [5], [Fully successful], [相关且表达非常清楚；解释、例证和细节充分；句式多样、用词准确自然；除限时写作中常见的小笔误外几乎没有语言错误。],
  [4], [Generally successful], [对讨论有相关贡献，语言能力足以让观点容易被理解；解释和细节基本充分；句式与用词合适；少量语言错误。],
  [3], [Partially successful], [大体相关、大体可理解；部分解释、例子或细节缺失、不清楚或不相关；句式和词汇有一定范围；有一些明显的词汇/语法错误。],
  [2], [Mostly unsuccessful], [尝试参与讨论，但语言限制使观点难以跟上；想法展开不够或只部分相关；句式和词汇范围有限；错误较多。],
  [1], [Unsuccessful], [无效尝试参与；只有一些词句表明在回应任务，但几乎没有连贯观点；句式和词汇极其有限；严重且频繁的错误。],
  [0], [No scorable response], [空白、拒答、非英语、几乎全抄题目或同学发言，或与题目完全无关。],
)

评分看重四个维度：

+ *Purposeful communication*：是否回应了教授的问题？立场是否清楚？
+ *Contribution to the discussion*：是否和同学的观点互动？是否用自己的话加入了有意义的新内容？
+ *Language accuracy*：句子是否完整？语法和词汇是否有一定范围？
+ *Mechanics*：拼写、标点、大小写是否基本准确？

#important-box[
  *重要顺序*：论点与参与讨论 > 语法 > 拼写。官方 5 分档要求“relevant and well-elaborated explanations, exemplifications and/or details”，同时允许限时写作中的常见小笔误。语法干净但立场模糊、只复述同学观点的回答，不会因为“没有语法错误”就拿到高分。
]

#warning-box[
  *不要写成独立议论文*。学术讨论题的核心区别是“contribution to the discussion”：你必须和两位同学的发言发生关系，而不是忽略他们、从零开始写一篇小作文。
]

== 读题：教授的问题 + 两位同学

+ *教授在问什么*：找出辩论或问题。大多数题目是两边对立的争论；偶尔是“问题—解决方案”型，但仍然要求你表态。
+ *两位同学各站哪边*：通常一位支持一边，另一位支持另一边；他们的理由是什么？
+ *你选哪边*：不是选“更正确”的一边，而是选 *你最容易在 10 分钟内解释清楚* 的一边。哪边例子来得快，就选哪边。

#tip-box[
  TOEFL 不关心你选哪一边，也没有“标准答案”。它只关心你能否清楚地表达立场并支持它。选 *好写* 的一边，不是选 *深刻* 的一边。
]

#warning-box[
  “There are advantages and disadvantages” 不是立场。你可以承认另一方有合理之处，但最终要明确站在某一边，或者提出一个清楚的具体角度。
]

== 10 分钟写作流程

#table(
  columns: (auto, auto, 1fr),
  inset: (x: 7pt, y: 5pt),
  stroke: (x, y) => if y == 0 { none } else { 0.5pt + rule },
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { wash } else { white },
  align: (left + horizon, left + horizon, left + horizon),
  table.header(
    th([阶段]),
    th([#fa-icon("clock", solid: true, size: 0.9em)]),
    th([做什么]),
  ),
  [Plan], [约 1–2 分钟], [读教授问题和两位同学；选边；记一两个关键词（主理由、同意谁、反驳谁）。],
  [Write], [约 6–7 分钟], [开场表态 → 同意一位同学并补充 → 反驳另一位同学 → 支撑理由/例子 → 收束。],
  [Proofread], [约 1–2 分钟], [先查立场是否清楚，再查是否有支撑、是否提到两位同学、逻辑是否顺、明显语法/拼写错误。],
)

#tip-box[
  每个部分约 2 分钟，写 2–3 句。模板骨架：Opening move（1 句，表态/站队）→ Agreement block（2–3 句，点名一位同学、转述、补新细节）→ Disagreement block（2–3 句，点名另一位、转述、说明为什么不同意）→ Support and elaboration（贯穿始终）→ Closing move（1 句，可选）。
]

== 立场与论证

+ *选一边，坚持到底*。10 分钟、120–130 词，只够把一边讲清楚；同时讲两边通常会两边都讲不深。
+ *清楚比复杂重要*。一个简单、支持充分的论点，比一个复杂但读者看不懂的论点得分更高。
+ *选最好写的一边*。如果你对两边都没有强烈偏好，选例子来得最快的一边。
+ *每个 claim 都要有 “why”*。官方 5 分档明确要求 well-elaborated explanations, examples, details；只表态不解释，是 3 分左右最常见的问题。

#important-box[
  *Communication is more important than complexity.* 即使题目很微妙、你个人觉得两边都有道理，TOEFL 回答也应该聚焦一个清楚立场。简单、支持充分的论证 > 复杂但让读者困惑的论证。
]

== 参与讨论：如何引用两位同学

#warning-box[
  *忽略同学发言是本题最典型的错误*。如果你只写自己的观点，完全不提两位同学，就没有完成“contribution to the discussion”。最可靠的结构：*同意一位同学，反驳另一位同学*。
]

#tip-box[
  *转述，不要照抄*。用一个句子转述同学的观点，然后立刻加入你自己的理由或例子。引用同学是为了加强你的论证，不是为了总结他们。
]

#custom-box(color: navy, icon: "info")[
  *同意一位同学：句式*

  #list(
    [I agree with \[Name\]'s point that \[paraphrase\].],
    [\[Name\] makes a strong argument when \[he/she\] says that \[paraphrase\].],
    [I share \[Name\]'s view that \[paraphrase\].],
    [Like \[Name\], I believe that \[paraphrase in your own words\].],
    [In addition to what \[Name\] mentioned, I would add that…],
    [To build on \[Name\]'s point, …],
  )
]

#custom-box(color: navy, icon: "alert")[
  *反驳一位同学：先承认，再反驳*

  #list(
    [While \[Name\] raises a fair point about \[paraphrase\], I believe…],
    [I understand \[Name\]'s argument that \[paraphrase\], but I think…],
    [\[Name\] makes an interesting observation about \[topic\]. However, …],
    [Although \[Name\]'s perspective is understandable, I would argue that…],
    [I respectfully disagree with \[Name\]'s claim that \[paraphrase\].],
    [What this argument overlooks is…],
    [In practice, however, …],
  )
]

#tip-box[
  “Acknowledge-then-counter” 比直接说 “You are wrong” 更有效：先承认对方合理之处，再说明你为什么不同意。你不需要证明对方错，只需要解释你为什么看法不同。
]

== 支撑观点：具体细节

官方 5 分档要求 *relevant and well-elaborated explanations, exemplifications and/or details*。每提出一个观点，都要追问“why?”；答案就是你的支撑。

#grid(
  columns: (auto, 1fr),
  column-gutter: 10pt,
  row-gutter: 6pt,
  align: (left + top, left + top),
  [*空泛（分数较低）*], [“I think individual actions are more important for the environment. People should do their part and try to make better choices.”],
  [*具体（分数较高）*], [“I think individual actions are more important for the environment. When consumers choose to buy from sustainable companies, it creates market pressure that forces businesses to change their practices. In my own experience, switching to reusable bags and bottles was a small change, but it also made me more aware of how much packaging I was wasting.”],
)

#tip-box[
  细节不必真实，只要合理、具体、相关。评分只评估沟通质量，不调查你的经历。编一个短例子（“my friend…”, “in my city…”, “last semester…”）通常比空泛说理更有说服力。
]

#custom-box(color: navy, icon: "info")[
  *支撑观点：句式*

  #list(
    [The reason I feel this way is that…],
    [This is because…],
    [One important factor to consider is…],
    [For example, …],
    [For instance, in my own experience, …],
    [A good illustration of this is…],
    [In other words, …],
    [This is particularly important because…],
    [Not only \[X\], but also \[Y\].],
  )
]

== 表态、同意、反驳与过渡句型

#custom-box(color: navy, icon: "info")[
  *Menu 1：表明立场*

  #list(
    [In my opinion, \[position\].],
    [I strongly believe that \[position\].],
    [From my perspective, \[position\].],
    [I think \[Name\] is right that \[paraphrase\], and I would take it even further.],
    [While both sides have merit, I believe \[position\].],
    [Based on my own experience, I would argue that \[position\].],
  )
]

#custom-box(color: navy, icon: "info")[
  *Menu 5：过渡与收束*

  #list(
    [That said,],
    [On the other hand,],
    [However, I see things differently when it comes to \[Name\]'s argument.],
    [While I agree with \[Name\], I take a different view on \[Name\]'s point.],
    [The reason for this is straightforward.],
    [To illustrate,],
    [This is evident when you consider…],
    [Ultimately,],
    [For these reasons,],
    [This is why I believe…],
    [All of this points to the same conclusion:],
  )
]

#tip-box[
  不需要每句都加过渡。一篇 120–130 词的回答，1–2 个位置恰当的过渡就够。过度使用 “Furthermore… Moreover… Additionally…” 会让文章像清单，而不是讨论。
]

== 常见错误

#warning-box[
  *六个常见错误*：① 忽略同学的发帖，写成独立议论文；② 试图两边都讲，结果立场不清；③ 太短或太笼统（低于 100 词通常支撑不足）；④ 照抄同学的话；⑤ 花太多时间读题（指令每次都一样）；⑥ 留白。若讨论题留白或内容无法理解，官方评分可能把整个写作部分判为无法评分。
]

#warning-box[
  *重复同学的话 ≠ 参与讨论*。只写 “I agree with Paul” 不加任何新内容，不算有效贡献。同意之后要补充一个新的理由、例子或细节；反对时要说明为什么。
]

== 评分档次的启示

#table(
  columns: (auto, 1fr, 1fr),
  inset: (x: 7pt, y: 5pt),
  stroke: (x, y) => if y == 0 { none } else { 0.5pt + rule },
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { wash } else { white },
  align: (left + top, left + top, left + top),
  table.header(
    th([#fa-icon("star", solid: true, size: 0.9em)]),
    th([典型样貌]),
    th([向上提升的重点]),
  ),
  [5], [立场清楚；点名两位同学并转述；加入新的推理或具体例子；句式有变化；几乎没有错误。], [限时保持；继续积累具体例子和句型变化。],
  [4], [立场清楚；与两位同学都有互动但深度较浅；词汇够用；少量小错误。], [补一个具体例子；把同学观点转述得更完整，而不是只点名。],
  [3], [立场有了但支撑单薄；可能只回应一位同学；词汇有限；语言错误明显。], [点名并回应两位同学；用具体理由替换空泛断言。],
  [2], [观点几乎没有展开；很少参与同学讨论；词汇很有限；错误频繁。], [先完成任务：表态、点名两位同学、给一个理由。],
  [1], [只是勉强回应任务；很短、碎片化；语言多来自题目。], [练完整句，表达自己的观点。],
  [0], [照抄题目或同学发言，没有原创内容。], [写自己的话；哪怕只有几句原创回应也更好。],
)

#custom-box(color: blue, icon: "info")[
  *范例：城市公共空间（127 词）*

  *题目*：教授讨论城市公共空间应优先建绿地/公园（Tanya：健康、放松、空气）还是社区中心/文化场馆（Marco：社交连接）。你写一段回应。
  *范文*：
  #quote(block: true)[
    I agree with Tanya that green spaces should be the priority for cities. Access to parks and gardens gives residents a free and convenient way to stay active, which is especially important in urban areas where gym memberships can be expensive.\
    While Marco raises a good point about the social value of community centers, I think green spaces can serve a similar role. In my neighborhood, the local park hosts weekend farmers' markets and outdoor yoga classes, which bring people together just as effectively as an indoor venue. The difference is that parks also provide environmental benefits like cleaner air and lower temperatures during the summer.\
    For these reasons, I believe investing in green spaces offers a wider range of benefits for city residents, from health to community to the environment.
  ]
  *为什么有效*：第一句明确立场；点名 Tanya 同意并补充；点名 Marco，先承认（“raises a good point”）再反驳；具体细节（farmers' markets、outdoor yoga、gym memberships、cleaner air）是编的但自然；用 “While…”, “For these reasons” 衔接；约 127 词。
]

#question-box[
  *官方 练习（TOEFL iBT Practice Test 1）*：Your professor is teaching a class on social studies. Write a post responding to the professor's question. In your response, you should do the following: Express and support your opinion. Make a contribution to the discussion in your own words. An effective response will contain at least 100 words.\
  *Volunteerism* 是指自愿贡献时间与服务、不拿报酬来帮助社区、组织或事业。有些机构设有强制志愿服务项目，例如高中要求学生完成一定志愿时数才能毕业。你怎么看？高中是否应该要求学生做志愿服务？为什么？\
  *同学 A*：Yes, I think high schools should require volunteer hours because it helps students build a sense of civic responsibility. Many teenagers don't naturally think about helping others, and this requirement can introduce them to the idea that their time and effort can make a real difference in the lives of others.\
  *同学 B*：I don't think volunteer hours should be required because many students already have limited free time. Some have part-time jobs or take care of younger siblings after school. Adding a mandatory volunteer requirement could create extra stress and make it harder for those students to balance their existing responsibilities.
]

== 练习方法与自评

+ *限时写*：#fa-icon("stopwatch", solid: true, size: 0.9em) 10 分钟计时，不看范文、不查词典。
+ *自检四问*：立场清楚吗？提到两位同学了吗？每个 claim 有 “why” 吗？大意是 120–130 词吗？
+ *隔一天再读*：只看论证，不看语法：读者能从第一句看出你站哪边吗？同意和反驳是否自然？
+ *三稿练习*：同一道题写三遍：第一遍看句型菜单，第二遍换一批句型，第三遍不看菜单。建议至少 5 道题、共 15 篇回应。
+ *建立自己的短语库*：每个功能选 2–3 个顺手的句型，练到自动化；不要背整本模板。
+ *每周回看*：挑上周写的讨论，先自己改，再对照评分标准或样答，找 1–2 个最值得改的点。

#tip-box[
  自评流程：限时写 → 至少离开 30 分钟 → 按四个维度逐项读 → 每个维度估一个 3/4/5 → 对比“自己估计的档位”和“高一档”的样答 → 只选 1–2 个下次重点。记录几次，你会看到自己反复出现的问题（例如 elaboration 总是偏弱、总是只回应一位同学）。
]

#info-box[
  *字数与时间口径*：本节结合常见备考建议（讨论 120–130 词；10 分钟）与官方评分指南（0–5 分档、四个评分维度）。个别备考文章写“写作部分约 24 分钟”；本书以官方 23 分钟为基准。官方只规定讨论“至少 100 词”，120–130 词是练习目标，不是硬性上限。
]

== 本书分类

#table(
  columns: (auto, 1fr),
  inset: (x: 7pt, y: 5pt),
  stroke: (x, y) => if y == 0 { none } else { 0.5pt + rule },
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { wash } else { white },
  table.header(
    th([分类]),
    th([常见话题]),
  ),
  [教育], [项目式学习 vs 讲授、评估方式、教育科技、大学课程、财商教育、课堂讨论],
  [科技与媒体], [VR 教育、儿童与科技、社交媒体、AI 伦理、个性化推荐、网络新闻],
  [商业与经济], [最低工资、政府监管、企业透明度、品牌忠诚度、客户反馈、全球化、自动化],
  [工作与领导力], [远程办公、工作生活平衡、领导风格、情商 vs 专业技能、招聘背景、多任务处理],
  [社会与文化], [从众、历史人物 vs 社会环境、文化多样性、土著文化、社会流动、国际组织],
  [环境], [气候变化教育、自然保护区 vs 农业、快时尚污染、塑料污染、个人 vs 企业责任],
  [艺术与传播], [公共艺术、广告影响、文学的作用、讲故事 vs 直接表达、艺术的社会角色],
)
