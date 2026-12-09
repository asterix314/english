#import "@preview/bookly:5.2.0": *
#import "../utils.typ": *

#set figure(placement: auto)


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

#appraise(ta:9, cc:9, lr:9, gra:9)[这是可以当模板来读的一篇。四段排布干净：开头改写题目，概述一句话点出三条老线规模大、客流多，主体按老线和新线分两段，读起来毫不费力。概述尤其值得借鉴——只用一句 It is clear that... 就完成了 overview 的任务，没有堆数字，也没有把细节提前写完。

数据一个没错：伦敦 1863 年、394 公里，巴黎 199 公里、1,191 万乘客，东京 1,927 万乘客，华盛顿 126 公里，京都 11 公里、45 万乘客，六座城市的三项信息逐一对应。难得的是取舍——作者没有把十二个格子逐个念一遍，而是抓住"老线大、新线小""东京最短却最忙"这两组反差做文章，这正是 Task Achievement 拿高分的做法。

比较句也写得好。only about half the size of 一句把巴黎和伦敦的规模关系说清，third in terms of size 又顺势引出东京，比较中带着排序，信息密度很高却不难懂。全篇只有客观描述，没有一句议论或推测，符合小作文只说图中信息的分寸。

值得留意的是动词和名词的搭配：serve passengers、opened in 1863、with 394 kilometres of route 都贴合地铁这个话题，换到别的图表也能直接用。这篇的骨架和语言都到了范文水准，照着练结构与比较句就很受益。]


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

#appraise(ta:9, cc:9, lr:9, gra:9)[四段写法标准，是一篇信息覆盖全面、细节准确的范文。介绍点明五十年跨度，概述一口气给出三条关键信息——总雇员下降、女性多于男性、工厂数先升后降，主体一段写 1851 的起点、一段写随后四十年，层次分明。概述能同时装进三条还条理清楚，这正是 overview 该有的信息密度。

数据精确：130,750、76,786、约 54,000 男性、272 座工厂都对得上；1861 年 761 座接近三倍，fall of over 20,000 也与 130,750 降到 109,869 吻合。作者把"工厂先增后减、雇员持续下降"这两条不同步的线分开写，既避免了混乱，又让对比更鲜明。

值得借鉴的是时间推进的表达：starting from 1851、ten years later、over the following 40 years 把半个世纪串成一条线，每段该怎么接、信息往哪走都很清楚。almost tripled、gradually decreased、a significant fall 这些词把变化幅度写得准确又有分寸，没有堆砌夸张词。

语言通顺，句式有变化，数据覆盖全面，通篇没有议论或图外信息。纵向时间变化加内部对比的情况，照这个"概述总趋势、主体分阶段"的框架写就很到位。]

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

#appraise(ta:9, cc:9, lr:8.5, gra:9)[这篇的干净利落值得学。三段紧凑：介绍交代国别与年份，概述一句话点出食品饮料烟草占比最高、休闲教育最低，两个主体段一段写高值、一段写低值，信息分组清楚，考官一眼就能跟上。

数字精确到小数位，土耳其 32.14%、爱尔兰 nearly 29%、意大利 9%、西班牙 1.98% 都与表一致；概述那句 leisure/education has the lowest percentages 逐国核对也站得住——五国休闲教育的占比都低于本国服装鞋类，说明作者是真读了表，不是凭印象写。

主体段的写法尤其可以借鉴。写高值时，土耳其的 32.14%、爱尔兰的接近 29%、意大利的 9% 各挑一个代表，没有平均用力；写低值时，瑞典的两项最低、西班牙的休闲教育最低，用 just over、slightly higher、only 这些限定词把主次拉开。这种"挑代表 + 精确数字 + 限定词"的组合，让短短两段既有信息量又不显堆砌。

语言整体到位，went on、higher in、It can be seen that 这些表达通顺自然，通篇没有议论和图外信息，细节也都对得上表。抓住"最高在哪、最低在哪、各国怎么比"这条主线来组织，是静态表格最稳的写法。]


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

