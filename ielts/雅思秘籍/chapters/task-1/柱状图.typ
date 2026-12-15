#import "@preview/bookly:5.3.1": *
#import "../../utils.typ": *

柱状图用纵向或横向的柱子比较不同类别的数据，柱子的高度或长度与数值成正比。它适合呈现可以分组的数据，比如各科目的人数、各产品的销量、各国游客数量。柱图既可能是静态的同一时间横向对比，也可能是跨年份的动态变化，动笔前要先判断属于哪一种，以决定时态与分组方式。

小作文里，你要描述柱图信息、比较各类别、找出趋势或规律。跨年份的柱图看走势与高低排序，单一年份的柱图看差异与倍数关系。


==== 英国家庭住房类型

#prompt(src: "剑13-2")[
  The chart below（@英国家庭住房类型）shows the percentage of households in owned and rented accommodation in England and Wales between 1918 and 2011.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../../images/英格兰住房产权变化.png", width: 70%),
  caption: [英国家庭住房类型])<英国家庭住房类型>

#resp[
The bar chart illustrates the proportion of England and Wales households living in owned vs. rented homes during the years from 1918 to 2011.

It is clear from the chart that the rate of home ownership had been steadily increasing for most part of the period shown. Also, by 2011, almost twice as many households lived in their own homes as households living in rented accommodation.

In 1918, about 76% of households rented their homes, which was 3 fold the number that lived under their own roof. Since that year, this figure had been gradually but consistently decreasing, so that in 1971, home ownership and renting broke even, each standing at 50% level.

The situation continued to improve after 1971, until 2001 when as high as 69% of homes owned their accommodation, the highest rate achieved over all the period shown. The most recent figure of 2011 showed the first significant decrease in home ownership in almost a century, to about 64% (36% renting).]

#appraise(ta:8.5, cc:8, lr:8, gra:7.5)[在任务完成方面，概述以 It is clear from the chart that 领出，点出自住房长期上升、2011 年约为租住两倍两条主线，没有堆砌数字；主体按时间推进，1971 年五五开这一转折点亦被抓住。数据核对基本无误：1918 年租住约 76%、自有约 23%，1971 年各 50%，2001 年自有 69% 为全程峰值，2011 年回落至约 64%（租住约 36%）。almost twice as many 前已用 by 2011 限定，未把某年情形说成全程，分寸得当。须注意 had been increasing、had been decreasing 用于描述图上已结束的变化，改用一般过去时更能贴合静态图的时间边界；for most part of the period 中的 most part 前应补 the。

在连贯与衔接方面，四段依开头改写、概述定调、主体按时间推进展开，顺次交代 1918、1971、2001、2011 四个节点，转折与回落各有落点，读来层次分明。

在词汇运用方面，stood at 50%、the highest rate achieved over all the period shown、the first significant decrease 等搭配贴合数据描述，可作范例。以下表达可进一步打磨：

- the proportion of ... living in owned vs. rented homes → home ownership versus renting（省去冗长修饰，话题词更集中）

- 3 fold the number → three times the figure / three times the number（倍数表达更规范）

- broke even、50% level → stood at an even 50%、reached 50%（去掉口语色彩，贴合图表描述）

- had been steadily increasing → increased steadily（时态与全文一致，程度副词保留）

在语法多样性与准确性方面，which was 3 fold the number that lived under their own roof 以定语从句承接数据，so that in 1971 ... 以结果状语引出转折，句式之间衔接自然。以下句型可供仿写：

- which 引导的非限制性定语从句补充数据：In 1918, about 76% of households rented their homes, which was three times the figure for owners. 例：In 2000, about 40% of residents used public transport, which was twice the share recorded in 1990.

- so that 引导的结果状语连接变化与节点：This figure had been falling consistently, so that by 1971 the two shares were equal. 例：Car ownership rose steadily, so that by 2010 it accounted for over half of all households.

