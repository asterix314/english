#import "@preview/bookly:5.2.0": *
#import "../utils.typ": *

#set figure(placement: auto)


柱状图用纵向或横向的柱子比较不同类别的数据，柱子的高度或长度与数值成正比。它适合呈现可以分组的数据，比如各科目的人数、各产品的销量、各国游客数量。柱图既可能是静态的同一时间横向对比，也可能是跨年份的动态变化，动笔前要先判断属于哪一种，以决定时态与分组方式。

小作文里，你要描述柱图信息、比较各类别、找出趋势或规律。跨年份的柱图看走势与高低排序，单一年份的柱图看差异与倍数关系。


==== 英国家庭住房类型

#prompt(src: "剑13-2")[
  The chart below（@英国家庭住房类型）shows the percentage of households in owned and rented accommodation in England and Wales between 1918 and 2011.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/英格兰住房产权变化.png", width: 70%),
  supplement: [图],
  caption: [英国家庭住房类型])<英国家庭住房类型>

#resp[
The bar chart illustrates the proportion of England and Wales households living in owned vs. rented homes during the years from 1918 to 2011.

It is clear from the chart that the rate of home ownership had been steadily increasing for most part of the period shown. Also, by 2011, almost twice as many households lived in their own homes as households living in rented accommodation.

In 1918, about 76% of households rented their homes, which was 3 fold the number that lived under their own roof. Since that year, this figure had been gradually but consistently decreasing, so that in 1971, home ownership and renting broke even, each standing at 50% level.

The situation continued to improve after 1971, until 2001 when as high as 69% of homes owned their accommodation, the highest rate achieved over all the period shown. The most recent figure of 2011 showed the first significant decrease in home ownership in almost a century, to about 64% (36% renting).]

#appraise(ta:8.5, cc:8, lr:8, gra:7.5)[四段分工清楚：改写题目后用 It is clear from the chart 领出概述，点出自住房长期上升、2011 年约为租住两倍两条，主体按时间推进，1971 年五五开这个转折点也抓到了。数据都对得上图：1918 年租住约 76%、自有约 23%，1971 年各 50%，2001 年自有 69% 为峰值，2011 年回落到约 64%（租住约 36%）。概述那句 almost twice as many 前面已经写了 by 2011，时间点交代清楚，没有把某年的情况说成全程。

时态可以再收一收：had been increasing、had been decreasing 描述图上已结束的变化，用一般过去时 increased、decreased 更干脆；for most part of the period 的 most part 前要加 the。

几处措辞换成图表写作的常用说法会更准确：

- the proportion of ... living in owned vs. rented homes → home ownership versus renting，省掉一串修饰；
- 3 fold the number → three times the figure 或 three times the number，更规范；
- broke even、50% level → stood at an even 50%、reached 50%，去掉口语味；
- had been steadily increasing → increased steadily，时态与前文一致。

as high as 69% 与最高值搭配没问题，但全文别连着堆程度词。把时态捋顺、措辞改正式，这篇就完整。]

==== 电力生产与消费

#prompt(src: "剑13-3")[
  The bar chart below（@电力生产与消费）shows the top ten countries for the production and consumption of electricity in 2014.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/十国电力生产与消费.png", width: 70%),
  supplement: [图],
  caption: [电力生产与消费])<电力生产与消费>

#resp[
The bar chart compares the 10 countries in the world that produce and consume the most electricity in the year 2014.

It is apparent that there was great disparity in the capacity of power generation among the different countries listed, of which China and the US were the indisputable leaders in this area. With the exception of Germany, the production of all countries just about covers the need for domestic consumption.

In 2014, China lead the world in generating a whopping 5,398 billion kWh of electricity, almost all of which was consumed domestically. Closely following was the US, which produced 4,099 billion kWh, of which 3,866 billion kWh was consumed. Note that these two power giants accounted for more power than the rest of the countries combined.

In contrast, Russia, Japan, and India ranked in the second echelon, each producing (and consuming) in the 800 - 1000 billion kWh range. Canada (600), France (560), Brazil (530), Germany (530), and the Republic of Korea (480) were among the countries that produced the least of electricity in the top 10 list. Note that only in Germany, there was a 60 billion kWh gap in consumption that was uncovered by domestic power production.]

#appraise(ta:8.5, cc:8, lr:7.5, gra:8)[四段齐整，开头改写题目，概述点出各国发电能力差距大、中美领跑两条，主体把中美和其余国家分成两层，还单独拎出德国这个产销缺口，选材有想法，没有把十国平铺直叙。数字核对无误：中国发电 5,398、消费 5,322，美国 4,099/3,866，都是断层前两名；德国消费 582.6 高于生产 526.6，是唯一产销倒挂的国家，结尾点的这个特征抓得准。概述说除德国外各国产量基本覆盖消费，也和图吻合。

