#import "@preview/bookly:5.3.1": *
#import "../../utils.typ": *

表格以行列的形式呈现数据，常见内容有人口统计、销售数字、产量数据等。它不像图形那样直观，所有线索都要从标题、行列标题和单位里读出来——先弄清每一行、每一列代表什么，把单位记牢，再去找最高值、最低值、变化最大的格子。

写表格时，重点是把数据描述准确、组织清楚，并作相关比较：谁最多谁最少、谁是谁的几倍、哪些数值随年份上升或保持不变。用 increased / decreased / remained constant / the highest / the lowest 这类词把数据关系和排序说明白，不必把每个格子都念一遍。


==== 六城市地铁系统

#prompt(src: "2026-03")[
  The table below（@六城市地铁系统） gives information about the underground railway systems in six cities.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  table(
    columns: 4,
    table.header([*City*], [*Date opened*], [*Kilometres of route*], [*Passengers per year \
    (millions)*]),
    align: center + horizon,
    [London], [1863], [394], [775],
    [Paris], [1900], [199], [1191],
    [Tokyo], [1927], [155], [1927],
    [Washington DC], [1976], [126], [144],
    [Kyoto], [1981], [11], [45],
    [Los Angeles], [2001], [28], [50],
  ),
  caption: [六城市地铁系统],
)<六城市地铁系统>

#resp(src: "某考生")[
The table shows data about the underground rail networks in six major cities.

The table compares the six networks in terms of their age, size and the number of people who use them each year. It is clear that the three oldest underground systems are larger and serve significantly more passengers than the newer systems.

The London underground is the oldest system, having opened in 1863. It is also the largest system, with 394 kilometres of route. The second largest system, in Paris, is only about half the size of the London underground, with 199 kilometres of route. However, it serves more people per year. While only third in terms of size, the Tokyo system is easily the most used, with 1927 million passengers per year.

Of the three newer networks, the Washington DC underground is the most extensive, with 126 kilometres of route, compared to only 11 kilometres and 28 kilometres for the Kyoto and Los Angeles systems. The Los Angeles network is the newest, having opened in 2001, while the Kyoto network is the smallest and serves only 45 million passengers per year.
]

#appraise(ta:9, cc:9, lr:9, gra:9)[在任务完成方面，概述仅以一句 It is clear that... 便点出三条老线规模大、客流多这一主线，没有堆砌数字，也没有把细节提前透支；主体按老线、新线分组，六座城市的三项数据逐一对应无误。难得的是抓住“老线大、新线小”“东京最短却最忙”两组反差做文章，而非逐个念出十二个格子，这正是关键特征选取的范例。

在连贯与衔接方面，四段排布干净：开头改写题目，概述定调，主体两段一老一新。比较句中 only about half the size of 与 third in terms of size 把巴黎、东京顺次带出，排序与比较合一，信息密度高而不乱。

在词汇运用方面，serve passengers、with 394 kilometres of route、opened in 1863 均贴合地铁这一话题，换到别的图表亦可沿用。可进一步积累以下表达：

- "underground railway systems" → metro networks / underground lines（避免与题目原词完全重复）

- "the number of people who use them each year" → annual ridership / passenger numbers

- "the most extensive system" → the longest network / the busiest line（线路长短与客流多少分开说更准）

在语法多样性与准确性方面，having opened in 1863 与 having opened in 2001 以现在分词完成式作后置定语，把建成时间嵌入叙述而非单列句子；compared to only 11 kilometres... 以过去分词短语引出对照，简洁而清楚。以下句型可供仿写：

- 现在分词完成式作后置定语：The oldest line, having opened in 1863, remains the largest. 例：The earliest network, having opened in the nineteenth century, still carries the most passengers.

- with + 数字 + 单位作伴随说明：..., with 394 kilometres of route. 例：The system is the longest in the country, with over 300 kilometres of track.

- while + 对比分句：While the old lines are extensive, the new ones are far smaller. 例：While London's network is the largest, Kyoto's serves the fewest passengers.

全篇只有客观描述，无一句议论，符合小作文只陈述图中信息的分寸；骨架与语言均堪作范本。]


==== 英格兰威尔士丝绸业

