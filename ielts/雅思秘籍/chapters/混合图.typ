#import "@preview/bookly:5.2.0": *
#import "../utils.typ": *

#set figure(placement: auto)


雅思小作文有时会把两张或多张图放在一起，比如柱状图配表格、曲线图配饼图，本节就是这类"多图组合"。这时你要做的，是分别读懂每一块材料，再说明它们之间的联系，而不是孤立地各写一段。

写多图组合，先想清楚每张图的目的和语境，再按逻辑组织：通常 overview 覆盖各自最显著的特征，主体段分别处理不同材料，最后用 while / in contrast / similarly / unlike 这类词把信息连起来。描述每组数据都要准确，并放在整体语境下去解读。


==== 全球用水与两国消耗

#prompt(src: "2026-11")[
  The graph and table below（@全球用水与两国消耗） give information about water use worldwide and water consumption in two different countries.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/全球用水与两国消耗.png", width: 70%),
  supplement: [图],
  caption: [全球用水与两国消耗])<全球用水与两国消耗>

#resp(src: "某考生")[
The charts compare the amount of water used for agriculture, industry and homes around the world, and water use in Brazil and the Democratic Republic of Congo.

It is clear that global water needs rose significantly between 1900 and 2000, and that agriculture accounted for the largest proportion of water used. We can also see that water consumption was considerably higher in Brazil than in the Congo.

In 1900, around 500km3 of water was used by the agriculture sector worldwide. The figures for industrial and domestic water consumption stood at around one fifth of that amount. By 2000, global water use for agriculture had increased to around 3000km3, industrial water use had risen to just under half that amount, and domestic consumption had reached approximately 500km3.

In the year 2000, the populations of Brazil and the Congo were 176 million and 5.2 million respectively. Water consumption per person in Brazil, at 359m3, was much higher than that in the Congo, at only 8m3, and this could be explained by the fact that Brazil had 265 times more irrigated land.
]

#appraise(ta:9, cc:9, lr:9, gra:9)[四段结构完整，是混合图的高分写法。概述把两个最显眼的点都抓住了：全球用水持续增长、农业占比最高，以及巴西人均用水远高于刚果。图和表各讲一件事，作者用两段主体分别处理，再在结尾轻轻连起来，读起来清楚有序。

数据描述很扎实：1900 年农业约 500km³、工业和生活约其五分之一，2000 年农业升到约 3,000km³、工业接近一半、生活约 500km³，都能在图上对上；表格里 176 million、5.2 million、359m³、8m³ 也一字不差。抓住"五倍增长"和"农业始终最大"两条主线来写图，没有把每一年的数值都念一遍，取舍很到位。

值得借鉴的是比较和分寸。much higher than 把巴西和刚果的差距说清，around、just under、approximately 这些限定词让约数更可信，不像在硬凑精确。could be explained by the fact that 把因果轻轻带出，没有展开成长篇议论，符合"可简述但别过度推断"的分寸；巴西灌溉面积是刚果的 265 倍，265 times more 用得有理有据。

语言准确，数据覆盖全面，通篇没有图外信息。遇到"图 + 表"这种材料，像这篇一样先各写各的、再找联系，是最稳的组织方式。]


==== 澳洲观影调查

#prompt(src: "2018-05")[
  The table（@澳洲观影调查）illustrates the percentage of Australians going to the cinema and their frequency from 1994 to 2002, and the line graph presents how many visits were made according to age group.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/澳洲观影调查.png", width: 80%),
  supplement: [图],
  caption: [澳洲观影调查])<澳洲观影调查>

#resp(src: "某考生")[
The table illustrates the percentage of Australians going to the cinema and their frequency from 1994 to 2002, and the line graph presents how many visits were made according to age group.

It is clear that the percentage of cinema attendants increased, while the average number of visits decreased over the period shown. Additionally, all age groups witnessed fluctuations in their figures, and 14-to 24-year-olds were the most frequent cinema visitors.

In 1994, about 67% of the total population went to cinema with about 10.7 times a year. This attendance increased to 72% two years later and then remained stable until 2002, despite a fall of 2% from 1998 to 2000. Meanwhile, the average frequency peak at 11.3 times annually in 1996, but then it stabilized at around 8.3 times.