语法上一处要改：China lead the world 动词用过去式 led。

用词上有几处可以收得更利落：

- great disparity in the capacity of power generation → wide differences in output；
- indisputable leaders → clear leaders，去掉绝对化的修饰；
- a whopping 5,398 billion kWh → 删掉 whopping，直接给数，图表写作不带主观强调；
- echelon → the next tier 或 the second group，前者偏大词；
- the rest of the countries combined → all the other countries together。

Note that only in Germany, there was... 逗号多余，改成 Germany was the only country where consumption exceeded production, by about 60 billion kWh 更清楚。Canada (600)、France (560) 这种括号简写可以用，但前面写全了 billion kWh，后面数字最好带单位或统一说明，免得读者要回头对。分类思路是这篇的长处，句子捋顺就好。]

==== 美国各年龄独居比例

#prompt(src: "2026-08")[
  The bar chart below（@美国各年龄独居比例） shows the percentage of people living alone in five different age groups in the USA between 1850 and 2000.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/美国各年龄独居比例.png", width: 90%),
  supplement: [图],
  caption: [美国各年龄独居比例])<美国各年龄独居比例>

#resp(src: "某考生")[
The bar chart illustrates the proportion of people who lived by themselves in the USA, in five different age groups (17-26, 27-36, 37-46, 47-54, and 55-64), in 1850, 1900, 1950 and 2000.

Overall, the percentage of Americans aged 55-64 who lived alone were highest in all measured years. In addition, figures for all age groups increased over the period.

The percentages of those living alone aged 37-46, 47-54, and 55-64 all followed similar trends over the measured period. There were significant increases in these figures beginning at around 2%, 2% and approximately 3% in 1850, and ending at around 7%, 13% and 17% respectively, in 2000.

Additionally, Americans aged 27-36 did not start living alone until 1900, beginning at just over 2%, and rising to around 8% in 2000. Furthermore, Americans aged 17-26 also did not start to live by themselves until around 1950, beginning at around 2% and increasing to approximately 5% in 2000.
]

#appraise(ta:8, cc:8, lr:8, gra:8)[四段结构规整，introduction 把五个年龄段和四个年份交代完整，overview 给了两条有效信息——55-64 岁各年最高、所有组都上升，是动态图该有的写法。主体把后三组归为一类写共同走势，再单独说前两组起步晚，分组有依据，没有逐条流水账。

细节上 37-46 岁 2000 年的值写成 around 7% 略低，图上接近 8%，改成 around 8% 更准；47-54 岁约 13%、55-64 岁约 17% 没错，27-36 岁约 8%、17-26 岁约 5% 也对得上。概述已经点了 55-64 岁各年最高，再补一句 2000 年该组约 17%、明显高于其他各组，特征会更突出。

语法上 The percentage ... who lived alone were highest 主谓不一致，percentage 是单数，改成 was；did not start to live alone 可简化成 did not live alone。

用词上几处可换：

- lived by themselves → lived alone，与题目一致；
- higher 与 all measured years 搭配时写 highest；
- figures for all age groups increased → rose across the board；
- around 2% 前别再加 approximately，两个约数留一个就够。

把峰值差距放进 overview、细节校准一两个数字就更准确。]


==== 家庭周支出结构

#prompt(src: "剑17-3")[
  The chart below（@家庭周支出结构）gives information about how families in one country spent their weekly income in 1968 and in 2018.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/家庭每周支出构成.png", width: 70%),
  supplement: [图],
  caption: [家庭周支出结构])<家庭周支出结构>

#resp[
The bar chart compares the weekly relative expenditures of families in one country in the years 1968 and 2018.

Across the 8 categories of goods and services, food was by far the dominant cost for a family in 1968, but which had greatly declined in importance by 2018. In contrast, leisure had seen the fastest growth in relative spending between 1968 and 2018.

Food used to be the indisputable number one cost for a family, accounting for 35% of its weekly income in 1968. This figure had almost halved by 2018. The same was true for clothing (including footwear) and personal goods: both had dropped to 5% and 4% respectively by 2018, half of their original percentages in 1968. Fuel and power also decreased in importance over the years, though not as dramatically, from 6% to 4%.

Among the categories that had seen a significant rise between the two years as a proportion of weekly spending, leisure had made the largest growth from 9% to 22%. A close second was housing, jumping from 10% to 19%. Transport also grew considerably from 8% to 14%, while household goods remained the same at 8% of weekly spending for both years.]