#prompt(src: "2026-06")[
  The table（@英格兰威尔士丝绸业）shows the number of employees and factories producing silk in England and Wales between 1851 and 1901.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  table(
    columns: 5,
    table.header([*Year*], [*Male*], [*Female*], [*Total employees*], [*Factories*]),
    align: center + horizon,
    [1851], [53,964], [76,786], [130,750], [272],
    [1861], [41,936], [67,933], [109,869], [761],
    [1871], [38,102], [53,310], [91,412], [693],
    [1881], [25,766], [32,138], [67,904], [702],
    [1891], [28,689], [30,336], [49,025], [663],
    [1901], [13,375], [25,567], [38,942], [623],
  ),
  caption: [英格兰威尔士丝绸业],
)<英格兰威尔士丝绸业>

#resp(src: "某考生")[
The table provides information about the workforce in silk production, in two countries, England and Wales, over a period of 50 years, starting from 1851.

It is clear that the total number of silk workers in the two countries declined over the period, and that significantly more women were employed than men in this industry. Also, the number of silk manufacturing factories increased over the 50 year period, despite some fluctuations.

In 1851, the silk workforce was at its peak, with 130,750 employees, including 76,786 females and approximately 54,000 males. In contrast, the number of silk factories was at its lowest in 1851, at only 272. However, ten years later, the number of silk factories had almost tripled, reaching 761, while the total number of employees experienced a significant fall of over 20,000 people.

Over the following 40 years, the total number of female and male workers gradually decreased throughout the period, to 25,567 and 13,375 respectively, which resulted in a drop in the total number of employees, at 38,942 in 1901. Meanwhile, the number of silk factories experienced a gradual decline over these 40 years, from 761 in 1861 to 623 in 1901.
]

#appraise(ta:9, cc:9, lr:9, gra:9)[在任务完成方面，概述一口气给出三条关键信息——总雇员数下降、女性雇员多于男性、工厂数先升后降后趋于回落——没有堆砌数字，也没有遗漏主要特征。介绍点明五十年跨度，主体按 1851 年起点与随后四十年分两段，层次分明。数据核对无误：130,750、76,786、约 54,000 男性与 272 座工厂均与表相符；1861 年 761 座接近三倍，a significant fall of over 20,000 也与 130,750 降至 109,869 吻合。作者把"工厂先增后减、雇员持续下降"两条不同步的线分开写，既避免混乱，又让对比更鲜明，关键特征的选取与呈现堪称范例。

在连贯与衔接方面，四段排布标准：开头改写题目，概述定调，主体两段以时间为轴依次推进。starting from 1851、ten years later、over the following 40 years 把半个世纪串成一条线，Meanwhile 引出并行变化，In contrast 标出起点处雇员与工厂的反向走势，每段该往哪走都交代得清楚。分组与时间衔接合一，信息密度高而条理不乱。

在词汇运用方面，almost tripled、gradually decreased、a significant fall of over 20,000 把变化幅度写得准确又有分寸，没有堆砌夸张词；at its peak、at its lowest 与 respectively 的使用也贴合数据描述的需要。可进一步积累以下表达：

- "the number of silk manufacturing factories" → the number of silk mills / silk factories（避免重复 manufacturing，简化搭配）

- "had almost tripled" → nearly trebled / rose to almost three times its 1851 level（倍数表达更凝练）

- "gradually decreased" → declined steadily / fell progressively（近义替换，使变化描述不重复）

在语法多样性与准确性方面，which resulted in a drop in the total number of employees 以非限制性定语从句把变化线因果相连，from 761 in 1861 to 623 in 1901 的介词结构收束数据，句式有层次。以下句型可供仿写：

- with + 数字 + 名词作伴随说明：..., with 130,750 employees, including 76,786 females. 例：The industry began in 1851, with 272 factories and a workforce of over 130,000.

- 分词短语表结果：..., resulting in a drop in the total number of employees. 例：Female employment fell steadily, resulting in a smaller overall workforce by 1901.

- while + 对比分句：..., while the total number of employees experienced a significant fall. 例：While factory numbers rose sharply in 1861, the workforce declined by over 20,000.

全篇只有客观描述，无一句议论，概述总趋势、主体分阶段的框架适合纵向时间变化加内部对比的表格。]

==== 五国消费支出构成