Initially, the youngest group went to the cinema 12 times yearly, followed by 10 times of those aged 25 to 34. In contrast, the figure for the oldest group was lowest, at only 8 times per year. In 1996, the figures for all groups rose by about 1 time before decreasing by nearly 5 times in 1998. After that, the quantity of visits of each group grew slightly but the most regular visits still belonged to the youngest group, with about 10 times.
]

#appraise(ta:8.5, cc:8.5, lr:8.5, gra:8)[四段齐整，表格和折线图分工清楚：概述点出上座率上升、平均观影频次下降这个反向走势，又带出 14–24 岁组最常去，主要特征抓得准。配图换成 1994–2002 版后，数据全对得上：上座率 1994 年 67%、1996 年升到 72%、1999 年回落到 70% 再回 72%；频次 10.7 起步、1996 年冲到 11.3、之后稳定在 8 出头，14–24 岁组一路领先，都没问题。

语法上有一处要改：frequency peak at 11.3 times 缺冠词又用了动词原形，写成 the average frequency peaked at 11.3 times in 1996。

几处措辞可以收紧：

- percentage of cinema attendants → cinema attendance rate，更简洁；
- all age groups witnessed fluctuations in their figures → figures 可省，witnessed 换成 saw 更平实；
- followed by 10 times of those aged 25 to 34 → followed by 10 times for the 25–34 age group；
- quantity of visits → number of visits，visits 是可数次数；
- went to cinema → went to the cinema，补上冠词。

年代核准、句子理顺后，这篇的描述就没什么可挑了。]

==== 三城市气温与日照

#prompt(src: "2026-11")[
  The line graph and table（@三城市气温与日照）show the average monthly temperatures and annual hours of sunshine in three major cities.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/三城市气温与日照.png", width: 70%),
  supplement: [图],
  caption: [三城市气温与日照])<三城市气温与日照>

#resp(src: "某考生")[
The line graph and the table gives data on average temperatures and yearly hours of sunshine in

London, New York and Sydney.

Overall, the temperature patterns for London and New York are similar with the hottest weather being in July while the highest average temperature in Sydney is in January. The sunshine hours in New York and Sydney are nearly the same and much higher than the figure for London. Looking at the monthly average temperatures in more detail, the changes in temperatures in London and New York show a similarity although the city in North America has warmer summers and colder winters. The average temperatures in both London and New York respectively peak at 23 degrees and 29 degrees in July, whereas January is the month when Sydney experiences the warmest weather with 25 degrees. New York’s temperatures decrease to an average of around 5 degrees in December/January, 3 degrees lower than the figure for London, while Sydney shows the lowest average temperatures in July, reaching just over 15 degrees. As far as sunshine duration is concerned, New York and Sydney have relatively similar averages of 2,535 and 2,473 hours respectively. However, the annualy average number of sunshine hours across London stands at a much lower rate with 1,180 hours per year.
]

#appraise(ta:7.5, cc:8, lr:8.5, gra:8)[结构标准：改写题目、Overview、主体两段（气温、日照）依次展开，Overview 把悉尼和伦敦/纽约的季节错位、纽约悉尼日照远高于伦敦这两点都点到了，符合概述抓最显著特征的要求。气温数据大体吻合：伦敦、纽约七月见顶，悉尼一月最热，纽约冬冷夏热，悉尼七月落在约 16 度、正是全年低点，文中 just over 15 degrees 说得准；日照三城 1,180/2,535/2,473 与表格一致。

细节有两处要修：both London and New York respectively peak at 23 degrees and 29 degrees 数值和顺序都对，但 both 和 respectively 叠用啰嗦，peak 的现在时也和全文不一致，收成 both cities peaked in July, at 23 degrees in London and 29 in New York 更好；December/January 的斜杠不规范，改 in December and January。

语法和拼写再顺两处：the line graph and the table gives → give，主语是两样东西；the annualy average number → the annual average number，annually 拼错且此处该用形容词。

几处措辞可以换得更利落：

