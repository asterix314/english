#import "@preview/fontawesome:0.6.2": *
#import "@preview/bookly:5.3.1": *
#import "../lib.typ": *

= #fa-icon("envelope", solid: true) 邮件写作概览

#lead[
  改革后的 *Write an Email* 是 1 道单独的实用写作题：读一个约 90 词的真实情境，按题目给出的 3 个 bullet points 写一封完整邮件。单独计时约 7 分钟，任务级评分 0–5 分。目标不是写论文，而是用清楚、得体、完整的英语完成一次真实的沟通。
]

#info-box[
  *考试结构*：2026 年 1 月改革后，写作部分共 3 类任务：Build a Sentence、Write an Email、Write for an Academic Discussion；合计约 23 分钟（个别备考文章写“约 24 分钟”，以官方基准 23 分钟为准）。邮件题为其中 1 题，单独 7 分钟。
]

== 任务与时间

+ *题目构成*：一个短情境（约 90 词）+ 3 个 bullet points，告诉你邮件中必须覆盖的内容。
+ *收信人*：题目一定会给出具体的人或角色，例如教授、经理、房东、客服、同学、社团负责人。收信人决定语气。
+ *时间*：7 分钟，包含读题、构思、写作、检查。
+ *字数*：官方没有字数上限；建议目标 *100–120 词*，也有文章给 100–150 词。关键不是凑字数，而是每个 bullet point 都有具体展开。
+ *目标分数*：任务级 0–5 分，目标 4–5 分。最终写作 section 报告 1–6 band（0.5 递增）；任务分与 section 分是两个不同尺度。

#tip-box[
  *先用 30 秒读题*：确认收信人是谁、写信目的、三个 bullet points 分别要求什么。3 个 bullet points 就是你的天然提纲。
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
  [5], [Fully successful], [任务完整、展开有效；句式有变化、用词准确自然；社交礼仪/语域始终得体；除限时写作中常见的小笔误外几乎没有语言错误。],
  [4], [Generally successful], [任务基本完整、容易理解；展开足够；句式与用词合适；语域大体得体；只有少量不影响理解的错误。],
  [3], [Partially successful], [任务大体完成，但部分信息不够清楚；展开只部分支持沟通目的；句式和词汇范围中等；有一些明显的结构、词形、搭配或社交礼仪错误。],
  [2], [Mostly unsuccessful], [尝试完成任务，但效果很差；展开有限或跑题；只有有限的句级语言能力；语言错误较多。],
  [1], [Unsuccessful], [几乎没有展开；电报式短句；词汇范围很窄；严重且频繁的语言错误，影响理解。],
  [0], [No scorable response], [空白、拒答、非英语、几乎全抄题目，或与题目完全无关。],
)

评分看重四个维度：

+ *Purposeful communication*：是否覆盖全部 bullet points？内容是否符合情境？
+ *Social conventions and tone*：是否像一封真实邮件？称呼、礼貌程度、请求/拒绝/批评的表达方式是否得体？
+ *Language accuracy*：句子是否完整？语法和词汇是否有一定范围？
+ *Mechanics*：拼写、标点、大小写是否基本准确？

#important-box[
  *重要顺序*：内容与语气 > 语法 > 拼写。官方 5 分档明确允许“限时写作中常见的小笔误”；一篇思想清楚、展开充分、语气得体的邮件，即使有一两个拼写错误，仍然可以是 5 分。反过来，语法干净但内容空洞、只复述题目的邮件，不会因为“没有语法错误”就拿到高分。
]

#warning-box[
  *不要把“邮件”写成“学术论文”*。评分不是看你的议论文结构，而是看你能不能用 email 这种体裁完成具体沟通。开头不需要 “Furthermore, it is imperative to note…”，也不需要长难句炫技。
]

== 读题：三个 bullet points 就是提纲

邮件题的 bullet points 通常会对应三种信息：*背景/经历 → 问题/需求 → 请求/建议/下一步*。具体组合会变，但结构通常是：

