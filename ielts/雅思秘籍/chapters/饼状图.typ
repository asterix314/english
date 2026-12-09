#import "@preview/bookly:5.2.0": *
#import "../utils.typ": *

#set figure(placement: auto)


饼状图把一个整体切成若干扇区，每个扇区的大小与它所代表的类别占比成正比，因此展示的永远是百分比或构成比例。它适合表现可以分解成类别的数据，比如各年龄段人口比例、各产品的销售占比、家庭预算的支出分布。

小作文里你要描述各扇区的占比、比较不同类别、找出主要分布特征。先确认各扇区加起来为 100%，再挑出最大和最小的部分；若是两张饼图，重点比较同一类别在两个年份的占比变化。


==== 上班族时间分配

#prompt(src: "2026-09")[
  The charts below（@上班族时间分配）show the percentage of time working adults spent doing different activities in a particular country in 1958 and 2008.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/上班族时间分配.png", width: 70%),
  supplement: [图],
  caption: [上班族时间分配])<上班族时间分配>

#resp(src: "某考生", ord: 1)[
Information is presented in two pie charts which compare the amount of time, in percentage, that employees spent on six different activities in a country between 1958 and 2008.

Overall, it can be clearly seen that while each activity that working adults did experienced a wide variety of changes, working and sleeping were the most and the second most popular categories in both years respectively. In addition, the most significant change in employees’ behavior was travelling to work.

Turning to first main feature, working ranked first in activity that working adults spent their time on over the survey period, contributing to 33% in 1958 and 42% in 2008. Next, sleeping ranked second in the activity that employees did. In 1958 the amount of time that employees slept was an exact 32%, before decreasing slightly to a precise 25% in 2008.

Turning to another main feature, with respect to going out, the popularity of this activity decreased noticeably from a modest 19% in 1958 to only 6% in 2008. Nevertheless, there was also an increase of 5% in relaxing at home. In 1958 only 8% of working adults spent their time on this activity. After that the popularity of this activity rose to a modest 13% in 2008. The last key point to note is travelling to work which rose fourfold from a precise 2% in 1958 to an exact 8% in 2008.]

#appraise(ta:9, cc:9, lr:8.5, gra:9)[四段式样板，值得照着练。概述把工作和睡眠始终前两位、通勤变化最显著两点拎出来，主线清楚；主体两段按升、降分组，哪些涨哪些跌一目了然，数据 33%→42%、32%→25%、2%→8% 全部与原图吻合。

最值得借鉴的是数据表达的分寸。作者把数值写得准确到位：a modest 19%、an exact 32%、a precise 2%、rose fourfold，该精确时精确到小数，该概括时用 modest 之类的限定词，读者一眼就知道哪些数字是关键。fourfold 一词把 2% 到 8% 的变化说得很利落，比"涨了三倍"地道得多。

段落推进也很清楚。Turning to the first main feature、Turning to another main feature、The last key point to note is 三句路标把两段串成递进顺序，但没有堆砌连接词；段内先总说再分说，最后用 Nevertheless 引出反向变化，逻辑紧密。

词汇以准确为先，modest、precise、exact 这些词用得贴切，通篇没有华而不实的表达，也没有议论或图外信息。把准数说清、把对比排顺，这篇的骨架扎实，照着练"概述 + 升降分组 + 精确数据"就很受益。]

#resp(src: "某考生", ord: 2)[
The two diagrams compare the proportion of time spent by adult workers in a specific country on different activities over a 50-year period, from 1958 to 2008.

Overall, it can clearly be seen that in 1958, adult workers divided their time roughly equally between work, sleep, and other activities. However, over the next five decades, there was a remarkable increase in working hours, a significant decrease in sleep time, and the total time allocated to other activities remained nearly unchanged.