#prompt(src: "2026-05")[
  The table below（@五国消费支出构成） gives information on consumer spending on different items in five different countries in 2002. Percentage of national consumer expenditure by category - 2002.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  table(
    columns: 4,
    table.header([*Country*], [*Food/Drink/Tobacco*], [*Clothing/Footwear*], [*Leisure/Education*]),
    align: center + horizon,
    [Ireland], [28.91%], [6.43%], [2.21%],
    [Italy], [16.36%], [9.00%], [3.20%],
    [Spain], [18.80%], [6.51%], [1.98%],
    [Sweden], [15.77%], [5.40%], [3.22%],
    [Turkey], [32.14%], [6.63%], [4.35%],
  ),
  caption: [五国消费支出构成],
)<五国消费支出构成>

#resp(src: "某考生")[
The table shows percentages of consumer expenditure for three categories of products and services in five countries in 2002.

It is clear that the largest proportion of consumer spending in each country went on food, drinks and tobacco. On the other hand, the leisure/education category has the lowest percentages in the table.

Out of the five countries, consumer spending on food, drinks and tobacco was noticeably higher in Turkey, at 32.14%, and Ireland, at nearly 29%. The proportion of spending on leisure and education was also highest in Turkey, at 4.35%, while expenditure on clothing and footwear was significantly higher in Italy, at 9%, than in any of the other countries.

It can be seen that Sweden had the lowest percentages of national consumer expenditure for food/drinks/tobacco and for clothing/footwear, at nearly 16% and just over 5% respectively. Spain had slightly higher figures for these categories, but the lowest figure for leisure/education, at only 1.98%.
]

#appraise(ta:9, cc:9, lr:8.5, gra:9)[在任务完成方面，三段紧凑：介绍交代国别与年份，概述以一句点出食品饮料烟草占比最高、休闲教育最低这两个主要特征，两个主体段一段写高值、一段写低值，信息分组清楚，没有遗漏关键点，也无图外推断。数字精确到小数位，土耳其 32.14%、爱尔兰 nearly 29%、意大利 9%、西班牙 1.98% 均与表一致；概述那句 leisure/education has the lowest percentages 逐国核对也站得住——五国休闲教育的占比都低于本国服装鞋类，说明作者确实读了表，而非凭印象落笔。写高值时各挑一个代表，写低值时用瑞典的两项最低与西班牙的休闲教育最低，没有平均用力。

在连贯与衔接方面，三段按"介绍—概述—高值—低值"铺开，主体两段以 On the other hand、It can be seen that 衔接，高值段里 high in、also highest、while 把土耳其、意大利顺次带出，低值段里 lowest、slightly higher、but the lowest 形成递进对照；just over、slightly higher、only 这些限定词把主次拉开，短短两段既有信息量又不显堆砌。

在词汇运用方面，went on、higher in、It can be seen that 通顺自然，the largest proportion of consumer spending 与 percentages of national consumer expenditure 也贴合消费支出这一话题。可进一步积累以下表达：

- "went on food, drinks and tobacco" → was spent on food, drinks and tobacco（spending 作主语时搭配更正式）

- "noticeably higher" → significantly higher / markedly higher（程度词更典型，noticeably 偏口语）

- "just over 5%" → a mere 5%（强调极低占比，仅用于最低值）

在语法多样性与准确性方面，while expenditure on clothing and footwear was significantly higher in Italy, at 9%, than in any of the other countries 以比较级加 than 引导范围，把意大利服装鞋类支出与其余四国拉开；with...at... 的介词短语插入数据，句式紧凑。以下句型可供仿写：

- 最高级 + 介词短语引出数值：The largest proportion was in Turkey, at 32.14%. 例：The highest figure was recorded in Ireland, at nearly 29 per cent.

- while + 比较级对比：..., while expenditure on clothing was higher in Italy than elsewhere. 例：While Turkey led in food spending, Italy had the highest share for clothing.

- It can be seen that + 主语 + 谓语：It can be seen that Sweden had the lowest percentages. 例：It can be seen that Spain recorded the smallest share for leisure and education.

通篇没有议论和图外信息，抓住"最高在哪、最低在哪、各国怎么比"这条主线组织，是静态表格的稳妥写法。]


==== 三年龄组电视节目偏好