- the first ... in almost a century 结构点出罕见变化：The most recent figure showed the first significant decrease in home ownership in almost a century. 例：The 2020 reading marked the first decline in the city's population in decades.

全篇以客观描述为主，数据、时态与措辞理顺后即较完整。]

==== 电力生产与消费

#prompt(src: "剑13-3")[
  The bar chart below（@电力生产与消费）shows the top ten countries for the production and consumption of electricity in 2014.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../../images/十国电力生产与消费.png", width: 70%),
  caption: [电力生产与消费])<电力生产与消费>

#resp[
The bar chart compares the 10 countries in the world that produce and consume the most electricity in the year 2014.

It is apparent that there was great disparity in the capacity of power generation among the different countries listed, of which China and the US were the indisputable leaders in this area. With the exception of Germany, the production of all countries just about covers the need for domestic consumption.

In 2014, China lead the world in generating a whopping 5,398 billion kWh of electricity, almost all of which was consumed domestically. Closely following was the US, which produced 4,099 billion kWh, of which 3,866 billion kWh was consumed. Note that these two power giants accounted for more power than the rest of the countries combined.

In contrast, Russia, Japan, and India ranked in the second echelon, each producing (and consuming) in the 800 - 1000 billion kWh range. Canada (600), France (560), Brazil (530), Germany (530), and the Republic of Korea (480) were among the countries that produced the least of electricity in the top 10 list. Note that only in Germany, there was a 60 billion kWh gap in consumption that was uncovered by domestic power production.]

#appraise(ta:8.5, cc:8, lr:7.5, gra:8)[在任务完成方面，概述指出各国发电能力差距大、中美领跑两条，主体把中美与其余国家分为两层，又单独点出德国产销缺口，选材有层次，未把十国平铺直叙。数字核对无误：中国发电 5,398、消费 5,322，美国 4,099/3,866，断层前两名；德国消费高于生产约 60 billion kWh，是唯一产销倒挂的国家，结尾所点特征准确。概述称除德国外各国产量基本覆盖消费，也与图吻合。须注意 great disparity in the capacity of power generation 等绝对化措辞可收敛，文章对数据的取舍仍以图为据。

在连贯与衔接方面，四段齐整，开头改写题目，概述定调，主体两段一主一次，由中国、美国过渡到第二梯队再到末位国家，层级清楚；In contrast、Closely following 等衔接词把比较串成一线。

在词汇运用方面，accounted for more power than the rest of the countries combined、ranked in the second echelon、the top ten countries 等搭配贴合电力生产这一话题。以下表达可进一步收束：

- great disparity in the capacity of power generation → wide differences in output（去掉大词，落在产量本身）

- indisputable leaders → clear leaders（避免过度绝对的修饰）

- a whopping 5,398 billion kWh → 5,398 billion kWh（图表写作直接给数，不带主观强调）

- echelon → the next tier / the second group（前者偏大词，后者更贴图表分组）

- the rest of the countries combined → all the other countries together（比较对象更清楚）

在语法多样性与准确性方面，of which China and the US were the indisputable leaders、of which 3,866 billion kWh was consumed 以介词加关系代词嵌入补充信息，表达紧凑；Closely following was the US 以倒装引出次名，颇具变化。以下句型可供仿写：

- of which 引导的非限制性定语从句补充构成：China generated 5,398 billion kWh, almost all of which was consumed domestically. 例：The city produced 2 million tonnes of waste, most of which was recycled.

- 介词短语置于句首的倒装：Closely following was the US, with 4,099 billion kWh produced. 例：Ranked second was Germany, with just under half the figure of the leader.

- 强调唯一性的 only 结构：Germany was the only country where consumption exceeded production, by about 60 billion kWh. 例：Adelaide was the only city where café-goers were fewer than instant-coffee buyers.

