#import "@preview/bookly:5.3.1": *
#import "../utils.typ": *
#import "../charts.typ": *


#show: chapter.with(
  title: [大作文真题库],
  abstract: [
    本附录的50道学术类大作文题目来自从三个公开真题库抓取的*近年真实考试回忆*。这些真题库的基本情况如@真题数据源 所示。合并去重并筛选2023年1月以来共455道真题，受篇幅限制从中再抽选50道进入本附录。为了让这批题目兼具代表性和时效性，*按真题自身的分布配额抽样，不做人为均衡*。

    #figure(
      table(
        columns: 3,
        table.header(
          align(center)[来源],
          align(center)[题库覆盖日期],
          align(center)[说明],
        ),
        [koolearn],
        [2019.1 -- 2026.11],
        [雅思真经，覆盖当季考试真题与真题回忆。],
        [ieltsactualtests],
        [2021.1 -- 2026.7],
        [按月归档的考场回忆，每题标注考试日期。],
        [ielts-blog],
        [2008.10 -- 2026.5],
        [考生回忆，标题注明国家与月份。],
      ),
      caption: [三个真题数据源],
      placement: none,
    )<真题数据源>
  ],
)


== 数据分析

通过观察这455道真题，我们可以得到一些启示。不妨写个“小作文”来分析一下。

从题型维度看（@大作文题型分布），*观点题（Do you agree or disagree?）与讨论题（Discuss both views）合计约 69\%，是最常见的两类*。三分之二的大作文属于这一类，意味着把"审题 + 立场 + 两段论证"练扎实，就能覆盖大多数考场。利弊题约占五分之一，是需要单独练的一类。至于解决方案类与双问题类，它们合计不足 13\%，是相对罕见的题型。但值得注意的是2026年双问题类占比明显回升（8 道 / 72 道），提示这一题型正在变多。

#figure(
  bar-chart(
    ("观点类", "讨论类", "利弊类", "解决方案类", "双问题类"),
    (36.7, 32.1, 19.3, 7.7, 4.2),
    ylabel: [占比（\%）],
    width: 12cm,
  ),
  caption: [近年大作文题型分布（n = 455）],
  placement: none,
)<大作文题型分布>

从话题维度看（@大作文话题分布），*社会生活类一枝独秀*，占 37.4\%。所谓社会生活，涵盖的是工作、健康、饮食、家庭、犯罪、消费、交通、储蓄这类贴着日常生活的话题——换句话说，考官最爱的是你一定写得出来的题目。它和观点题重合度高，所以最常出现的其实是"社会生活 + 观点题"这一组合（68 道，占 14.9\%）。教育与媒体分列二三位，各约一成多。科技与城市化并驾齐驱，各约 5\%。而*环境类最少*，约 3\%——这与直觉相反。环境话题在教材和范文里出现的频率远高于它在真实考场上的出现频率。考官这类题目出得少，说明以环境类范文为主背下来的「话题模板」，其适用范围比想象中小。

#figure(
  bar-chart(
    ("社会生活", "教育", "媒体", "科技", "城市化与全球化", "环境"),
    (37.4, 12.5, 9.7, 5.3, 4.6, 3.3),
    ylabel: [占比（\%）],
    width: 12cm,
  ),
  caption: [近年大作文话题分布（n = 455）],
  placement: none,
)<大作文话题分布>

最后来看看题型与话题的交叉（@大作文题型话题交叉表）。*最热门的组合是"观点类 + 社会生活"*，68道；其次是"讨论类 + 社会生活"45道和"讨论类 + 教育"24 道。越靠近左上角越常出现，越靠近右下角越罕见——环境类只和观点类（8 道）搭配得自然，和方案 / 双问类的组合总共只有 2 道。

也就是说，*"观点类 + 社会生活"和"讨论类 + 社会生活"这两个组合覆盖了真题池里四分之一的题量，把它们练好是效益最高的*；环境、科技、城市化则属于"偶尔遇到，按题型套路应对即可。

#figure(
  table(
    columns: 7,
    table.header(
      align(center)[题型＼话题],
      align(center)[社会生活],
      align(center)[教育],
      align(center)[媒体],
      align(center)[科技],
      align(center)[城市化],
      align(center)[环境],
    ),
    [观点类], [68], [20], [18], [10], [4], [8],
    [讨论类], [45], [24], [13], [9], [6], [4],
    [利弊类], [31], [7], [10], [4], [8], [1],
    [方案／双问类], [26], [6], [3], [1], [3], [2],
  ),
  caption: [近年大作文题型 × 话题交叉表（n = 455）],
  placement: none,
)<大作文题型话题交叉表>


== 真题列表