It is surprising that adult workers spent almost the same amount of time sleeping (32%) as they did working (33%) in 1958. However, by 2008, they slept 7% less (25%) and worked 9% more (42%), which represents a remarkable increase in working hours. As a result, the time they spent at home for relaxation increased from 8% to 13%. In contrast, the time spent going out with friends and family declined dramatically by one-third, from 19% to 6%. The most striking change, however, was the significant increase in time spent traveling to work, which quadrupled from 2% to 8% over the 50 years.]

#appraise(ta:8.5, cc:8.5, lr:9, gra:9)[概述把 1958 年三项均分、50 年间工作涨睡眠跌的大格局说清楚了，主体抓睡眠与工作的对比、外出锐减、通勤翻两番三个重点，数字与原图逐项吻合，quadrupled、by one-third 都用得准确。

两处小问题。一是 relaxing at home 从 8% 涨到 13% 和 going out 下降之间没有因果关系，As a result 不成立，换成 Meanwhile 即可。二是概述说 other activities 基本不变，但在家放松其实涨了 5 个百分点，说"其他类合计变化不大"可以，单独点名就露出破绽。

几处措辞可以收紧：

- adult workers → working adults，与题目统一；
- there was a remarkable increase in working hours → working hours rose sharply，去掉 there be 结构；
- the time spent going out declined dramatically → going out fell sharply；
- traveling → travelling，英式拼法与全文一致。

整体表达自然，把这两处逻辑和概述的严谨性处理一下，就没什么可改的了。]

#resp(src: "某考生", ord: 3)[
The pie graphs illustrate the amount of time spent by a working class on six different activities (working, relaxing at home, sleeping, travel to work, going out, and others interests) in a country in the year 1958 and 2008.

Overall, the percentage of time spent on all activities had increased in 50 years but going out with friends and sleeping shows a decrease in 2008 as compare to 1958.

In 1958, people spent one-third of the time working, which increased in 2008 by 9% and it remained the top priority among working adults. However, people spent the least time on travelling to work in 1958, which was 2% though by 2008 people started spending 8% of their time commuting to work.

It is evident from both the graphs that people spent almost one-fifth of the time with their family and friends in 1958 which was the third most time-consuming activity. On the contrary, in 2008, this activity became the least preferred activity with only 6% of the time. People also deprived of their sleep in 2008 as it decreased from 32% to 25%.]

#appraise(ta:7, cc:7, lr:7, gra:7)[概述想抓工作、睡眠、外出的变化，方向是对的，但有一句硬伤：the percentage of time spent on all activities had increased 与同段"外出和睡眠下降"自相矛盾，改成 most activities 或拆成两句说清楚。

主体挑了工作、通勤、外出、睡眠四个重点，没逐块念图，数字也基本对：工作 33%→42%、外出 19%→6%、睡眠 32%→25%、通勤 2%→8%。

几处带主观色彩或不够准确的搭配可以换掉：

- a working class → working adults；
- the top priority → the largest share，前者带价值判断；
- the least preferred activity → the smallest category；
- the most time-consuming activity → the third largest category；
- as compare to → compared with；
- people also deprived of their sleep → deprived themselves of sleep 或直接说 slept less，补上反身代词。

意思到位了，主要是把不准确的表述和语法小毛病收拾干净。]

#resp(src: "某考生", ord: 4)[
The pie charts illustrate the proportion of time cost by different activities for the working adults in a certain nation in 1958 and 2008.

Looking from an overall perspective, the percentage of time spent on working, relaxing at home and other interests or playing sports were increased in the given years. However, the time of other three activities consumed were decreased at the same time.

In terms of the events which experienced an increase of time, the percentage of time of working rose 9 percent, up to 42 percentage in 2008 and become the most time-consuming activity. The activities of relaxing at home and other interests or playing sports were separately increased 5 percentage and 2 percentage in terms of time consuming.

As regards to going out, travel to work and sleeping activities, they were all decreased in different percentage of time. The most noticeable one was going out with friends or family, which dramatically dropped from 19 percentage to 6 percentage, approximately one third of the former proportion in 1958. As for the percentage of sleeping and travel to work, they were both declined over the given fifty years.]