需注意 China lead the world 的动词应改用过去式 led；Note that only in Germany, there was... 中逗号多余，按上列结构改写更清楚；Canada (600)、France (560) 等括号简写可用，但前文已写明 billion kWh，后文数字宜统一带单位或集中说明。分类思路是本文长处，句子理顺即可。]

==== 美国各年龄独居比例

#prompt(src: "2026-08")[
  The bar chart below（@美国各年龄独居比例） shows the percentage of people living alone in five different age groups in the USA between 1850 and 2000.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../../images/美国各年龄独居比例.png", width: 90%),
  caption: [美国各年龄独居比例])<美国各年龄独居比例>

#resp(src: "某考生")[
The bar chart illustrates the proportion of people who lived by themselves in the USA, in five different age groups (17-26, 27-36, 37-46, 47-54, and 55-64), in 1850, 1900, 1950 and 2000.

Overall, the percentage of Americans aged 55-64 who lived alone were highest in all measured years. In addition, figures for all age groups increased over the period.

The percentages of those living alone aged 37-46, 47-54, and 55-64 all followed similar trends over the measured period. There were significant increases in these figures beginning at around 2%, 2% and approximately 3% in 1850, and ending at around 7%, 13% and 17% respectively, in 2000.

Additionally, Americans aged 27-36 did not start living alone until 1900, beginning at just over 2%, and rising to around 8% in 2000. Furthermore, Americans aged 17-26 also did not start to live by themselves until around 1950, beginning at around 2% and increasing to approximately 5% in 2000.
]

#appraise(ta:8, cc:8, lr:8, gra:8)[在任务完成方面，introduction 把五个年龄段与四个年份交代完整，overview 给出 55–64 岁各年最高、所有组均上升两条有效信息，符合动态图的写法；主体把后三组归为一类写共同走势，再单独说明前两组起步较晚，分组有依据。须校准一处细节：37–46 岁 2000 年的值写成 around 7% 略低，图上接近 8%；其余 47–54 岁约 13%、55–64 岁约 17%、27–36 岁约 8%、17–26 岁约 5% 均与图相符。概述已点出 55–64 岁各年最高，若再补一句 2000 年该组约 17%、明显高于其他各组，主要特征会更突出。

在连贯与衔接方面，四段结构规整，开头交代范围，概述给出总趋势，主体以 additionally、furthermore 引出并列信息，后三组与前两组之间层次分明；respectively 用于一一对应三段终值，比较关系清楚。

在词汇运用方面，lived by themselves、the measured period、respectively 等表达可服务于年龄组数据的描述。以下表达可进一步打磨：

- lived by themselves → lived alone（与题目措辞一致，简洁）

- highest in all measured years 中搭配 all measured years 时用最高级 highest（原文主谓不一致另见语法段）

- figures for all age groups increased → rose across the board（rise across the board 是描述全面上涨的常用搭配）

- around 2% 前不再叠加 approximately，两个约数保留其一即可

在语法多样性与准确性方面，There were significant increases in these figures beginning at around 2% ... and ending at around 7% ... respectively 以现在分词结构铺陈起止数值，信息密集而有序；did not start living alone until 1900 以时间状语点出起点。以下句型可供仿写：

- There was a rise in ... from ... to ...：There were significant increases in these figures, from around 2% in 1850 to around 8% in 2000. 例：There was a steady rise in car ownership, from 20% in 1980 to 55% in 2010.

- 现在分词作后置修饰起止值：Figures for the three older groups began at around 2% and ended at around 17% respectively. 例：The two cities started at roughly 50 homes and finished at over 300 respectively.

- not ... until 结构点出滞后：Americans aged 27–36 did not live alone until 1900. 例：The younger group did not exceed 5% until 1950.

须改正 The percentage ... who lived alone were highest 的主谓不一致，percentage 为单数，应作 was；峰值差距写入概述、个别数字校准后，全文更准确。]


==== 家庭周支出结构