- a much lower rate → a far lower figure，rate 不搭日照小时数；
- respectively 与 both 叠用时删一个；
- the annualy average → the annual average。

数字核准、主谓一致改掉，这篇就到位了。]


==== 人类学毕业生去向

#prompt(src: "剑15-4")[
  The chart below（@人类学毕业生去向）shows what Anthropology graduates from one university did after finishing their undergraduate degree course. The table shows the salaries of the anthropologists in work after five years.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/人类学毕业生去向与薪资.png", width: 70%),
  supplement: [图],
  caption: [人类学毕业生去向])<人类学毕业生去向>

#resp[
The pie chart provides a breakdown of what kind of work Anthropology students did after graduation from one university, and the table compares the amount of money these students make after 5 years, grouped by different types of employment.

Overall, more than half of the graduates were engaged in full-time work immediately after graduation. Also, on average, students working in the government sector have a higher salary level than students working either as freelance consultants or in private companies, five years down their careers.

When these young anthropologists graduated, 52% went to full-time work, by far the largest proportion of all work types. For the rest, 15% were engaged in part-time jobs, and 8% continued with full-time postgrad study. Another 5% were doing both: they enrolled in postgrad study while working part-time. The chart shows that as much as 12% of graduates were unemployed, and the rest 8% were not known.

Salary-wise and 5 years later, 50% of the students working in the government sector were making \$100,000 or more, and 30% were in the \$75,000 - 99,999 range. Another 15% of these government employees made between \$50,000 - 74,999, leaving the rest 5% making under \$49,999.  The proportions for the same salary ranges were 40%, 40%, 15%, 5% for students working as freelance consultants and 30%, 25%, 35%, 10% for students working in private companies, respectively.]

#appraise(ta:8, cc:8, lr:7.5, gra:7.5)[四段标准，概述点出过半毕业生直接全职工作、政府部门薪资最高两个关键，选得准。数据核对下来基本无误：全职 52%、兼职 15%、全职研究生 8%、半工半读 5%、失业 12%、未知 8%，加起来正好 100%；薪资表里政府部门 100,000+ 占 50%，其余各档比例也和表一致。

几处细节可更准：15% were engaged in part-time jobs 图例是 part-time work，jobs 换成 work 更贴题；as much as 12% of graduates were unemployed 里的 as much as 带强调语气，12% 并非突出高值，去掉即可；under \$49,999 和表格口径不符，表格最低档是 \$25,000–49,999，漏了下界，写成 the lowest bracket 或 \$25,000–49,999 才对。

几处口语化的说法可以换掉：

- Salary-wise and 5 years later → In terms of salary, five years later；
- make after 5 years → earn five years after graduation；
- make under \$49,999 → fall into the lowest bracket；
- either as freelance consultants or in private companies → across the three employment types，后文是三类并列，either...or 只涵盖两类。

整体数据功力不错，把薪资档次的下界补齐、口语化的词换掉，就能再提升一档。]

==== 出口额变化

#prompt(src: "剑14-2")[
  The chart below（@出口额变化）shows the value of one country’s exports in various categories during 2015 and 2016. The table shows the percentage change in each category of exports in 2016 compared with 2015.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/某国出口额与类别变化.png", width: 70%),
  supplement: [图],
  caption: [出口额变化])<出口额变化>

#resp[
These charts and tables illustrate one country's export earnings and the percentage increase thereof, broken down to five product categories, in the years 2015 and 2016.

Overall, petroleum products and engineered goods contribute heavily to that country's annual export income. Also, with the exception of gems and jewellery, all the other four categories saw an increase in value in 2016 compared to the previous year.

Petroleum products was the leading category in earnings for both years, exporting \$61 billion in 2015 and increased by 3% in 2016. Engineered goods was a close second, earning \$57 billion in 2015 and \$61 billion the next year, achieving a 8.5% increase.

Notably, the category of Gems and jewellery, which scored \$42 billion in 2015, shrunk to \$40 billion the next year, or a 5.18% dip in earnings. The export of agricultural products for both years stood within the \$30-31 billion range, with only a minimal increase in 2016. Textiles, on the other hand, saw the biggest increase of 15.24% from \$26 billion in 2015 to \$31 billion in 2016.]