#appraise(ta:7, cc:7.5, lr:6.5, gra:7)[概述按升、降把六项活动分成两组，主体顺着这个分组展开，读起来有条理；19% 降到 6%、通勤 2% 涨到 8% 这些关键数字都对，没有硬凑。

语言上最大的毛病是把 percentage 当百分号用：from 19 percentage to 6 percentage、up to 42 percentage、rose 9 percent 都不规范。规范写法是 19% / 6%、42%、by 9 percentage points，percentage 和 percent 不能直接跟在数字后代替 %。

几处措辞一并改规范：

- time cost by → time spent on；
- were increased / were decreased → rose / fell，去掉多余的被动；
- up to 42 percentage → to 42%；
- As regards to → As regards，去掉多余的 to；
- they were both declined → both declined。

把这几处数字表达改规范，文章就没什么可挑的了。]

==== 美国人三餐营养摄入

#prompt(src: "剑14-1")[
  The charts below（@美国人三餐营养摄入）show what percentage of their daily intake of various nutrients the average person in the USA consumes in each meal and in snacks. These nutrients may be unhealthy if eaten too much.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/三餐与零食营养摄入占比.png", width: 70%),
  supplement: [图],
  caption: [美国人三餐营养摄入])<美国人三餐营养摄入>

#resp[
The bar charts compare the average American's daily intake of some nutrients (sodium, saturated fat, and added sugar) as a percentage contribution from breakfast, lunch, dinner, and snacks. Note that these nutrients may lead to health issues if eaten too much.

Overall, dinner ranks as the top contributor of both sodium and saturated fat. Also, the average American takes more added sugar from snacks than any meals.

Almost half (43%) of the intake of sodium comes from dinner, far surpassing lunch (29%) which ranks second. Both breakfast and snacks contribute a moderate 14% to the daily sodium consumption. The percentage ranking of meal types for saturated fat is roughly in line with sodium, with dinner taking a slightly less prominent role at 37%, followed by lunch at 26%, then snacks (21%) and breakfast (16%).

As for added sugar, the comparison is more drastic. As much as 42% of added sugar comes from snacks, almost double the amount from dinner (23%), the second largest contributor. The figure for lunch and breakfast are 19% and 16%, respectively.]

#appraise(ta:8, cc:8, lr:8, gra:8)[四段结构标准，开头改写题目、概述点出晚餐是钠和饱和脂肪的最大来源、零食是添加糖最大来源，两个关键都点到；主体分钠/饱和脂肪和添加糖两组展开，所有百分比与原图一致，43%、37%、42% 这些峰值都对得上，数据准确性是这篇的强项。

有两处要改。一是开头写成 bar charts，原图是三张饼图，改成 pie charts。二是 The figure for lunch and breakfast are 主谓不一致，改成 The figures ... are。

几处措辞可以换得更利落：

- as a percentage contribution from → the share contributed by，省掉一层绕弯；
- far surpassing → well ahead of，比较语气更平实；
- moderate 14% → a similar 14%，和前一句呼应；
- almost double the amount from dinner → almost twice that from dinner，更简洁。

概述说零食的添加糖"多于任何一餐"是对的，但加上"几乎是晚餐两倍"的对比会更有信息量，这点已在主体写到，概述不必重复。挑对特征、数据可靠，把细节收拾干净就好。]

==== 三国出口商品目的地

#prompt(src: "2018-09")[
  The pie charts（@三国出口商品目的地）show the destination of export goods in three countries in 2010.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/三国出口商品目的地.png", width: 85%),
  supplement: [图],
  caption: [三国出口商品目的地])<三国出口商品目的地>

#resp(src: "某考生")[
The given pie charts illustrate the percentage breakdown of goods exported from three South American countries, in 2010.

It is clear that while Argentina and Chile’s exports were distributed more evenly amongst other nations, the large majority of Mexico's exports were to the USA.