#prompt(src: "剑17-3")[
  The chart below（@家庭周支出结构）gives information about how families in one country spent their weekly income in 1968 and in 2018.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../../images/家庭每周支出构成.png", width: 70%),
  caption: [家庭周支出结构])<家庭周支出结构>

#resp[
The bar chart compares the weekly relative expenditures of families in one country in the years 1968 and 2018.

Across the 8 categories of goods and services, food was by far the dominant cost for a family in 1968, but which had greatly declined in importance by 2018. In contrast, leisure had seen the fastest growth in relative spending between 1968 and 2018.

Food used to be the indisputable number one cost for a family, accounting for 35% of its weekly income in 1968. This figure had almost halved by 2018. The same was true for clothing (including footwear) and personal goods: both had dropped to 5% and 4% respectively by 2018, half of their original percentages in 1968. Fuel and power also decreased in importance over the years, though not as dramatically, from 6% to 4%.

Among the categories that had seen a significant rise between the two years as a proportion of weekly spending, leisure had made the largest growth from 9% to 22%. A close second was housing, jumping from 10% to 19%. Transport also grew considerably from 8% to 14%, while household goods remained the same at 8% of weekly spending for both years.]

#appraise(ta:8, cc:8, lr:8, gra:7.5)[在任务完成方面，概述抓住食品大跌、休闲涨得最快两条最显眼的变化，主体按下降类与上升类分组，未把八项逐条罗列。数据大多对得上图：食品 35% 到约 17%、衣物 10% 到 5%、燃料 6% 到 4%、住房 10% 到 19%、交通 8% 到 14%、休闲 9% 到 22%、家用物品两年均约 8%。须改写个人用品一句：原文把衣物与个人用品合并为 both had dropped to 5% and 4% respectively by 2018, half of their original percentages in 1968，读者需回看才能分清 5% 指衣物、4% 指个人用品，拆成两句更利于核对。

在连贯与衔接方面，四段分工清楚，开头改写题目，概述定调，主体两段一降一升，In contrast、A close second、while 等衔接把两组变化串成对照，八类支出虽多而不乱。

在词汇运用方面，by far the dominant cost、the fastest growth in relative spending、accounting for 35% of its weekly income 等搭配贴切，可作数据描述范例。以下表达可进一步打磨：

- the weekly relative expenditures → weekly spending（简洁，贴合图表话题）

- dominant cost → largest expense（客观描述占比，去掉主观色彩）

- the indisputable number one cost → the largest item（删去 indisputable，避免过度修饰）

- jumping from 10% to 19% → rising from 10% to 19%（jumping 略带主观，rising 更中性）

- had seen a significant rise → grew noticeably（简洁，避开冗余搭配）

在语法多样性与准确性方面，The same was true for clothing ... 以省略结构承接前文判断，A close second was housing 以名词短语引出次高项，句式简练；while household goods remained the same ... 以对比收束全段。以下句型可供仿写：

- The same was true for ... 承接同类变化：Food almost halved; the same was true for clothing and personal goods. 例：Leisure saw the fastest growth; the same was true for transport, though to a lesser extent.

- A close second was ... 引出次高项：A close second was housing, rising from 10% to 19%. 例：A close second was transport, which grew from 8% to 14%.

- while 引导的对比分句：Transport grew considerably, while household goods remained unchanged at 8%. 例：Fuel declined modestly, while spending on leisure more than doubled.

需注意 In contrast, leisure had seen the fastest growth 中的过去完成时在静态对比里并无必要，改用一般过去时 saw；时态理顺、指代写明后，全文的数据感便可成立。]

==== 两城建房数量

#prompt(src: "2026-07")[
  The bar chart below（@两城建房数量） shows the number of houses built per year in two cities, Derby and Nottingham, Between 2000 and 2009.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../../images/两城建房数量变化.png", width: 90%),
  caption: [两城建房数量])<两城建房数量>

