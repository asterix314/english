#import "lib.typ": *

= 题库核对

#lead[
  通过ego浏览器中已登录的 新东方在线 会话，读取了“托福26改革新题”写作题库：邮件（labelId 1329）共42题，学术讨论（labelId 1330）共46题。题库中21道邮件题和22道学术讨论题带有参考答案；其余题目的参考答案为空。
]

== 与本书真题重合的题目

把 新东方在线 题库与原112道考场回忆题做了题干文本相似度比对。以下11组相似度在0.42以上，其中9组基本可以确认是同一道题；另2组（Heating System Malfunction、Customer Feedback vs. Innovation）相似度较低，仅作参考。

#{ set par(justify: false)
  table(
  columns: (1fr, auto, auto, auto, 1fr),
  inset: (x: 6pt, y: 5pt),
  stroke: (x, y) => if y == 0 { none } else { 0.5pt + rule },
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { wash } else { white },
  align: (left + top, left + top, left + top, left + top, left + top),
  table.header(
    th([本书题目]),
    th([新东方在线]),
    th([相似度]),
    th([参考答案]),
    th([说明]),
  ),
  [Damaged Furniture], [邮件 #34], [0.82], [无], [Home Comforts家具运输损坏],
  [Missed Biology Lecture], [邮件 #35], [0.75], [无], [缺生物讲座、向Maria要笔记],
  [Unequal Contribution to a Group Project], [邮件 #24], [0.70], [有], [小组项目分工不均；参考答案已加入正文],
  [Apartment Issues], [邮件 #23], [0.67], [有], [公寓问题、房东Mr. Thompson；参考答案已加入正文],
  [Heating System Malfunction], [邮件 #42], [0.43], [无], [暖气故障；人物与任务略有差异],
  [Social Mobility: Education vs. Networking], [学术讨论 #41], [0.87], [无], [社会流动：教育vs人脉],
  [Government Intervention in the Economy], [学术讨论 #26], [0.85], [有], [政府干预经济；参考答案已加入正文],
  [Corporate Transparency], [学术讨论 #25], [0.84], [有], [企业透明度；参考答案已加入正文],
  [Social Media's Impact on Society], [学术讨论 #35], [0.75], [无], [社交媒体的社会影响],
  [Conformity — Helpful or Harmful?], [学术讨论 #38], [0.69], [无], [从众：帮助还是有害],
  [Customer Feedback vs. Innovation], [学术讨论 #32], [0.42], [无], [客户反馈与创新；仅主题相近],
)
}

== 加入正文的4篇参考答案

以下4道题在 新东方在线 题库中有参考答案，已作为第二篇范文或唯一范文加入对应题目，标题标注为“参考范文（题库，非官方）”：

- Apartment Issues ← 新东方在线 邮件 #23
- Unequal Contribution to a Group Project ← 新东方在线 邮件 #24
- Government Intervention in the Economy ← 新东方在线 学术讨论 #26
- Corporate Transparency ← 新东方在线 学术讨论 #25

这些参考答案不是ETS官方答案，也不保证是考场满分范文；个别句子保留了题库原文的语法或表达问题，未做改写。

== 用题库版本替换的“据回忆整理”条目

以下11道题原为“据回忆整理”，现已用 新东方在线 题库的完整英文版本替换题干或师生发言，并统一标注为“回忆整理”：

- 邮件：Printing Services for an Upcoming Play ← 邮件 #27；Yoga Class Time Change ← 邮件 #33；Recycling Awareness Event ← 邮件 #21；Children's Hospital Fundraiser ← 邮件 #22
- 讨论：Assessing Students: Projects vs. Traditional Exams ← 学术讨论 #31；Electronic Tools in Education ← 学术讨论 #28；Social Media's Impact on Society ← 学术讨论 #35；Personalization and Brand Loyalty ← 学术讨论 #24；Conformity — Helpful or Harmful? ← 学术讨论 #38；Historical Figures vs. Social and Economic Conditions ← 学术讨论 #34；Personality: Genetics vs. Environment ← 学术讨论 #23

其中Recycling Awareness Event与另一条回收活动类回忆经新东方在线邮件#21核对为同一题，后者已合并到前者；本书现为111题（59邮件 + 52讨论）。

== 未并入正文的题目

新东方在线 题库中其余题目没有找到与2026年考场回忆的对应关系。它们中有不少是通用托福练习题材，例如Springfield Hotel入住反馈、室友生活习惯、Sam换班、gap year、职场沟通方式、小班教学年龄组等；这些更像练习题库或旧题改编，而不是可核实的2026年考场真题。因此本书没有把它们当作“真题”收入正文。

题库原始抓取数据保存在：

- `data/新东方在线-email.json`（42道邮件题）
- `data/新东方在线-discussion.json`（46道学术讨论题）

如需把整个 新东方在线 练习题库单独整理成一本练习册，可以在这两个JSON的基础上另做一本，并在封面和前言中明确标注“练习题库，非考场回忆”。