+ 第 1 个 bullet point：描述情境、经历或你注意到了什么。
+ 第 2 个 bullet point：解释问题、需求、影响或你的具体要求。
+ 第 3 个 bullet point：提出请求、建议、邀请、解决方案或下一步。

#tip-box[
  *收信人 + 目的* 是决定语气的两个问题：写给教授/经理/客服，语气正式、礼貌、直接；写给同学/朋友，可以轻松些，但仍然要清楚、具体。不要对教授用 “Hey, what's up?”，也不要用 “To Whom It May Concern” 这种过时的公函开头。
]

== 7 分钟写作流程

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
  [Plan], [约 1 分钟], [读题，确认收信人、目的、三个 bullet points；每个点记一两个关键词，不需要详细提纲。],
  [Write], [约 4–5 分钟], [称呼 → 开场句 → 3 个正文段 → 结尾句 → 署名。每个正文段至少 2 句。],
  [Proofread], [约 1–2 分钟], [先查内容是否覆盖三个点，再查语气、段落衔接、明显的语法/拼写问题。],
)

#tip-box[
  正文段是得分核心。常见建议是每个正文段约 90 秒，称呼、开场、结尾、署名合起来不要超过 30 秒。不要在问候和落款上花太多时间。
]

== 邮件骨架

== 称呼（Greeting）

#table(
  columns: (auto, 1fr),
  inset: (x: 7pt, y: 5pt),
  stroke: (x, y) => if y == 0 { none } else { 0.5pt + rule },
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { wash } else { white },
  align: (left + horizon, left + horizon),
  table.header(
    th([收信人]),
    th([可用称呼]),
  ),
  [朋友/同学], [Hi \[First Name\], / Hi \[First Name\]! / Hello \[First Name\],],
  [半正式：社团负责人、同事、邻居], [Hi \[First Name\], / Hello \[First Name\], / Dear \[First Name\],],
  [权威人物：教授、经理、主管], [Dear \[Title\] \[Last Name\], / Hello \[Title\] \[Last Name\],],
  [按角色称呼：编辑、协调员、委员会], [Dear \[Role/Title\], / Hello,],
)

#table(
  columns: (auto, 1fr),
  inset: (x: 7pt, y: 5pt),
  stroke: (x, y) => if y == 0 { none } else { 0.5pt + rule },
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { wash } else { white },
  align: (left + horizon, left + horizon),
  table.header(
    th([开场句]),
    th([适用场景]),
  ),
  [I'm writing to you about…], [通用],
  [I wanted to reach out about…], [同学/半正式],
  [Thank you for \[specific thing\].], [需要感谢时],
  [I hope you're doing well.], [半正式/正式，温和开场],
  [I have a quick question about…], [邮件核心是一个具体问题],
)

#table(
  columns: (auto, 1fr),
  inset: (x: 7pt, y: 5pt),
  stroke: (x, y) => if y == 0 { none } else { 0.5pt + rule },
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { wash } else { white },
  align: (left + horizon, left + horizon),
  table.header(
    th([结尾句]),
    th([适用场景]),
  ),
  [Thank you for your time, and I look forward to hearing from you.], [正式/半正式请求],
  [I really appreciate your help with this.], [你提出了请求],
  [Please let me know if you have any questions.], [你提供了信息或建议],
  [I hope we can \[specific action\] soon.], [朋友/同学，非正式],
  [Thanks again, and I hope this is helpful.], [你给了反馈或建议],
  [Thank you for all of your help with \[specific thing\]. I really appreciate it.], [感谢对方付出],
)

#table(
  columns: (auto, 1fr),
  inset: (x: 7pt, y: 5pt),
  stroke: (x, y) => if y == 0 { none } else { 0.5pt + rule },
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { wash } else { white },
  align: (left + horizon, left + horizon),
  table.header(
    th([署名]),
    th([语域]),
  ),
  [Best, / Take care, / Thanks, / See you soon,], [非正式],
  [Best regards, / Thank you, / All the best,], [半正式],
  [Sincerely, / Kind regards, / Respectfully,], [正式],
)