Overall, feature films and sports programs were quite popular amongst all age groups and attracted similar percentages of viewers(1). Meanwhile, news programs and cartoons showed the biggest disparity(2) in the percentages of viewers from the different age groups.

The biggest similarities(3) between the three groups can be seen in the percentages of people who viewed feature films and sports programs. Both programs attracted approximately 20% of viewers from each age group. TV dramas also saw similar percentages from each group, at around 10%.

The biggest differences(4) between viewing preferences(5) of all the age groups were in cartoons and news programs. 29% of 11-15-year-olds watched cartoons, compared with only 4% of 21-25-year-olds. In contrast(6), 23% of 21-25-year- olds watched news programs, compared to(7) only 6% of 11-15-year-olds. Additionally(8), while soap operas attracted similar percentages of 11-15-year-olds and 21-25-year-olds (17% and 19%), only 12% of 15-20-year-olds viewed them.
]

#appraise(ta:8, cc:8, lr:8.5, gra:8.5)[四段齐整，概述点出两类共性高、两类差异大，主体两段分述相似与差异，选点合理：卡通 29%→4% 与新闻 6%→23% 这一降一升抓得准，肥皂剧 17/12/19 也点到了。数据都对得上表。

文中 (1)–(8) 的序号是讲解用的标注，正式答卷要删掉，直接行文即可，viewers 后面也漏了空格。

用词上有几处值得换：

- programs → programmes，与题目的英式拼法统一；
- disparity → variation 或 simply differences，前者在这类表格里显得偏大；
- viewed → watched，与题目一致；
- the biggest similarities → the closest similarities，更像在说"接近"而非"最大"。

Meanwhile 放在概述里表并列略生硬，换成 Similarly 或干脆去掉；21-25-year- olds 的断词要连写；compared to 反复出现，可穿插 compared with、against、whereas 换着用。]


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

Starting with 205,000 barrels per day in 2000, Nigeria’s daily oil production slightly fluctuated around 200,000 to end up at 213,000 barrels per day in 2004. In contrast, Congo’s oil production figures were the highest in the first year of the period at 275,000 barrels per day, however, gradually decreased over the years to reach 203,000 barrels per day in 2004.

It can also be seen that Somalia produced 5,000 barrels of oil each day in 2000, but later boosted its daily production capability considerably to 10 times more barrels per day in 2004. Finally, oil production in Chad did not begin until 2003, generating 8,000 barrels per day, sharply increasing to 50,000 barrels per day in 2004.
]

#appraise(ta:8, cc:8, lr:7.5, gra:8.5)[文章四段：首段改写题目，接着用 Overall 领出概述，主体两段把尼日利亚和刚果、索马里和乍得配对展开。数据与原表逐格吻合，没有臆造数字；概述段不堆数字，细节段只挑首尾两年和关键转折，没有逐行念表。能到 8 分，靠的是特征选得准、分组有逻辑：最高值和乍得从零起步这两个关键都点到了，全文只有描述，没有议论。

衔接上，Meanwhile、In contrast、Finally 各自管住了对比和顺序，路标词用得克制。两处可以微调：

- In contrast 后面接的是刚果"产量最高但逐年下降"，它和尼日利亚的小幅波动更多是差异而非对立，换成 By comparison 更贴切。
- "It can also be seen that..." 有点机械，不如直接写 Somalia, by contrast, increased steadily...

真正要改的是概述段的严谨性。Congo was the leading producer... during the five-year period 把动态写成了静态：刚果从 275,000 一路降到 203,000，2004 年被尼日利亚的 213,000 反超，说"全程领先"只说对了一部分。可改为：

+ Congo was the largest producer for most of the period, although Nigeria overtook it in 2004.
+ Congo consistently reduced its output and was eventually surpassed by Nigeria.

同理，the opposite was true for that of other countries 把三国打包说成"相反"也太笼统：尼日利亚先降后升（205,000 → 190,000 → 213,000），索马里从 5,000 的低位逐年涨，乍得到 2003 年才有产出。概述里补上"尼日利亚期末反超"和"乍得从零起步"，主要特征就齐了。