From the charts it can be seen that Argentina and Chile’s export trends were almost identical, with the majority of their exports going to other Latin American countries, at 38% for Argentina, and 31% for Chile. Meanwhile, 26% of Argentina’s exports went to Europe, 16% to the USA, and 20% to other countries. Similarly, Chile’s exports consisted of 30% to Europe, 18% to the USA, and 21% to other countries.

In contrast, the large majority of Mexico’s exports were to the USA, at 82%. The remaining exports from Mexico were to Europe, at 6%, other Latin American countries, at 6%, and other countries, also receiving 6%.]

#appraise(ta:8, cc:8, lr:8, gra:8)[四段结构清楚，开头一句改写题目，概述用 Argentina and Chile 对 Mexico 的对比立住全文主线，主体两段分别铺开两国数据和墨西哥，思路好找。数字与原图逐项对得上：阿根廷 38% 流向拉美、智利 31%、墨西哥 82% 输美，都没有写错，这是这篇最扎实的地方。概述说阿根廷和智利出口分布更均匀属实，两国四大去向都在 16–38% 之间，没有过度集中到某一家。

两处可改：墨西哥三段各 6% 并列写成 at 6%, ... at 6%, and ... also receiving 6%，读着重复，改成 each accounting for 6% 一笔带过；开头说 three South American countries，严格讲墨西哥在北美，写成 three countries 就避开争议。

几处措辞换掉会更利落：

- percentage breakdown → breakdown，前者略啰嗦；
- went to the USA → were shipped to the USA，更贴出口语境；
- distributed more evenly amongst → spread across a wider range of destinations；
- the large majority → the vast majority，避免和前文 large 重复。

已经在用对比组织信息，保持这种挑重点的写法就好。]

==== 两顿晚餐营养成分

#prompt(src: "2026-10")[
  The pie graphs（@两顿晚餐营养成分）show the nutritional consistency of two dinners. Write a report to a university lecturer describing the data.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/两顿晚餐营养成分.png", width: 50%),
  supplement: [图],
  caption: [两顿晚餐营养成分])<两顿晚餐营养成分>

#resp(src: "某考生")[
The given pie charts compare the nutritional ingredients of two different meals. They provide the precise percentages of carbohydrates, protein, glucose, saturated fat and other nutrients in medium baked potato as well as in macaroni.

As is shown by the charts, more than half of the macaroni is consisted of carbohydrates as opposed to 35% in a baked potato. In contrast, while a quarter of the baked potato is composed of protein, it is only 11% of macaroni come from protein.

In terms of sugar content, both dinners have rather similar quantities of glucose, with 15% and 11% in the baked potato and macaroni, respectively. Macaroni contains as twice the percentage of saturated fat as the baked potato, with 21% and 10%. As the other nutrients in the baked potato constitute 15%, the remaining unmentioned ingredients stand at 5% of the macaroni.

Overall, as illustrated by these charts, there are obvious differences between medium baked potato and macaroni regarding their nutritional content. This variety is mainly demonstrated in the carbohydrates, protein and saturated fat.
]

#appraise(ta:8, cc:8, lr:7.5, gra:7.5)[数据核对无误：烤马铃薯碳水 35%、蛋白质 25%、葡萄糖 15%，通心粉碳水 52%、饱和脂肪 21%，都和原图一致；通心粉饱和脂肪是烤马铃薯两倍（21% 对 10%）的对比也对得上。

结构要改一处：Overview 被放到了最后一段。雅思小作文习惯把 Overall 放在首段之后，阅卷人一上来就要看到全局，建议挪到介绍段之后。

语法和搭配有几处硬伤，顺手也能把词换准：

- be consisted of → consist of 或 be composed of；
- it is only 11% of macaroni come from protein → only 11% comes from protein，主谓一致；
- Macaroni contains as twice the percentage → twice as much saturated fat as；
- quantities of glucose → proportions of glucose，这两个是百分比不是绝对量；
- stand at 5% → account for 5%。

整体观察力不错，把结构和语法理顺，分数能再上一个台阶。]