#tip-box[
  称呼和署名只需要“匹配语域”，不需要花哨。把时间留给正文：每个 bullet point 至少 2 句，最好有一句具体细节或例子。
]

== 语气与语域

*Tone* 是你对收信人的态度（礼貌、感激、关切）；*Register* 是语言的正式程度。TOEFL 邮件题通常期待 *neutral, professional register*：像真实校园或职场邮件，而不是短信，也不是法律文书。

#grid(
  columns: (auto, 1fr),
  column-gutter: 10pt,
  row-gutter: 6pt,
  align: (left + top, left + top),
  [*太随意（会扣分）*], [Slang or abbreviations (“gonna,” “tbh,” “lol”); exaggerated reactions (“OMG that's amazing!!!”); casual fillers (“So yeah, I was thinking…”).],
  [*太正式（也会扣分）*], [Stiff, outdated language (“I am writing to hereby inform you…”); overly indirect phrasing (“It would be my utmost pleasure to…”); letter-style openings (“To Whom It May Concern”).],
  [*刚刚好*], [Clear, polite, everyday professional language; “I wanted to let you know…”, “Would it be possible to…”; contractions are fine (“I'm,” “I'd,” “can't”).],
)

#warning-box[
  *语气错误是最常见的失分之一*。给教授写 “Hey, what's up?” 会显得不专业；给朋友写 “I am writing to respectfully inform you…” 又会显得僵硬。收信人关系决定正式程度：对教授、经理、客服更正式；对同学、朋友可以更自然，但都要礼貌、清楚。
]

== 细节可以编

TOEFL 不检查你的细节是否真实。题目给的是一个情境，你需要在合理范围内补出 *名字、日期、地点、数字、感受、具体做法*。细节越具体，邮件越像真实沟通，也越容易写够字数。

#grid(
  columns: (auto, 1fr),
  column-gutter: 10pt,
  row-gutter: 6pt,
  align: (left + top, left + top),
  [*空泛（分数较低）*], [“I would like to grow some vegetables. I think it would be fun and I could learn a lot.”],
  [*具体（分数较高）*], [“I would love to grow tomatoes and peppers, since those are what my family cooks with most. I also tried growing herbs on my windowsill last summer, so I have a little experience with basil and mint.”],
)

#tip-box[
  把“编细节”想成填空：题目给骨架，你补上真实的人会写的具体信息。比如“上周五的培训”“晚上 7 点后不看邮件”“3 个新员工”“本周五之前回复”。
]

#warning-box[
  *不要照抄题目*。官方 0 分档明确包括“几乎全抄题目、没有原创语言”。即使细节是编的，也要用自己的话回应三个 bullet points。哪怕只剩 2 分钟，写两三句原创的完整句子，也比大段复制题目更有价值。
]

== 五种邮箱任务类型与高频句型

按沟通目的可把邮件题分为五类。识别类型后，可以快速调用对应的句型和结构。

#custom-box(color: navy, icon: "info")[
  *类型 1：Requesting Help or Action（请求帮助或行动）*

  典型 bullet points：说明你的处境 → 说明你具体需要什么 → 提出请求或下一步。常见场景：给教授问课程困难、请朋友帮忙策划活动、询问服务价格与可用时间。
  #list(
    [I'm writing because I could use some help with…],
    [Specifically, what I need help with is…],
    [Would you be available to \[specific action\]?],
    [I'd really appreciate it if you could let me know by \[timeframe\].],
  )
  *过渡*：With that in mind, / Given the situation, / Because of that, / So I was hoping
]

#custom-box(color: navy, icon: "tip")[
  *类型 2：Giving Feedback and Suggestions（反馈与建议）*

  典型 bullet points：描述经历/你喜欢的部分 → 指出问题或可改进之处 → 提出建议。常见场景：演出/餐厅/服务反馈、课程反馈。
  #list(
    [I wanted to let you know how much I enjoyed…],
    [However, I did notice that…],
    [The one area that I think could be improved is…],
    [One idea that might help is…],
  )
  *过渡*：That said, / On the other hand, / Even so, / Alongside that,
]