#prompt(src: "2026-04")[
  The table below（@三年龄组电视节目偏好） shows a survey on the preference of three age groups for different TV programmes in a European country in 2012.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  table(
    columns: 4,
    table.header([*TV Programs*], [*11-15*], [*15-20*], [*21-25*]),
    align: center + horizon,
    [Cartoon], [29%], [18%], [4%],
    [Features Film], [18%], [23%], [20%],
    [News], [6%], [19%], [23%],
    [Soap Opera], [17%], [12%], [19%],
    [TV Dramas], [8%], [10%], [13%],
    [Sports], [22%], [18%], [21%],
  ),
  caption: [三年龄组电视节目偏好],
)<三年龄组电视节目偏好>

#resp(src: "某考生")[
The table shows the percentages of people who watched different television programs in a European country in 2012. The data is split into three different age categories (11-15, 15-20, 21-25).

Overall, feature films and sports programs were quite popular amongst all age groups and attracted similar percentages of viewers. Meanwhile, news programs and cartoons showed the biggest disparity in the percentages of viewers from the different age groups.

The biggest similarities between the three groups can be seen in the percentages of people who viewed feature films and sports programs. Both programs attracted approximately 20% of viewers from each age group. TV dramas also saw similar percentages from each group, at around 10%.

The biggest differences between viewing preferences of all the age groups were in cartoons and news programs. 29% of 11-15-year-olds watched cartoons, compared with only 4% of 21-25-year-olds. In contrast, 23% of 21-25-year- olds watched news programs, compared to only 6% of 11-15-year-olds. Additionally, while soap operas attracted similar percentages of 11-15-year-olds and 21-25-year-olds (17% and 19%), only 12% of 15-20-year-olds viewed them.
]

#appraise(ta:8, cc:8, lr:8.5, gra:8.5)[在任务完成方面，四段齐整：概述点出"特征电影与体育在三个年龄组都较受欢迎、卡通与新闻占比差异最大"两组主要特征，主体两段分述相似与差异，选点合理。卡通 29%→4% 一降、新闻 6%→23% 一升抓得准，肥皂剧 17/12/19 也点到了，数据均与表相符，没有遗漏关键点，也无无据推断。唯一要改的是概述里那句 the biggest similarities 偏泛：similarities 表示"相似之处"，若强调数值接近，the closest similarities 更贴切；disparity 一词在表格里显得过重，换成 variation 或 differences 更合分寸，这两处属词汇层面的斟酌，但不影响概述抓准主线。

在连贯与衔接方面，开头交代调查与年龄分组，概述用 Overall 定调，Meanwhile 引出差异；主体两段以 The biggest similarities... 与 The biggest differences... 对仗开头，In contrast、Additionally 把三组对比串起来，段落分工清楚。但 Meanwhile 放在概述里表并列略生硬，换成 Similarly 或删去更自然；compared to 反复出现，且与 compared with 混用，可穿插 against、whereas 换着用，句式也就更有变化。

在词汇运用方面，attracted similar percentages、saw similar percentages、the biggest disparities 等搭配基本到位，compared with / compared to 也能引出对照。可进一步积累以下表达：

- "disparity" → variation / difference（描述占比差距时更常用，disparity 语气偏重）

- "the biggest similarities" → the closest similarities（说数值接近，不说相似"最大"）

- "viewed" → watched（与前文 watched 一致，避免同义反复）

在语法多样性与准确性方面，29% of 11-15-year-olds watched cartoons, compared with only 4% of 21-25-year-olds 以过去分词短语引出对照，简洁清楚；while soap operas attracted similar percentages... 用 while 引导让步式对比，把三组数据并置。以下句型可供仿写：

- 数据 + compared with + 数据：29% of 11-15-year-olds watched cartoons, compared with only 4% of those aged 21-25. 例：18% of teenagers chose news, compared with 23% of young adults.

- while + 对比分句：While soap operas attracted similar shares of two groups, only 12% of 15-20-year-olds viewed them. 例：While cartoons were most popular among the youngest, news led among the oldest.

- see + 数字 + 介词短语：TV dramas also saw similar percentages from each group, at around 10%. 例：Sports saw a steady share across all three age groups, at about 20%.

另外 21-25-year- olds 的断词要连写成 21-25-year-olds，属抄写规范，须修正。整体信息覆盖与结构到位，修掉用词与衔接的瑕疵即可。]


==== 四国石油产量