词汇是 LR 停在 7.5 的主要原因。几处可以直接换掉：

- The diagram illustrates → The table shows，图是 table，不是 diagram。
- oil generated → oil produced 或 daily oil output。
- boosted its daily production capability considerably to 10 times more barrels → rose tenfold to 50,000 barrels a day。10 times more 有歧义，也可说 ten times the 2000 figure。
- produced the least amount of oil per day → had the lowest output。

另外 barrels per day 全篇反复出现，可穿插 the figure、daily output 换着用。这些搭配单个看都不算错，攒在一起就把词汇分压住了。

语法上两处：

+ however 是副词，不能连接两个谓语：Congo's oil production figures were the highest..., however, gradually decreased... 宜改为 but gradually decreased，或写作 before gradually declining to 203,000 barrels by 2004。
+ 末段 generating 8,000 barrels..., sharply increasing to 50,000... 两个分词短语连用，读着拖沓，收成 starting at 8,000 barrels in 2003 and rising sharply to 50,000 the following year 会干净得多。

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

#appraise(ta:7.5, cc:8, lr:7, gra:7.5)[四段规整，介绍改写题目，概述抓出中国人口最多而人均 GDP 最低、美国收入最高而预期寿命最短这两组反差，主体两段按国别展开。数据基本照抄：中国 1.3 billion、\$6,807、75.2 岁，美国 53,681、69.2 岁，英国 just under 65 million、\$41,787、81.5 岁，俄罗斯 nearly 144 million、\$15,000，都对得上表。

有一处不难改的错：nearly 10 times more 与数字不符，53,681 对 6,807 约八倍，说 nearly eight times as much 更准。

几处直译换成图表写作的常用说法会更准确：

- gross domestic product per person → GDP per capita；
- the average person only produces → GDP per person stands at；
- the Chinese average age upon death → life expectancy in China；
- a normal man or woman from China → the Chinese counterpart，省掉一串赘语。

语法上 however 不能直接连接两个谓语：China has..., however, the average person only produces... 宜改成 but，或拆成两句。信息完整，把倍数、术语和这处衔接修顺就好。]

==== 纽约市人口变化

#prompt(src: "剑20-1")[
  The first table below（@纽约市人口变化）shows changes in the total population of New York City from 1800 to 2000. The second and third tables show changes in the population of the five districts of the city (Manhattan, Brooklyn, Bronx, Queens, Staten Island) over the same period.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  //image("/res/纽约人口与城区变化.png", width: 70%),
  image("../images/纽约人口与城区变化.png", width: 70%),
  supplement: [图],
  caption: [纽约市人口变化])<纽约市人口变化>

#resp[
The population of New York City has increased greatly. It had around 80 thousand residents in the year 1800. The population skyrocketed to over 3 million in 1900, then to just above 8 million in 2000.

If we breakdown the increase into the different districts, a pattern emerges: that of the bulk of the population flowing out of Manhattan to the other districts (Brooklyn, Bronx, Queens, and Staten Island), proportionally speaking. Specifically, in 1800, the population of Manhattan accounted for 76% of all population in New York. That number decreased to 54% in 1900, and then to only 19% at the turn of the century.

In absolute terms however, the trend is less clear. Manhattan's population went up from 60 thousand in 1800 to 1,850 thousand in 1900, then down again to 1,588 thousand in 2000. In the same period, the population in the other 4 cities had been increasing steadily. It is apparent that the rate at which people had been moving out of Manhattan was increasing from 1900 to 2000, even as the overall population increase had somewhat slowed.]

#appraise(ta:7, cc:7, lr:6.5, gra:7)[三段写法：首段给全市总量，后两段分别从占比和绝对数拆 Manhattan 与其他区，层次清楚。全市数字这次对上了：79,216 约等于 around 80 thousand，3,437,202 是 over 3 million，8,009,185 是 just above 8 million，都没看错行。不过 increased greatly 说得太泛，从约 8 万到 800 万是百倍增长，换成 rose about a hundredfold 更贴切。