#custom-box(color: navy, icon: "question")[
  *类型 3：Offering Advice or Perspective（建议与看法）*

  典型 bullet points：回应对方的处境 → 你的看法/利弊分析 → 替代方案或下一步。常见场景：朋友换工作、搬家、做重大决定。
  #list(
    [I can see why you're having a hard time deciding.],
    [In my opinion, \[option\] would be a good choice because…],
    [Something to keep in mind is that…],
    [Have you thought about \[alternative\]?],
  )
  *过渡*：Then again, there's another side to consider. / At the same time, / Regardless of what you choose,
]

#custom-box(color: navy, icon: "info")[
  *类型 4：Recruiting, Inviting, or Recommending（招募、邀请、推荐）*

  典型 bullet points：说明活动/项目 → 需要什么或为什么对方合适 → 邀请参与或请对方加入。常见场景：招募志愿者、邀请同事合作、邀请朋友参加活动。
  #list(
    [I'm writing to let you know about…],
    [The reason I thought of you is that…],
    [Here's what's involved:…],
    [Would you be interested in joining us?],
  )
  *过渡*：Here's where I could use your help. / That's why I'm reaching out. / I immediately thought of you because
]

#custom-box(color: navy, icon: "alert")[
  *类型 5：Navigating Disagreement or Constraints（拒绝、分歧与限制）*

  典型 bullet points：理解对方立场 → 解释你的限制/原因 → 提出折中或替代方案。常见场景：拒绝换班、说明不能改期、与供应商协商。
  #list(
    [I completely understand where you're coming from.],
    [Unfortunately, \[reason\] makes it difficult to…],
    [What I can do instead is…],
    [Would it help if we \[alternative\]?],
  )
  *过渡*：That said, I do want to find a solution. / However, I also want to be honest about… / Still, I want to work with you on this.
]

#tip-box[
  请求类句子多用 *question/conditional* 形式（Would you…? / Could we…? / I was wondering if…），不要用祈使句命令对方。反馈类要 *对事不对人*，把批评说成“可改进之处”。拒绝类先承认对方立场，再简短说明限制，最后马上给替代方案。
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
  [5], [三个点都覆盖且展开具体；句式有变化；语域始终得体；几乎没有错误。], [限时保持；不要因小笔误慌乱。],
  [4], [三个点都覆盖但深度较浅；词汇够用；语域大体得体；少量不影响理解的错误。], [每个点补一个具体细节；避免连续短句，增加句式变化。],
  [3], [三个点都写到但较表面；词汇范围有限；语气偏随意或不确定；有明显拼写/语法错误。], [用具体信息替换 “really important / pretty sure” 这类空话；练高频词拼写；语气匹配收信人。],
  [2], [提到了点但没有展开；词汇很有限；语气不匹配；错误较多。], [先保证每个点都真正回应；练基础句型和核心词汇。],
  [1], [只是勉强提到任务；句子很短、不完整；没有清晰邮件格式；错误频繁。], [练完整句；练称呼—正文—结尾的基本结构。],
  [0], [空白、跑题、几乎全抄题目。], [写自己的话；哪怕只有两三句原创回应也更好。],
)

#warning-box[
  *六个常见错误*：① 漏掉一个 bullet point（最常见、最伤分）；② 语气太随意或太正式；③ 太短或太笼统（80 词以下通常不够）；④ 在称呼/结尾上花太多时间；⑤ 照抄题目而不是回应题目；⑥ 留白。若邮件或讨论题留白，官方评分可能把整个写作部分判为无法评分。
]