以下为筛选出的50道大作文真题，按考试日期倒序排列。其中43道来自2026年，7道来自2025年 8月之后。每道原题后面都有“Give reasons for your answer and include any relevant examples from your own knowledge or experience. Write at least 250 words”。为节省篇幅一并省略了。

+ #prompt(src: "2026-11-30")[
  Some people believe that governments should spend more money on preventing accidents and improving public safety rather than supporting recreational activities.

  To what extent do you agree or disagree?
]

+ #prompt(src: "2026-11-30")[
  In many countries, a small number of people earn extremely high salaries. Some people believe that this is good for the country, but others think that governments should not allow salaries above a certain level.

  Discuss both views and give your own opinion.
]

+ #prompt(src: "2026-11-30")[
  Nowadays, people change their appearance by dyeing hair, buying fashionable clothes, wearing makeup, and even undergoing plastic surgery.

  What are the reasons? Do you think it is a positive or negative development?
]

+ #prompt(src: "2026-11-30")[
  Some people think that good health is very important to every person, so medical services should not be run by profit-making companies. Do the advantages of private health care outweigh the disadvantages?
]

+ #prompt(src: "2026-11-30")[
  In some countries, young people are not only richer, but also safer and healthier than ever before. However, they are often less happy.

  What are the reasons for this and what can be done to help?
]

+ #prompt(src: "2026-10-30")[
  Some people think the government should act to change people's lifestyles so that they are healthier, while others believe people should live as they choose.

  Discuss both views and give your opinion.
]

+ #prompt(src: "2026-10-30")[
  As countries develop, their populations tend to live individually or in small family units.

  Why does this happen? What effects does it have on society?
]

+ #prompt(src: "2026-10-30")[
  Some people think museums should attract young people, while others believe they should only serve an educational purpose.

  Discuss both sides and give your own opinion.
]

+ #prompt(src: "2026-10-30")[
  The best way to solve the environmental problems is to increase the price of fuel.

  To what extent do you agree or disagree?
]

+ #prompt(src: "2026-09-30")[
  In some countries, it is illegal for companies to reject applicants based on age.

  To what extent do you agree or disagree?
]

+ #prompt(src: "2026-09-30")[
  The only purpose of advertising is to encourage people to buy more.

  To what extent do you agree or disagree?
]

+ #prompt(src: "2026-09-30")[
  People believe that all parents should attend parenting courses.

  To what extent do you agree or disagree?
]

+ #prompt(src: "2026-09-30")[
  Some people benefit from modern communication technology, but some people still do not have access to it.

  To what extent do you agree or disagree?
]

+ #prompt(src: "2026-09-30")[
  People around the world now watch the same films.

  What are the advantages and disadvantages of this?
]

+ #prompt(src: "2026-08-29")[
  People aim to achieve balance between work and other activities of their lives, but few are able to do this.

  What are the problems in trying to achieve this goal and how these problems can be overcome?
]

+ #prompt(src: "2026-08-22")[
  Nowadays, many people spend less and less time at home.

  What are the reasons and what are the effects of this trend on individuals and on society?
]

+ #prompt(src: "2026-08-15")[
  Many factors motivate people in the workplace. Some people think money is the most important.

  Do you agree or disagree?
]

+ #prompt(src: "2026-08-08")[
  Some argue that it is necessary to prioritise economic development over environmental protection, while others believe that protecting the environment should be the top priority.

  Discuss both views and give your opinion.
]

+ #prompt(src: "2026-08-01")[
  Mathematical skills are more important in real life than communication skills.

  To what extent do you agree or disagree?
]

+ #prompt(src: "2026-07-25")[
  People these days prefer to watch films and TV programmes alone rather than with other people.

  Why is that? Do you think it is a positive or negative development?
]

+ #prompt(src: "2026-07-25")[
  Some people believe that students should acquire working experience during their studies, while others argue that it is better for students to focus on their academic work.

  Discuss both views and give your own opinion.
]

+ #prompt(src: "2026-07-18")[
  Everyday activities cause stress for many people in the modern world.

  Why is this? What are the solutions to this?
]

+ #prompt(src: "2026-07-11")[
  The use of mobile phones is as antisocial as smoking. Smoking is banned in certain places, so mobile phones should be banned in the same way.

  To what extent do you agree or disagree?
]

+ #prompt(src: "2026-07-11")[
  English is now widely used as the main language of education, especially in the education systems of some non-English-speaking countries.

  Do you think it is a positive or negative development?
]

+ #prompt(src: "2026-06-27")[
  The study of ancient culture is not a relevant subject in modern education.

  To what extent do you agree or disagree?
]

+ #prompt(src: "2026-06-20")[
  Some people think it is important to keep and maintain old buildings rather than replacing them with modern buildings.

  To what extent do you agree or disagree?
]