#prompt(src: "2026-01")[
  The table below（@四国石油产量） shows daily oil production in 4 countries from 2000 to 2004.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  [
    #align(right)[(barrels per day)]
    #table(
      columns: 6,
      table.header([], [*2000*], [*2001*], [*2002*], [*2003*], [*2004*]),
      align: center + horizon,
      [*Nigeria*], [205,000], [201,000], [190,000], [210,000], [213,000],
      [*Chad*], [0], [0], [0], [8,000], [50,000],
      [*Congo*], [275,000], [234,000], [222,000], [215,000], [203,000],
      [*Somalia*], [5,000], [8,000], [17,000], [21,000], [50,000],
    )
  ],
  caption: [四国石油产量],
)<四国石油产量>

#resp(src: "某考生")[
The diagram illustrates the daily production of oil in four countries during the period between 2000 and 2004. Overall, Congo was the leading producer of oil per day during the five-year period, while Chad produced the least amount of oil per day over the same period. Meanwhile, the amount of oil generated per day each year in Congo decreased over time, while the opposite was true for that of other countries.

Starting with 205,000 barrels per day in 2000, Nigeria's daily oil production slightly fluctuated around 200,000 to end up at 213,000 barrels per day in 2004. In contrast, Congo's oil production figures were the highest in the first year of the period at 275,000 barrels per day, however, gradually decreased over the years to reach 203,000 barrels per day in 2004.

It can also be seen that Somalia produced 5,000 barrels of oil each day in 2000, but later boosted its daily production capability considerably to 10 times more barrels per day in 2004. Finally, oil production in Chad did not begin until 2003, generating 8,000 barrels per day, sharply increasing to 50,000 barrels per day in 2004.
]

#appraise(ta:8, cc:8, lr:7.5, gra:8.5)[在任务完成方面，文章四段：首段改写题目，接着用 Overall 领出概述，主体两段把尼日利亚和刚果、索马里和乍得配对展开。数据与原表逐格吻合，没有臆造数字；概述不堆数字，细节段只挑首尾两年和关键转折，没有逐行念表，最高值与乍得从零起步两个关键都点到了，全文只有描述没有议论。但概述的严谨性要改：Congo was the leading producer... during the five-year period 把动态写成静态——刚果从 275,000 一路降到 203,000，2004 年被尼日利亚的 213,000 反超，说"全程领先"只说对了一部分；可改为 Congo was the largest producer for most of the period, although Nigeria overtook it in 2004，或 Congo consistently reduced its output and was eventually surpassed by Nigeria。同理，the opposite was true for that of other countries 把三国打包说成"相反"也太笼统：尼日利亚先降后升（205,000 → 190,000 → 213,000），索马里从 5,000 的低位逐年涨，乍得到 2003 年才有产出；概述补上"尼日利亚期末反超"和"乍得从零起步"，主要特征就齐了。

在连贯与衔接方面，Meanwhile、In contrast、Finally 各自管住对比和顺序，路标词用得克制，配对展开让四国两两成线。但两处衔接可微调：In contrast 后接的是刚果"产量最高但逐年下降"，它与尼日利亚的小幅波动更多是差异而非对立，换成 By comparison 更贴切；It can also be seen that... 略显机械，不如直接写 Somalia, by contrast, increased steadily...，更简洁地把对比接住。

在词汇运用方面，fluctuated、gradually decreased、sharply increasing 把变化幅度写得有分寸，barrels per day 贯穿全篇也扣住石油产量这一话题。但词汇是 LR 停在 7.5 的主要原因，几处搭配须替换：

- "The diagram illustrates" → The table shows（图是 table，不是 diagram）

- "oil generated" → oil produced / daily oil output（描述产量用 produced 或 output）

- "boosted its daily production capability considerably to 10 times more barrels" → rose tenfold to 50,000 barrels a day（10 times more 有歧义，也可说 ten times the 2000 figure）

- "produced the least amount of oil per day" → had the lowest output（更简洁的搭配）

另外 barrels per day 全篇反复出现，可穿插 the figure、daily output 换着用。这些搭配单个看不算错，攒在一起就把词汇分压住了。

在语法多样性与准确性方面，Starting with 205,000 barrels per day in 2000... to end up at 213,000 以分词结构领起数据变化，句式有层次。但两处语法要改：however 是副词，不能连接两个谓语，Congo's oil production figures were the highest..., however, gradually decreased... 宜改为 but gradually decreased，或写作 before gradually declining to 203,000 barrels by 2004；末段 generating 8,000 barrels..., sharply increasing to 50,000... 两个分词短语连用拖沓，收成 starting at 8,000 barrels in 2003 and rising sharply to 50,000 the following year 更干净。以下句型可供仿写：