#appraise(ta:8, cc:8, lr:8, gra:7.5)[四段分工清楚：开头改写题目，overview 抓住食品大跌、休闲涨得最快两条最显眼的变化，主体再按下降类和上升类分组，没有把八项挨个念一遍。数据大多对得上图：食品 35% 到约 17%、衣物 10% 到 5%、燃料 6% 到 4%、住房 10% 到 19%、交通 8% 到 14%、休闲 9% 到 22%、家用物品两年都约 8%。

要改的是个人用品那句：原文把衣物和个人用品合在一起说 both had dropped to 5% and 4% respectively by 2018, half of their original percentages in 1968，读者得回头对才知道 5% 指衣物、4% 指个人用品，拆成两句写清楚更准确。

用词上有几处可以更贴图表写作：

- the weekly relative expenditures → weekly spending；
- dominant cost → largest expense；
- the indisputable number one cost → 删掉 indisputable，直接写 the largest item；
- jumping from 10% to 19% → rising from 10% to 19%，jumping 略带主观；
- had seen a significant rise → grew noticeably。

语法上 In contrast, leisure had seen the fastest growth 里的过去完成时在静态对比里没必要，用一般过去时 saw。整体数据感不错，把时态理顺、指代写明就好。]

==== 两城建房数量

#prompt(src: "2026-07")[
  The bar chart below（@两城建房数量） shows the number of houses built per year in two cities, Derby and Nottingham, Between 2000 and 2009.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/两城建房数量变化.png", width: 90%),
  supplement: [图],
  caption: [两城建房数量])<两城建房数量>

#resp(src: "某考生")[
Information is presented by the bar chart which illustrates the figure for houses built each year in Derby and Nottingham over a ten-year period from 2000 to 2009. Overall, it can be seen that there was a clear trend that houses in Derby were built more than that in Nottingham each year over the survey period, except for the year 2000, 2001 and 2007.

Turning to the first main feature, there were just under 50 houses which were constructed in Derby for the first two years between 2000 and 2001, while the number of houses in Nottingham was an exact 50 and a little more than 50 in 2000 and 2001 respectively. The figure for houses in Derby then increased considerably to approximately 75 in 2002, which exceeded the number of houses in Nottingham, and plateaued at more than 100 until 2006. On the contrary, in 2002 the chart depicts a noticeable decline in the number of houses in Nottingham to less than 25. Nevertheless, the number of houses in Nottingham rebounded and rose to around 75 in 2005 before dropping suddenly to nearly zero in 2006.

Turning to another main feature, whereas in 2007 the figure for houses in Derby remained unchanged at above 100, the number of houses in Nottingham soared to almost 200, exceeding the number of houses in Derby. The last key feature to point out is that the number of houses in Derby jumped dramatically to nearly 350 by 2009 while the number of houses in Nottingham experienced the third drop to almost zero in 2008 before the number of houses in Nottingham increased dramatically to 250 in 2009.
]

#appraise(ta:8, cc:8, lr:7.5, gra:8)[开头交代时间跨度和两城对比，overview 点出 Derby 总体更高、但 2000、2001、2007 三年例外这条主线——对照图，这三个例外年份 Nottingham 都高过同期 Derby，挑得准，说明作者真在比大小。细节也基本对得上：Derby 2000–2001 不到 50、2002 年约 75、2009 年约 345；Nottingham 2002 年跌到约 20、2006 年近零、2007 年反弹到约 195、2009 年约 250，转折点都抓到了。

两处要校准：说 2008 年 Nottingham almost zero 偏夸张，图上约 25，跟 2006 年那个真正的近零不是一个量级，写成 a sharp fall to around 25 更准；Derby plateaued at more than 100 until 2006 说法含糊，2003–2006 其实在约 130 上下小幅波动，说 remained around 130 更清楚。

语法上 houses in Derby were built more than that in Nottingham 的 that 是单数而 houses 是复数，也别用被动，改成 Derby built more houses than Nottingham。

用词上有几处可以换：

- Information is presented by the bar chart which illustrates → The bar chart shows，去掉一层套话；
- there was a clear trend that houses were built more → Derby consistently built more houses；
- plateaued at more than 100 → levelled at around 130；
- the third drop → a third sharp fall。

分段清楚、连接词够用，把个别数字说准、修掉病句就扎实了。]


==== 咖啡与茶饮习惯

#prompt(src: "剑15-1")[
  The chart below（@咖啡与茶饮习惯）shows the results of a survey about people’s coffee and tea buying and drinking habits in five Australian cities.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/五城市咖啡茶消费习惯.png", width: 70%),
  supplement: [图],
  caption: [咖啡与茶饮习惯])<咖啡与茶饮习惯>

#resp[
The bar chart compares people's habits regarding buying coffee and going to a cafe in 5 Australian cities: Sydney, Melbourne, Brisbane, Adelaide, and Hobart.