#resp(src: "某考生")[
Information is presented by the bar chart which illustrates the figure for houses built each year in Derby and Nottingham over a ten-year period from 2000 to 2009. Overall, it can be seen that there was a clear trend that houses in Derby were built more than that in Nottingham each year over the survey period, except for the year 2000, 2001 and 2007.

Turning to the first main feature, there were just under 50 houses which were constructed in Derby for the first two years between 2000 and 2001, while the number of houses in Nottingham was an exact 50 and a little more than 50 in 2000 and 2001 respectively. The figure for houses in Derby then increased considerably to approximately 75 in 2002, which exceeded the number of houses in Nottingham, and plateaued at more than 100 until 2006. On the contrary, in 2002 the chart depicts a noticeable decline in the number of houses in Nottingham to less than 25. Nevertheless, the number of houses in Nottingham rebounded and rose to around 75 in 2005 before dropping suddenly to nearly zero in 2006.

Turning to another main feature, whereas in 2007 the figure for houses in Derby remained unchanged at above 100, the number of houses in Nottingham soared to almost 200, exceeding the number of houses in Derby. The last key feature to point out is that the number of houses in Derby jumped dramatically to nearly 350 by 2009 while the number of houses in Nottingham experienced the third drop to almost zero in 2008 before the number of houses in Nottingham increased dramatically to 250 in 2009.
]

#appraise(ta:8, cc:8, lr:7.5, gra:8)[在任务完成方面，开头交代时间跨度与两城对比，overview 点出 Derby 总体更高、但 2000、2001、2007 三年例外这条主线；对照图，这三个例外年份 Nottingham 均高于同期 Derby，挑选准确，说明作者确在比较两城高低。细节基本吻合：Derby 2000–2001 不到 50、2002 年约 75、2009 年约 345；Nottingham 2002 年跌至约 20、2006 年近零、2007 年反弹至约 195、2009 年约 250，转折点均已抓住。两处须校准：2008 年 Nottingham 说 almost zero 偏夸张，图上约 25，与 2006 年真正的近零不属同一量级，宜作 a sharp fall to around 25；Derby plateaued at more than 100 until 2006 含糊，2003–2006 实际在约 130 上下小幅波动，说 remained around 130 更清楚。

在连贯与衔接方面，主体以 Turning to the first main feature、Turning to another main feature、The last key feature 分层推进，段内以 while、On the contrary、Nevertheless、whereas 连接两城走势，比较与转折关系明确。

在词汇运用方面，just under 50、a noticeable decline、rebounded、soared、plateaued、jumped dramatically 等趋势表达覆盖升降与平稳，贴合建数量变化的描述。以下表达可进一步打磨：

- Information is presented by the bar chart which illustrates → The bar chart shows（去掉一层套话）

- there was a clear trend that houses were built more → Derby consistently built more houses（主动语态更直接）

- plateaued at more than 100 → levelled at around 130（与图上区间吻合）

- the third drop → a third sharp fall（搭配更规范）

在语法多样性与准确性方面，whereas in 2007 the figure for houses in Derby remained unchanged at above 100, the number of houses in Nottingham soared to almost 200 以 whereas 引出强对比，before 引导的时间状语交代再度上涨的先后，句式富有层次。以下句型可供仿写：

- whereas 引导对比分句：Whereas Derby's figure stayed above 100, Nottingham's rose to almost 200. 例：Whereas one city saw a steady rise, the other fluctuated sharply.

- 分词结构补充峰值：The number jumped to nearly 350 by 2009, exceeding the figure for the previous year. 例：Housing starts rose to 250 in 2009, overtaking the other city for the first time.

- before 引导的时间状语：Nottingham fell to almost zero in 2008 before rising to 250 in 2009. 例：The figure dropped sharply in 2006 before recovering the following year.