- 现在分词短语作状语：Starting at 5,000 barrels per day, Somalia's output rose steadily. 例：Beginning at a low base, Chad's production grew sharply after 2003.

- before + 动名词表先后：..., before gradually declining to 203,000 barrels by 2004. 例：Congo's output fell year on year before ending at 203,000 barrels.

- 倍数表达：...rose tenfold to 50,000 barrels a day. 例：Somalia's daily output increased tenfold over the five-year period.

还有 slightly fluctuated 形容尼日利亚从 190,000 回升到 213,000，语气偏轻，换成 dipped before recovering 更贴切。改掉这些，丢掉的 0.5 分基本能拿回来。]
==== 四国人口与经济

#prompt(src: "2026-01")[
  The table below（@四国人口与经济）shows data on the demographics of four nations.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  table(
    columns: 4, 
    table.header([], [*Population*], [*GDP Per Capita (\$USD)*], [*Average Life Expectancy*]),
    align: center + horizon,
    [*China*], [1,357,000,000], [6,807], [75.2],
    [*Russia*], [143,986,000], [14,987], [72.3],
    [*USA*], [318,875,000], [53,681], [69.2],
    [*UK*], [64,937,000], [41,787], [81.5],
  ),
  caption: [四国人口与经济],
)<四国人口与经济>

#resp(src: "某考生")[
The table provides key information about the population, gross domestic product per person and life expectancy in four different countries.

Overall, there are two very noticeable features. Firstly, China has by far the highest number of citizens, but they have the lowest economic output per person out of the four powers. Secondly, the United States has the highest earnings, but the lowest life expectancy.

China has the highest number of people with around 1.3 billion citizens, however, the average person only produces \$6,807 and the Chinese average age upon death is 75.2 years. This is in contrast with the USA where people earn, on average, nearly 10 times more than a normal man or woman from China. Despite this, Americans live significantly shorter lives at just 69.2 years.

The United Kingdom has the lowest population of the four countries with just under 65 million, but notably has the second highest GDP and the highest life expectancy with \$41,787 and 81.5 years respectively. Russia has a population of nearly 144 million and a relatively low GDP per capita of nearly \$15,000.
]

#appraise(ta:7.5, cc:8, lr:7, gra:7.5)[在任务完成方面，四段规整：介绍改写题目，概述抓出"中国人口最多而人均 GDP 最低、美国收入最高而预期寿命最短"两组反差，主体两段按国别展开。数据基本照抄：中国 1.3 billion、\$6,807、75.2 岁，美国 53,681、69.2 岁，英国 just under 65 million、\$41,787、81.5 岁，俄罗斯 nearly 144 million、\$15,000，均与表相符，没有遗漏关键点，也没有无据推断。但有一处不难改的错：nearly 10 times more 与数字不符，53,681 对 6,807 约八倍，说 nearly eight times as much 更准；这是数据核对上的硬伤，须订正。

在连贯与衔接方面，Firstly、Secondly 在概述里把两组反差并列带出，This is in contrast with the USA 与 Despite this 在主体段里承接中美的对照，Despite this 又转回预期寿命的比较，转折词指向清楚；主体按国别成段，分组明确。

在词汇运用方面，by far the highest、the lowest economic output per person 等表达程度到位，life expectancy、GDP per capita 等术语也扣住人口与经济这一话题。但 LR 停在 7，主要因几处直译不够地道，须替换：

- "gross domestic product per person" → GDP per capita（标准经济术语）

- "the average person only produces" → GDP per person stands at（图表描述不写"生产"）

- "the Chinese average age upon death" → life expectancy in China（寿命的规范说法）

- "a normal man or woman from China" → the Chinese counterpart（省掉一串赘语）

在语法多样性与准确性方面，but、Despite this 等转折把中美两组反差连成一条线，句式有基本变化。但 however 不能直接连接两个谓语：China has..., however, the average person only produces... 宜改成 but，或拆成两句。以下句型可供仿写：

- 最高级 + but + 最低级反差句：China has by far the largest population, but the lowest GDP per capita. 例：The USA has the highest earnings, but the shortest life expectancy.

- 倍数比较 + as much as：Americans earn nearly eight times as much as the Chinese on average. 例：Russia's GDP per capita is about twice as high as China's.