#appraise(ta:7.5, cc:7.5, lr:7, gra:7)[四段齐整，概述说石油和工程产品贡献最大、除珠宝外其余四类都增长，和图表一致，主要特征抓得住。数据也基本对得上：石油 61→约 63（+3%）、工程产品 57→61（+8.5%）、珠宝 42→40（-5.18%）、农产品 30 出头（+0.81%）、纺织 26→31（+15.24%），图里表里都找得到。

概述只说哪两类贡献大、哪几类涨，漏了最抢眼的两笔——纺织 15.24% 的最大增幅、珠宝唯一负增长，值得在 Overview 里点一句。

语法上有真错误：Petroleum products was the leading category... exporting \$61 billion in 2015 and increased by 3%——was 和 increased 两个谓语并列，前面又挂着分词 exporting，结构乱；改成 Petroleum products was the leading category, earning \$61 billion in 2015 and rising by 3% in 2016。achieving a 8.5% increase 也要改成 an 8.5% increase。

几处措辞换掉会更准：

- contribute heavily to that country's annual export income → are the two largest export earners，前者笼统；
- scored \$42 billion → was worth \$42 billion，score 不搭金额；
- shrunk to \$40 billion → fell to \$40 billion，shrunk 多用于体积；
- or a 5.18% dip in earnings → a 5.18% drop；
- minimal increase → marginal rise。

把极值补进概述、修掉谓语并列，这篇就顺了。]

==== 小镇图书馆使用情况

#prompt(src: "剑20-3")[
  The charts below（@小镇图书馆使用情况）give information about a public library in a town called Little Chalfont.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/小镇图书馆使用情况.png", width: 70%),
  supplement: [图],
  caption: [小镇图书馆使用情况])<小镇图书馆使用情况>

#resp[
The charts give 3 kind of information about Little Chalfont Library.

1. Membership breakdown by age group. As of 2016, more than half (51%) of the library's members are adults from 18 to 64 years of age. The next largest group is children under 13 which takes up 22% of total membership, followed by teenagers under 18 (15%), then older adults over 64 (12%).

2. Book loans breakdown by category. In accordance with the age group breakdown of the same year, the most popular loans are adult fiction and children's fiction, each taking 38% of total loans. For adults, the next favorable categories are adult non-fiction (13%) and adult audio books (2%). As for children, they also prefer non-fiction (6%), followed by children's DVDs (1%). The young adults category only account for 2% of the total loans, much less than their membership proportion, in contrast to children whose loans exceed by far their membership.

3. Total number of loans from 2007 to 2016. We can see from the bar chart that the library's total loans grew from a bit over 15,000 in 2007 to just above 20,000 in 2011 before it declined somewhat to under 20,000 in 2013. Then the loans increased again steadily up until 2016 at around 22,000, where the data is truncated.]

#appraise(ta:7, cc:6.5, lr:6.5, gra:7)[三张图都覆盖到了，数字也基本准确：成年人 51%、儿童 22%、青少年 15%、老人 12%，成人小说和儿童小说各 38%，总借阅量从 2007 年约 15,500 升到 2016 年约 21,500，都对得上图。

写法上有硬伤，是拉低分数的主因：用 1./2./3. 编号分点像在答简答题，不像短文，连贯和任务回应都吃亏，改成正常段落，用 The first chart / The second chart / The bar chart 领起即可；全篇没有 Overview，最该点出的特征——成年人占比过半、成人小说与儿童小说各占借阅近四成、总借阅量十年缓升——被分散在细节里，开头一段概括会更符合要求；where the data is truncated 属于无中生有，图上 2016 年柱子完整（约 21,500），删掉。

几处措辞一并改准：

- give 3 kind of information → give information on three aspects；
- the most favorable categories → the most popular categories，favorable 是"有利的"，不搭借阅；
- The young adults category only account for 2% → accounts，主语单数；
- grew from a bit over 15,000 → just over 15,000。

把编号改成段落、补上概述，这篇能上一个台阶。]