须改正 houses in Derby were built more than that in Nottingham 的病句：that 为单数而 houses 为复数，且此处不宜被动，应作 Derby built more houses than Nottingham。分段清楚、连接词充足，数字说准、病句修掉后即较扎实。]


==== 咖啡与茶饮习惯

#prompt(src: "剑15-1")[
  The chart below（@咖啡与茶饮习惯）shows the results of a survey about people's coffee and tea buying and drinking habits in five Australian cities.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../../images/五城市咖啡茶消费习惯.png", width: 70%),
  caption: [咖啡与茶饮习惯])<咖啡与茶饮习惯>

#resp[
The bar chart compares people's habits regarding buying coffee and going to a cafe in 5 Australian cities: Sydney, Melbourne, Brisbane, Adelaide, and Hobart.

Generally speaking, consistently more people bought instant coffee than fresh coffee in all 5 cities in the last 4 weeks. Also, compared to buying either fresh or instant coffee, in 4 out of 5 cities more people went to a cafe for coffee or tea.

In Sydney, 44% of residents bought fresh coffee for the last 4 weeks, while 46% bought instant coffee. In contrast, as high as 61% of people went to a cafe for coffee or tea in the same time period. This pattern is also observed in Melbourne (42%, 47%, 63%) and Hobart (38%, 54%, 62%), with Melbourne leading the way in the percentage of cafe goers among all the cities shown.

In Brisbane and Adelaide, the preference to cafe going is much less pronounced. Adelaide has the lowest proportion (49%) of cafe goers, even slightly less than those who bought instant coffee (50%). In Brisbane the figures are 55% for cafe going and 53% for instant coffee. Both cities have a relatively low percentage (34%) of residents who bought fresh coffee.]

#appraise(ta:8, cc:8, lr:7.5, gra:7.5)[在任务完成方面，概述给出五城速溶咖啡均多于现磨、四城中去咖啡馆的人最多两条，主体按悉尼、墨尔本、霍巴特与布里斯班、阿德莱德分两组，分组有依据，未机械罗列五城。数据基本吻合：悉尼 44/46/61、墨尔本 42/约48/63、霍巴特 38/54/约63、阿德莱德 34/50/49、布里斯班 34/53/55。概述称去咖啡馆 in 4 out of 5 cities more people went to a cafe 属实，阿德莱德为唯一例外（49% 反低于速溶 50%），细节段已点明，处理得当。须把概述的例外写严谨：in 4 out of 5 cities 应明确为 more people went to a cafe than bought either type，避免与前文比较对象脱节。

在连贯与衔接方面，四段结构清晰，开头改写题目，概述总领，主体先写三城共性再以 In contrast、Also 转出两城差异，同中有异；This pattern is also observed in ... 把相似城市连成一组，衔接自然。

在词汇运用方面，instant coffee、fresh coffee、cafe goers、the lowest proportion 等表达贴合咖啡与茶饮消费这一话题。以下表达可进一步打磨：

- habits regarding buying coffee → coffee-buying habits（话题词更紧凑）

- compared to buying either fresh or instant coffee → than buying coffee at home（比较对象更明确）

- cafe goers → café-goers / people who visited cafés（复合词更规范）

- the preference to cafe going → the preference for going to cafés（介词搭配正确）

在语法多样性与准确性方面，consistently more people bought instant coffee than fresh coffee 以 more ... than 明确比较；with Melbourne leading the way in the percentage of cafe goers 以 with 复合结构补充说明之最，表达凝练。以下句型可供仿写：

- more ... than 比较结构：More people bought instant coffee than fresh coffee in all five cities. 例：More residents visited cafés than bought coffee at home in four of the five cities.

- with + 名词 + 现在分词作伴随说明：..., with Melbourne leading the way in the percentage of café-goers. 例：The pattern holds across the three cities, with Sydney recording the highest share.

- 比较对象完整的 than 分句：In four out of five cities, more people went to a cafe for coffee or tea than bought either type. 例：In most cities, more people chose public transport than drove to work.