+ #prompt(src: "2026-06-13")[
  Some people say that supermarkets and manufacturers have a duty to reduce the amount of packaging that is used on goods, while others believe that customers should avoid buying goods with a lot of packaging.

  Discuss both views and give your opinion.
]

+ #prompt(src: "2026-06-06")[
  Many countries have laws banning phone use while driving. However, some drivers still violate these regulations by using mobile phones while driving.

  What are the reasons for this behaviour? What are the most effective solutions to this problem?
]

+ #prompt(src: "2026-05-23")[
  Some people believe that cheap and fast transportation is essential for successful international business, while others argue that advanced technology is more important.

  Discuss both views and give your opinion.
]

+ #prompt(src: "2026-05-16")[
  Some people think participating in sports played in teams, like football, is more beneficial, while others think participating in individual sports, like tennis and swimming, is better.

  Discuss both views and give your own opinion.
]

+ #prompt(src: "2026-05-16")[
  Some people think that it is more effective for students to study in a group, while others believe that they should study alone.

  Discuss both views and give your own opinion.
]

+ #prompt(src: "2026-04-26")[
  Some people believe that providing education to prisoners can help reduce crime after they are released.

  To what extent do you agree or disagree?
]

+ #prompt(src: "2026-04-18")[
  Some people think news has no connection to people's lives, so it is a waste of time to read the news in the newspaper and watch television news programmes.

  To what extent do you agree or disagree?
]

+ #prompt(src: "2026-04-11")[
  Some people think governments should spend money on faster means of public transport. However, others think money should be spent on other priorities, such as cost and the environment.

  Discuss both views and give your own opinion.
]

+ #prompt(src: "2026-03-07")[
  Some people believe that improving parents' parenting skills is the best way to reduce the rate of youth crime.

  To what extent do you agree or disagree?
]

+ #prompt(src: "2026-02-28")[
  Many people today are spending more and more time travelling to work or school. Some people believe this is a negative development, while others think there are benefits to spending a long time travelling to work or school.

  Discuss both views and give your opinion.
]

+ #prompt(src: "2026-02-16")[
  Large companies sponsor sports as a way to advertise their products and services. Some people think that this affects sports in a negative way.

  Do you agree or disagree?
]

+ #prompt(src: "2026-02-10")[
  More and more people are choosing to have cosmetic surgery in order to improve their appearance.

  Why is this happening? Do you think this a positive or negative development?
]

+ #prompt(src: "2026-02-07")[
  Some people say the best way for the government to solve traffic congestion is to provide free public transport 24 hours a day and 7 days a week.

  To what extent do you agree or disagree?
]

+ #prompt(src: "2026-01-24")[
  The government should protect culture. Therefore, some people believe that new buildings should be built in traditional styles.

  To what extent do you agree or disagree?
]

+ #prompt(src: "2026-01-22")[
  Some people believe that entertainment, such as games available on portable electronic devices, can be harmful to individuals and society.

  To what extent do you agree or disagree?
]

+ #prompt(src: "2026-01-15")[
  Some people believe that children in the past had an easier life, while others think that life is easier for children today.

  Discuss both views and give your own opinion.
]

+ #prompt(src: "2026-01-10")[
  Research indicates that nowadays some consumers are much less influenced by advertising than in the past.

  What do you think are the reasons for this? Do you think this is a positive or negative development?
]

+ #prompt(src: "2025-12-20")[
  Some people think that to be a great athlete you need an expert coach, while others believe that natural talent is the most important thing.

  Discuss both views and give your own opinion.
]

+ #prompt(src: "2025-12-06")[
  Many businesses regularly bring out new versions of their products, encouraging customers to replace their old items with these new models.

  Do you think this is a positive or negative development?
]

+ #prompt(src: "2025-10-25")[
  Some people believe that only the best students should be rewarded for their academic achievements. However, others think it is more important to recognise students who show progress and improvement.

  Discuss both views and give your own opinion.
]

+ #prompt(src: "2025-10-11")[
  Some people believe that governments should provide financial support for education in the performing arts. However, others argue that this financial responsibility should belong to private companies and the families of the students.

  Discuss both views and give your own opinion.
]

+ #prompt(src: "2025-09-27")[
  Some people say that history has little or nothing to offer, while others say the study of the past helps us understand the present.

  Discuss both views and give your opinion.
]

+ #prompt(src: "2025-09-13")[
  Although modern technology has made international communication very easy, many business people still travel long distances for business meetings. Do the advantages of face-to-face meetings outweigh the disadvantages?
]

+ #prompt(src: "2025-08-23")[
  In modern society, men and women often wear similar clothes.

  What are the reasons for this? Do you think this is a positive or negative development?
]
