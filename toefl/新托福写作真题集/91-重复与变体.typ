#import "lib.typ": *

= 题目重复与变体说明

#lead[
  对原 112 道题（60 道邮件题 + 52 道学术讨论题）做了标题与题干文本的相似度检查：*没有发现完全相同的重复条目*。同一道题在不同考期重复出现时，已经在日期栏合并为一条。后续 题库 核对又确认一道回收活动类条目与 Recycling Awareness Event 为同一题，已合并到后者；本书现为 111 题（59 邮件 + 52 讨论）。下面列出的是最容易被视为“重复”的同场景或同话题变体；它们保留为不同题目，因为任务要求、收信人或考期不同。
]

#{ set par(justify: false)
  table(
  columns: (auto, 1fr, 1.6fr),
  inset: (x: 7pt, y: 6pt),
  stroke: (x, y) => if y == 0 { none } else { 0.5pt + rule },
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { wash } else { white },
  align: (left + top, left + top, left + top),
  table.header(
    th([类型]),
    th([题目]),
    th([关系与区别]),
  ),
  [邮件 · 缺课/笔记], [Missed Biology Lesson / Missed Biology Lecture / Request for Class Notes], [同一场景：缺课、向同学要笔记。第一题是缺生物课并请同学讲内容；第二题是缺生物讲座、向 Maria 要笔记并约时间；第三题是缺课、向 Jessica 要笔记并提出回报。],
  [邮件 · 线上家具], [Damaged Furniture / Online Furniture — Overall Satisfied], [都是网购家具问题。前者是运输损坏、要求换货或退款；后者是整体满意但部分有问题、要求给方案。],
  [邮件 · 商品退换], [New Dress Quality Problem / Shoe Exchange Request], [都是商品质量问题并要求换货或解决。前者是裙子，后者是鞋子，且后者需要说明购买时间与地点。],
  [邮件 · 职业/沟通活动], [Career Development Conference / Communication Skills Seminar — Inquiry / Professional Development Seminar], [都是职业或沟通类活动。第二题是询问是否参加；第一、三题是会后感谢并要资源。第一题与第三题最接近，但活动类型与来源日期不同。],
  [邮件 · 酒店], [Hotel Feedback / Hotel Dissatisfaction / Hotel Booking Correction], [都是酒店场景。第一题是入住反馈并让住宿更安静；第二题是不满意并要求补偿；第三题是预订信息更正并询问设施。],
  [邮件 · 餐厅], [Restaurant Service Feedback / Restaurant Menu Suggestions], [都是餐厅反馈。前者是服务问题；后者是菜单建议。],
  [讨论 · 社交媒体与教育], [Social Media and Learning / Social Media Platforms as Educational Tools], [同一核心问题：社交媒体能否有效用于教育。前者是较早的简短版本；后者是较完整的版本，还明确提到虚假信息、隐私与数字鸿沟。],
  [讨论 · 从众/社会规范], [Conformity — Helpful or Harmful? / Social Norms — Positive or Negative?], [同一核心辩论：从众或社会规范是帮助还是限制个人。两题的教授措辞与学生发言不同。],
  [讨论 · 广告], [Advertising and Consumer Behavior / Advertising — Positive or Negative?], [都问广告的影响。前者要求结合一个具体广告并判断其影响；后者问广告对社会的总体影响。],
  [讨论 · 个性化], [Personalized Services Based on User Data / Personalization and Brand Loyalty], [都涉及个性化。前者问基于用户数据的个性化服务的利弊；后者问个性化是否能建立品牌忠诚度。],
  [讨论 · 环境责任], [Environmental Protection: Factories vs. Individuals / Climate Change: Individual Action vs. Policy], [都涉及个人与系统。前者问谁应承担更多环保责任；后者问哪种方式更有效应对气候变化。],
  [讨论 · 教学法], [Project-Based Learning vs. Lecturing / Group Discussion vs. Traditional Lecture], [都对比讲授。前者是项目式学习 vs 讲授；后者是小组讨论 vs 讲授。],
)
}

== 检查方法与结论

检查使用标题相似度，以及题干词袋的 Jaccard 相似度和词序列相似度。最高的一对是 New Dress Quality Problem 与 Shoe Exchange Request，词序列相似度约 0.62；其次是 Online Furniture — Overall Satisfied 与 New Dress Quality Problem，约 0.59。它们都是“商品问题 → 提出解决方案”的同场景变体，不是逐字重复。

结论：原 112 题中没有完全相同的重复条目；同一道题的多考期记录已合并。后续 题库 核对确认回收活动类的两条记录为同一题，已合并。上面列出的变体保留，是因为它们对应的任务要求或考场措辞不同，适合作为同一场景下的不同练习。