This pattern is also observed in 后接一串数字，近似罗列数字，改作 Melbourne and Hobart show a similar pattern 更为连贯；比较 bought 与 went to a cafe 时须写清比较对象，按上列 than 分句改写即可。]

==== 各国奥运奖牌数量

#prompt(src: "2026-09")[
  The chart below（@各国奥运奖牌数量） shows the total number of Olympic medals won by twelve different countries.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../../images/各国奥运奖牌数量.png", width: 80%),
  caption: [各国奥运奖牌数量])<各国奥运奖牌数量>

#resp(src: "某考生")[
The bar chart compares twelve countries in terms of the overall number of medals that they have won at the Olympic Games.

It is clear that the USA is by far the most successful Olympic medal winning nation. It is also noticeable that the figures for gold, silver and bronze medals won by any particular country tend to be fairly similar.

The USA has won a total of around 2,300 Olympic medals, including approximately 900 gold medals, 750 silver and 650 bronze. In second place on the all-time medals chart is the Soviet Union, with just over 1,000 medals. Again, the number of gold medals won by this country is slightly higher than the number of silver or bronze medals.

Only four other countries - the UK, France, Germany and Italy - have won more than 500 Olympic medals, all with similar proportions of each medal colour. Apart from the USA and the Soviet Union, China is the only other country with a noticeably higher proportion of gold medals (about 200) compared to silver and bronze (about 100 each).
]

#appraise(ta:7.5, cc:8, lr:7.5, gra:8)[在任务完成方面，文章分四段，概述点出美国遥遥领先、各国金银铜牌数大体接近两条，主体按美国、苏联与其他国家分层展开，条理清楚。美国金约 900、银约 750、铜约 650、总数约 2,300 与图相符，英、法、德、意偏高的判断亦大体不错。但结尾中国一段存在明显失分点：图上中国总数仅约 150，金银铜三段都在几十枚量级，原文却称金牌约 200、银铜各约 100，凭空把总量翻了几倍，属未据图下结论，须按图重写或删除，否则 Task Achievement 受损。概述称各国金银铜 fairly similar 也须修正：多数国家三段接近，但美国三段差距不小，写作时应把美国作为例外点明，结论才严谨。

在连贯与衔接方面，It is clear that、It is also noticeable that 连续领出两条概述，主体以 In second place、Only four other countries、Apart from 逐层推进，国家按实力分层，比较线索明确；只是结尾对中国的判断脱离前文的分组逻辑，需回到图中数据后再落笔。

在词汇运用方面，by far the most successful、in second place on the all-time medals chart、similar proportions of each medal colour 等搭配贴合奖牌统计的描述。以下表达可进一步收束：

- overall number of medals that they have won → total medals won（简洁，贴合图表话题）

- by far the most successful Olympic medal winning nation → by far the leading medal power，或加连字符作 medal-winning nation

- in second place on the all-time medals chart → second overall（去掉冗长修饰）

- noticeably higher proportion → a much higher share（搭配更自然）

在语法多样性与准确性方面，In second place on the all-time medals chart is the Soviet Union 以介词短语置于句首的倒装引出次名，China is the only other country with a noticeably higher proportion of gold medals ... compared to silver and bronze 以 with 短语承载比较信息，句式有变化。以下句型可供仿写：

- 介词短语置于句首的倒装：In second place is the Soviet Union, with just over 1,000 medals. 例：Ranked third was Germany, with around 500 medals in total.

- with + 名词短语承载数据：China is the only other country with a noticeably higher share of gold medals. 例：The USA is the only nation with more than 2,000 medals in total.

- compared to 引出比较对象：The share of gold is higher compared to silver and bronze. 例：The figure for gold is far greater compared to the other two categories.

查堆积柱时先看清总量、再看每段长短，勿让结论先于图；数据据实校准后，本篇的概述与分层才立得住。]