- with + 数字 + 并列数据：..., with \$41,787 and 81.5 years respectively. 例：The UK had the second highest GDP and the longest life expectancy, with \$41,787 and 81.5 years respectively.

信息完整，把倍数、术语和这处衔接修顺就好。]

==== 纽约市人口变化

#prompt(src: "剑20-1")[
  The first table below（@纽约市人口变化）shows changes in the total population of New York City from 1800 to 2000. The second and third tables show changes in the population of the five districts of the city (Manhattan, Brooklyn, Bronx, Queens, Staten Island) over the same period.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  //image("/res/纽约人口与城区变化.png", width: 70%),
  image("../../images/纽约人口与城区变化.png", width: 70%),
  caption: [纽约市人口变化])<纽约市人口变化>

#resp[
The population of New York City has increased greatly. It had around 80 thousand residents in the year 1800. The population skyrocketed to over 3 million in 1900, then to just above 8 million in 2000.

If we breakdown the increase into the different districts, a pattern emerges: that of the bulk of the population flowing out of Manhattan to the other districts (Brooklyn, Bronx, Queens, and Staten Island), proportionally speaking. Specifically, in 1800, the population of Manhattan accounted for 76% of all population in New York. That number decreased to 54% in 1900, and then to only 19% at the turn of the century.

In absolute terms however, the trend is less clear. Manhattan's population went up from 60 thousand in 1800 to 1,850 thousand in 1900, then down again to 1,588 thousand in 2000. In the same period, the population in the other 4 cities had been increasing steadily. It is apparent that the rate at which people had been moving out of Manhattan was increasing from 1900 to 2000, even as the overall population increase had somewhat slowed.]

#appraise(ta:7, cc:7, lr:6.5, gra:7)[在任务完成方面，三段写法：首段给全市总量，后两段分别从占比和绝对数拆曼哈顿与其他区，层次清楚。全市数字虽对上了——79,216 约等于 around 80 thousand，3,437,202 是 over 3 million，8,009,185 是 just above 8 million——但 increased greatly 说得太泛，从约 8 万到 800 万是百倍增长，换成 rose about a hundredfold 更贴切。第三段曼哈顿 2000 年写成 1,588 thousand 是硬伤：这个数其实接近 1900 年"其他区"的 1,587,109；表里曼哈顿 2000 年是 1,538,096，应改为 about 1.54 million。更值得改的是推断：the bulk of the population flowing out of Manhattan、rate at which people had been moving out was increasing 都暗示了人口迁移，表里只有占比从 76% 降到 19%，并没有迁移的证据，写成 a shrinking share of the city's population lived in Manhattan 才准确。TA 停在 7，正是数据误写与无据推断所致。

在连贯与衔接方面，三段按"总量—占比—绝对数"推进，Specifically、In absolute terms however 标出两种视角的切换，路标清楚。但 proportionally speaking、In absolute terms however 略显冗余，可简化为 in relative terms、In absolute terms；衔接本身并无大碍，主要问题在推断把占比变化说成了迁移，属任务完成层面的失实。

在词汇运用方面，skyrocketed、the bulk of the population、proportionally speaking 等词写出了增长的幅度与占比的消长，bulk、share 也扣住人口这一话题。但 LR 停在 6.5，几处措辞须调整：

- "breakdown" → break the increase down（breakdown 是名词，"把增长拆开"要用动词短语）

- "proportionally speaking" → in relative terms（更简洁常用）

- "the other 4 cities" → the other four districts（表里是城区，不是城市）

- "had been increasing" → increased（过去完成进行偏重，一般过去时即可）

在语法多样性与准确性方面，a pattern emerges: that of the bulk of the population flowing out... 以冒号引出同位语，句式有变化；even as the overall population increase had somewhat slowed 用 even as 引出让步，把两线并置。以下句型可供仿写：

- 占比表达：Manhattan accounted for 76% of the city's population in 1800. 例：The district accounted for just 19% of residents by 2000.

- 分词短语作后置定语：a shrinking share of the city's population lived in Manhattan. 例：A growing proportion of residents lived in the outer districts.

- even as + 让步从句：..., even as the overall population increase had somewhat slowed. 例：The share fell steadily, even as the total population continued to rise.

把数字、推断和这几处措辞一起修实，分数才上得去。]

==== 欧洲澳洲交换学生