Generally speaking, consistently more people bought instant coffee than fresh coffee in all 5 cities in the last 4 weeks. Also, compared to buying either fresh or instant coffee, in 4 out of 5 cities more people went to a cafe for coffee or tea.

In Sydney, 44% of residents bought fresh coffee for the last 4 weeks, while 46% bought instant coffee. In contrast, as high as 61% of people went to a cafe for coffee or tea in the same time period. This pattern is also observed in Melbourne (42%, 47%, 63%) and Hobart (38%, 54%, 62%), with Melbourne leading the way in the percentage of cafe goers among all the cities shown.

In Brisbane and Adelaide, the preference to cafe going is much less pronounced. Adelaide has the lowest proportion (49%) of cafe goers, even slightly less than those who bought instant coffee (50%). In Brisbane the figures are 55% for cafe going and 53% for instant coffee. Both cities have a relatively low percentage (34%) of residents who bought fresh coffee.]

#appraise(ta:8, cc:8, lr:7.5, gra:7.5)[四段结构清晰：改写题目后 overview 直接给出五城速溶都多于现磨、四城中去咖啡馆的人最多两条，主体按悉尼/墨尔本/霍巴特和布里斯班/阿德莱德分两组，分组有依据，没有把五城机械罗列。数据基本对得上图：悉尼 44/46/61、墨尔本 42/约48/63、霍巴特 38/54/约63、阿德莱德 34/50/49、布里斯班 34/53/55。概述说去咖啡馆 in 4 out of 5 cities more people went to a cafe 是对的，阿德莱德是唯一例外（49% 反而低于速溶 50%），细节段也点明了，处理得不错。

用词上几处不自然，可以顺手换掉：

- habits regarding buying coffee → coffee-buying habits；
- compared to buying either fresh or instant coffee → than buying coffee at home，省掉冗长的比较对象；
- cafe goers → café-goers 或 people who visited cafés；
- the preference to cafe going → the preference for going to cafés。

This pattern is also observed in 后面跟一串数字，像在报数，换成 Melbourne and Hobart show a similar pattern 更顺。语法上比较 bought 和 went to a cafe 时要说清比较对象，写成 more people went to a cafe for coffee or tea than bought either type 更完整。把概述的例外写严谨、搭配捋顺就行。]

==== 各国奥运奖牌数量

#prompt(src: "2026-09")[
  The chart below（@各国奥运奖牌数量） shows the total number of Olympic medals won by twelve different countries.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/各国奥运奖牌数量.png", width: 80%),
  supplement: [图],
  caption: [各国奥运奖牌数量])<各国奥运奖牌数量>

#resp(src: "某考生")[
The bar chart compares twelve countries in terms of the overall number of medals that they have won at the Olympic Games.

It is clear that the USA is by far the most successful Olympic medal winning nation. It is also noticeable that the figures for gold, silver and bronze medals won by any particular country tend to be fairly similar.

The USA has won a total of around 2,300 Olympic medals, including approximately 900 gold medals, 750 silver and 650 bronze. In second place on the all-time medals chart is the Soviet Union, with just over 1,000 medals. Again, the number of gold medals won by this country is slightly higher than the number of silver or bronze medals.

Only four other countries - the UK, France, Germany and Italy - have won more than 500 Olympic medals, all with similar proportions of each medal colour. Apart from the USA and the Soviet Union, China is the only other country with a noticeably higher proportion of gold medals (about 200) compared to silver and bronze (about 100 each).
]

#appraise(ta:7.5, cc:8, lr:7.5, gra:8)[文章分四段，开头改写题目，概述点出美国遥遥领先、各国金银铜牌数大体接近两条，主体按美国、苏联和其他国家分层展开，条理清楚，没有把十二国挨个念一遍。美国金约 900、银约 750、铜约 650、总数约 2,300，对得上图；英、法、德、意偏高的判断也大体没错。

明显出问题的是结尾的中国：图上中国总数只有约 150，金银铜三段都在几十枚的量级，原文却说金牌约 200、银铜各约 100，凭空把总量翻了几倍，属于没盯住图就下结论，这一句要按图重写或删掉，不然 Task Achievement 会吃亏。概述说各国金银铜 fairly similar 也可以，但美国三段差距不小，多数国家三段接近、美国是例外，写清楚更严谨。

用词上几处可以收得更紧凑：

- overall number of medals that they have won → total medals won；
- by far the most successful Olympic medal winning nation → 加连字符写成 medal-winning nation，或干脆说 by far the leading medal power；
- in second place on the all-time medals chart → second overall；
- noticeably higher proportion → a much higher share。

查堆积柱时先看清总量、再看每段长短，别让结论跑到图的前面。]