#custom-box(color: blue, icon: "info")[
  *范例：公开演讲工作坊反馈（121 词）*

  *题目*：你参加了学校职业中心组织的 public speaking workshop，觉得有帮助，但发现有些主题没覆盖；给协调人 Ms. Nakamura 写邮件：说明最有用的部分 → 指出缺少的主题 → 建议未来工作坊。
  *范文*：
  #quote(block: true)[
    Dear Ms. Nakamura,\
    Thank you for organizing last Friday's public speaking workshop. The section on managing nervousness was especially helpful for me. I have always struggled with anxiety before presentations, and the breathing exercises you demonstrated gave me something practical to try.\
    One area I wish the workshop had covered is how to handle questions from the audience. In my experience, the question period is often the most stressful part, and I think many students would benefit from strategies for responding when they do not know the answer.\
    Would it be possible to offer a follow-up session focused on that topic? I think a shorter, one-hour workshop in April or May would be great timing, since many students have final presentations around then.\
    Thank you again for a wonderful event.\
    Best regards,\
    David
  ]
  *为什么有效*：三个 bullet points 各占一段；语气礼貌、感激、专业；细节（breathing exercises、April/May、final presentations）是编的但自然；用 “One area I wish…” 和 “Would it be possible…” 衔接；约 120 词。
]

#question-box[
  *官方 练习（TOEFL iBT Practice Test 1）*：A new poetry magazine has asked its readers for submissions, and you decided to submit two of your poems. However, you had a problem using the online submission form, and you are not certain that your submissions were received. Write an email to the editor of the magazine. In your email, do the following: Tell the editor what you like about the new magazine. Describe the problem you experienced. Ask about the status of your submissions. Write as much as you can and in complete sentences.
]

== 练习方法与自评

+ *限时写*：#fa-icon("stopwatch", solid: true, size: 0.9em) 7 分钟计时，不看范文、不查词典。
+ *自检三问*：三个 bullet points 都覆盖了吗？语气适合收信人吗？大意是 100–120 词吗？
+ *隔一天再读*：先只看语气，不看语法：像不像一封真实邮件？太随意还是太正式？
+ *三稿练习*：同一道题写三遍：第一遍看句型菜单，第二遍换一批句型，第三遍不看菜单。建议至少 5 道题、共 15 封邮件。
+ *建立自己的短语库*：每个功能选 2–3 个顺手的句型，练到自动化；不要背整本模板。
+ *每周回看*：挑上周写的邮件，先自己改，再对照评分标准或范文，找 1–2 个最值得改的点。

#tip-box[
  自评流程：限时写 → 至少离开 30 分钟 → 按四个维度逐项读 → 每个维度估一个 3/4/5 → 对比“自己估计的档位”和“高一档”的样答 → 只选 1–2 个下次重点。记录几次，你会看到自己反复出现的问题。
]

#info-box[
  *字数与时间口径*：本节结合常见备考建议（邮件 100–120 词；7 分钟）与官方评分指南（0–5 分档、四个评分维度）。个别备考文章写“写作部分约 24 分钟”“邮件 100–150 词”；本书以官方 23 分钟为基准，字数建议作为练习目标而非硬性上限。
]

== 本书分类

#table(
  columns: (auto, 1fr),
  inset: (x: 7pt, y: 5pt),
  stroke: (x, y) => if y == 0 { none } else { 0.5pt + rule },
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { wash } else { white },
  table.header(
    th([分类]),
    th([常见收信人与场景]),
  ),
  [校园学业], [教授、同学、助教；缺课、作业、考试、小组项目、讲座、课程反馈],
  [校园生活], [宿管、房东、维修人员、IT、场馆管理员；住宿、设施、报修、失物],
  [实习与职业], [实习主管、招聘经理、活动组织者、行业嘉宾；申请、感谢、推荐信、研讨会],
  [购物与售后], [客服、店主；网购家具、家电、服装、学校用品、咖啡机],
  [旅行与餐饮], [酒店、餐厅、旅行社、航空公司；预订、投诉、反馈、行程],
  [社区与活动], [公园管理方、社区中心、俱乐部、活动组织者；场地、慈善、课程、志愿服务],
  [邀请与安排], [同学、朋友、同事；约见、学习小组、周末活动、送别会],
)