问题在第三段的 Manhattan 2000 年：写成 1,588 thousand，而这个数其实接近 1900 年"其他区"的 1,587,109；表里 Manhattan 2000 是 1,538,096，应改为 about 1.54 million。

更值得改的是推断。the bulk of the population flowing out of Manhattan、rate at which people had been moving out was increasing 都暗示了人口迁移，表里只有占比从 76% 降到 19%，并没有迁移的证据。写成 a shrinking share of the city's population lived in Manhattan 就准确了。

措辞上有几处可以顺手换掉：

- breakdown 是名词，"把增长拆开"要写成 break the increase down；
- proportionally speaking 可简化成 in relative terms；
- the other 4 cities 应为 the other four districts，表里是城区不是城市；
- had been increasing 用过去完成进行偏重，一般过去时 increased 就够。

把数字、推断和这几处措辞一起修实，分数才上得去。]

==== 欧洲澳洲交换学生

#prompt(src: "2026-02")[
  The two tables below（@欧洲澳洲交换学生） show the number of exchange students from universities in Europe to Australia between 2007 and 2009.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/欧洲澳洲交换学生人数.png", width: 75%),
  supplement: [图],  
  caption: [欧洲澳洲交换学生],
)<欧洲澳洲交换学生>

#resp(src: "某考生")[
Information is presented in two tables which compare the number of students exchanging between universities in Europe and Australia in two different years (2007 and 2009).

Overall, it can be clearly seen that the popularity of exchange students from universities in Europe to Australia is more than that of exchange students from Australia universities to universities in Europe in both years.

Turning to the first main feature in the first table, a modest 27 students in Germany joined the exchange program to universities in Australia in 2007. The figure for exchange students from Germany to Australia then soared to a precise 63 in 2009. On the other hand, there was a decrease of an exact 5 people in the figure for exchange students from universities in the United Kingdom to universities in Australia, from 31 people in 2007 to 25 people in 2009. Nevertheless, the number of exchange students in Netherland remained unchanged at an exact 36 in both 2007 and 2009.

Focusing further on another main feature in the second table, each of 32 students from universities in the United Kingdom and Netherland exchanged to universities in Australia in 2007. In 2009 the number of exchange students from the United Kingdom and Netherland fell to a modest 23 and 18 respectively. On the contrary, there was a substantial rise of 21 people in the figure for exchange students from France to Australia, from an exact 37 people in 2007 to a precise 58 people in 2009.

The last key point to note is the total number of exchange students in both tables. There were 189 and 226 exchange students from universities in Europe to Australia universities in 2007 and 2009 respectively. On the other hand, the figure for students exchanging from Australia to Europe was remained stable at a modest 152 in both years.
]

#appraise(ta:7, cc:7, lr:7, gra:6.5)[结构完整，介绍交代两张表，概述比较两个方向的总量，主体按表展开。配图换成双表后，概述那句 Europe to Australia 多于反向是成立的：186/226 对 152/152。

正文有几处把两张表的数据串了。法国写成 37→58，那是第二张（澳洲到欧洲）的数，第一张（欧洲到澳洲）实际是 61→60；结尾总数写 189，表里是 186。这两处是硬伤，要改。素材分配也乱：第一段写欧洲到澳洲的德国、英国、荷兰，第二段又回头写英国、荷兰，再跳到法国，可按国别各自成线，不必分什么主特征。

词汇上最该收拾的是那串程度词：

- a modest 27 students → just 27 students，modest 在这里略做作；
- soared to a precise 63 → rose to 63，precise 可删；
- in Netherland → in the Netherlands，国名要写全；
- On the contrary → By contrast，前者多用于反驳，这里只是对比。

modest、precise、exact 全篇堆得太多，只留必要的。语法上 was remained stable 是错的，remain 不及物，去掉 was。数字和方向先修实，文章才立得住。]