#prompt(src: "2026-02")[
  The two tables below（@欧洲澳洲交换学生） show the number of exchange students from universities in Europe to Australia between 2007 and 2009.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../../images/欧洲澳洲交换学生人数.png", width: 75%),
  caption: [欧洲澳洲交换学生],
)<欧洲澳洲交换学生>

#resp(src: "某考生")[
Information is presented in two tables which compare the number of students exchanging between universities in Europe and Australia in two different years (2007 and 2009).

Overall, it can be clearly seen that the popularity of exchange students from universities in Europe to Australia is more than that of exchange students from Australia universities to universities in Europe in both years.

Turning to the first main feature in the first table, a modest 27 students in Germany joined the exchange program to universities in Australia in 2007. The figure for exchange students from Germany to Australia then soared to a precise 63 in 2009. On the other hand, there was a decrease of an exact 5 people in the figure for exchange students from universities in the United Kingdom to universities in Australia, from 31 people in 2007 to 25 people in 2009. Nevertheless, the number of exchange students in Netherland remained unchanged at an exact 36 in both 2007 and 2009.

Focusing further on another main feature in the second table, each of 32 students from universities in the United Kingdom and Netherland exchanged to universities in Australia in 2007. In 2009 the number of exchange students from the United Kingdom and Netherland fell to a modest 23 and 18 respectively. On the contrary, there was a substantial rise of 21 people in the figure for exchange students from France to Australia, from an exact 37 people in 2007 to a precise 58 people in 2009.

The last key point to note is the total number of exchange students in both tables. There were 189 and 226 exchange students from universities in Europe to Australia universities in 2007 and 2009 respectively. On the other hand, the figure for students exchanging from Australia to Europe was remained stable at a modest 152 in both years.
]

#appraise(ta:7, cc:7, lr:7, gra:6.5)[在任务完成方面，结构完整：介绍交代两张表，概述比较两个方向的总量，主体按表展开。配图换成双表后，概述那句 Europe to Australia 多于反向是成立的：186/226 对 152/152。但正文有几处把两张表的数据串了：法国写成 37→58，那是第二张（澳洲到欧洲）的数，第一张（欧洲到澳洲）实际是 61→60；结尾总数写 189，表里是 186。这两处是硬伤，必须改。素材分配也乱：第一段写欧洲到澳洲的德国、英国、荷兰，第二段又回头写英国、荷兰，再跳到法国；可按国别各自成线，不必分什么"主特征"。TA 停在 7，主要就是数据串表与分组交叉这两点。

在连贯与衔接方面，Overall、Turning to the first main feature、Focusing further on another main feature、The last key point to note 串起概述与主体，衔接词齐备；但"主特征"式的导入与按表分段却造成国别交叉，英国、荷兰在第一段和第二段重复出现，读者要来回跳表。CC 停在 7，问题不在缺路标，而在分组逻辑：应改为按国别成线，每段只交代一国在两个方向的数据，避免反复回表。

在词汇运用方面，soared、a substantial rise、remained unchanged 把增减与持平写得准确，exchanging between、the number of exchange students 也扣住交换生这一话题。但最该收拾的是那串程度词，LR 停在 7 与此直接相关：

- "a modest 27 students" → just 27 students（modest 在这里略做作）

- "soared to a precise 63" → rose to 63（precise 可删，数字本身已精确）

- "in Netherland" → in the Netherlands（国名要写全）

- "On the contrary" → By contrast（前者多用于反驳，这里只是对比）

modest、precise、exact 全篇堆得太多，只留必要的即可。

在语法多样性与准确性方面，there was a decrease of an exact 5 people... from 31 to 25 与 there was a substantial rise of 21 people... from 37 to 58 以 there be + 变化量 + from...to... 的句型展开数据，是图表写作的常见句式。但 was remained stable 是错的：remain 不及物，去掉 was，改为 remained stable。以下句型可供仿写：

- there was + a rise/decrease of + 数字：There was a substantial rise of 21 students from France. 例：There was a modest increase of 5 students from Germany in 2009.

- from...to... 数据变化：The figure rose from 31 in 2007 to 25 in 2009. 例：Numbers from the Netherlands fell from 36 to 18 over the same period.

- remain + 形容词 / 数字：The number remained unchanged at 36 in both years. 例：The total from Australia remained stable at 152 in 2007 and 2009.

数字和方向先修实，文章才立得住。]
