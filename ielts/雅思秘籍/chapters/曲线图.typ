#import "@preview/bookly:5.2.0": *
#import "../utils.typ": *

#set figure(placement: auto)


曲线图用连续的点与线展示数据随时间的变化，横轴通常是时间，纵轴是所对应的数值。它常用来表现气温、人口增长、销量随时间的起落。小作文里你要描述曲线的走向、比较多条线之间的高低与交叉，并指出明显的趋势或规律。

写曲线图时，抓住上升、下降、波动、持平这几类走势，注意拐点与交叉点；多条线要分组比较，别一条条孤立地报数。时态以过去时为主，若含未来预测则改用相应时态。


==== 旅游咨询处咨询量

#prompt(src: "2024-11")[
  The graph below（@旅游咨询处咨询量）shows the number of inquiries received by the Tourist Information Office in one city over a six-month period in 2011.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/旅游咨询处咨询量.png", width: 70%),
  supplement: [图],
  caption: [旅游咨询处咨询量])<旅游咨询处咨询量>

#resp(src: "某考生")[
The line chart illustrates the number of inquiries sent to the Tourist Information Office in a particular city via three means of communication, between January and June in 2011.

It is clear that visitors to the city made more inquires in person and via telephone, while written letters and emails became the least common choices. Additionally, the number of enquiries in person experienced the most dramatic change among the different options.

In January, the Tourist Information Office received 900 telephone enquiries, while just under 800 letters and emails were received. Not many tourists chose to ask for information in person, with just over 400 queries. Over the next three months, the telephone still remained the most popular method of enquiry, at approximately 1000 queries.

Meanwhile, the number of enquires made in person saw considerable growth to 800, surpassing the figures for emails and postal enquires. From March to June, enquires in person were the most common method of inquiry. By June, the number of in person enquires soared by more than 1,000 to peak at 1,900. During this period, there was also a significant rise in the figure for telephone enquiries, from 1000 to 1600. By contrast, fewer people sent emails or letters to make enquires, with slightly less than 400 enquires in May and June.]

#appraise(ta:8.5, cc:8.5, lr:8, gra:8.5)[三种咨询方式分段清楚，概述先点出面对面和电话为主、书面最少，再指出面对面变化最剧烈，主次分明；1 月起点和 6 月峰值都和图上吻合，soared by more than 1,000 用得有力。

还有两处可以再抠。一是 3 月面对面约 800、电话约 1,000，文中 From March to June, enquires in person were the most common method 把起点提早了一个月，改成 from April 更准。二是 enquire 的拼法全文混用，inquires、enquiries、enquires 都出现了，按题目用 inquiries 统一即可。另外 the telephone still remained the most popular... at approximately 1000 queries 里，2 月电话约 800，说约 1,000 略粗，写成 between 800 and 1,000 更准确。

用词上有几处可以顺手收紧：

- sent to → received by，贴合题目"收到咨询"的方向；
- inquires / enquiries / enquires → 统一 inquiries，别让拼法反复横跳；
- queries 与 enquiries 换着用，避免同一个词重复；
- soared by more than 1,000 to peak at → 省掉 peak at，soared 已经带出峰值。

这些都是小地方，整体数据和逻辑都站得住。]

==== 适龄女性就业率变化

#prompt(src: "2025-12")[
  The graph below（@适龄女性就业率变化）gives information about the percentage of women aged 15-64 in employment between 2003 and 2009.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/适龄女性就业率变化.png", width: 85%),
  supplement: [图],
  caption: [适龄女性就业率变化])<适龄女性就业率变化>

#resp(src: "某考生")[
The line graph illustrates the percentage of females between 15 to 64 years old having jobs in five nations from 2003 to 2009.

It is clear that while employment level of women in this age group in Iceland decreased, the percentages of females aged 15 to 64 being employed in the other nations increased. Additionally, the figure for Iceland was largest during the research period.

In 2003, just over 80% of females aged 15 to 64 in Iceland had jobs, compared to about 70% of Canadian counterparts. The percentage of employed female Germans was close to 60%, much higher than those of Chile and Turkey, at around 35% and 25% respectively.

After six years, Iceland saw a slight fall in the employment rate of women in this age group, to under 80%, whereas there were insignificant rises in the figures for Canada and Germany, by about 1% and 5% in turn. A similar climb was seen in Chile, while after a marginal fall in the first two years, the rate of employment in Turkey, recovered to the initial point in 2009.]

#appraise(ta:8.5, cc:8.5, lr:8.5, gra:8)[配图换成 Iceland 版后，文中国名和图对上了。四段结构标准，概述用 while 对比一国下降、其余四国上升，再点出冰岛全程最高，比较句式干净；2003 年起点和后来的变化都按国别交代，recovered、insignificant rises 这类表达也得体。

几处措辞可以磨得更像图表写作：

- having jobs → in employment，与题目一致；
- employment level → employment rate；
- the figure for Iceland was largest → was the highest；
- by about 1% and 5% in turn → respectively；
- a marginal fall → a slight dip；
- in Turkey, recovered → in Turkey recovered，去掉多余逗号。

末尾 the rate of employment in Turkey recovered to the initial point 建议说清是接近起点还是略低于起点——图上 2009 年土耳其约 25%，2003 年也约 25%，基本回到原点，写 returned to roughly its 2003 level 更清楚。把这几处衔接和搭配修顺，行文就没什么可挑的了。]

==== 铁路公司两月运营表现

#prompt(src: "2025-07")[
  The graphs below（@铁路公司两月运营表现）give information about the performance of a train company in October and November of 2008.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/铁路公司两月运营表现.png", width: 70%),
  supplement: [图],
  caption: [铁路公司两月运营表现])<铁路公司两月运营表现>

#resp(src: "某考生")[
It is clear that the percentage of trains that were delayed or cancelled both witnessed significant fluctuations over the period shown. Additionally, while the highest percentage of train trips were cancelled in October, the highest percentage of trains that were late occurred in November.

In the first week of October, about 20% of all trains did not run on time. This figure then rose slightly in the next week before dropping to about 5% in the last week of October. In contrast, approximately half of all trains were late during the second week in November, followed by a slight drop to 40% in the third week.

Starting at only 1% of total trains in the first week, the percentage of trains that were cancelled reached a peak of 7% in the second week, but later dropped back to the initial figure. There was an increasing fluctuation in this figure throughout the rest of the period, with about 4% of total trains being cancelled in the final week.]

#appraise(ta:8, cc:8, lr:7.5, gra:8.5)[两段主体分别写晚点和取消，概述准确指出取消峰值在十月、晚点峰值在十一月，关键数据（1% 的起点、7% 的取消峰值、约 55% 的晚点高点）都对得上。

问题是全文没有真正的开头段：一上来就是 It is clear that... 概述，缺了对题目的改写。补一句 The two graphs show the percentages of trains running late and being cancelled over seven weeks in October and November 2008 就完整了。

几处程度词和措辞偏弱，可以换得更贴图：

- witnessed significant fluctuations → fluctuated markedly，去掉套话；
- rose slightly 与 20%→30% 不符 → 直接写 rose to about 30%；
- a slight drop 与 55%→40% 不符 → 写成 fell to 40%；
- an increasing fluctuation 意思模糊 → fluctuated between 1% and 5%。

把开头补上、程度词调准，结构就齐了。]

==== 商店开业与倒闭

#prompt(src: "剑17-4")[
  The graph below（@商店开业与倒闭）shows the number of shops that closed and the number of new shops that opened in one country between 2011 and 2018.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/商店开张与倒闭数量.png", width: 70%),
  supplement: [图],
  caption: [商店开业与倒闭])<商店开业与倒闭>

#resp[
The line graph compares the number of shop openings and closures in one country, for a period starting from 2011 until 2018.

Overall, both the openings and closures displayed a roughly downward trend over the whole period shown. Also, for most years (6 out of 8), there were more shops closed than new shops opened.

In 2011, 8500 shops started business, a figure never surpassed later in the period. The number dropped sharply next year, to about 4000, before it climbed up steadily for the next 2 years, arriving at a local peak of a little over 6000 in 2014. After that, the number of new shops was generally downhill, decreasing to 4000 in 2015 and stayed there without much change for the next 2 years, then down again to 3000 in 2018, the end of the period.

As for the closures, about 6400 shops closed down in 2011, well below the number of new shops in the same year. The closures stayed in the 6000-7000 range for the next 3 years with some variation. The most dramatic change happened in 2015, when as few as 600 stores went out of business, a mere fraction of the new openings. This number rebounded quickly in the next year to 5000 and stayed there throughout the rest of the period.]

#appraise(ta:8, cc:8, lr:8, gra:7.5)[文章四段齐整：改写题目后用 Overall 领出概述，主体分别写开业和倒闭。概述给了两个特征——整体下行、多数年份倒闭多于开业；我按图数了一下，"6 out of 8" 是对的（2012–2014、2016–2018 倒闭多于开业）。数据也基本准确：8,500 的开业峰值、2014 年约 6,200 的小高峰、2015 年倒闭数跌到 600，都能在图上对上。比较句写得自然，well below、a mere fraction of the new openings 这些说法很到位，说明作者是在挑特征，而不是逐点念图。

概述的遗憾是漏了最抢眼的一笔：倒闭数在 2015 年骤降到 600，次年又弹回 5,000，这个"跳水加反弹"才是全图最显著的变化，值得在 Overview 里点一句：

+ Closures plunged in 2015 before recovering sharply the following year.
+ The sharpest fluctuation was in closures, which fell to just 600 in 2015 and rebounded a year later.

几处数据表述可以更准：

- 2013、2014 年的倒闭数约 7,200 和 6,500，"stayed in the 6000-7000 range" 前后各差一点，改成 roughly 6,000-7,000 更准确。
- 全文数字没写千位分隔，8,500、4,000、6,000 应加逗号，和图的标注一致。

词汇句式上几处可换：

- for a period starting from 2011 until 2018 → between 2011 and 2018，省掉三个词。
- the number of new shops was generally downhill → generally declined 或 was on a downward trend；downhill 作表语不太自然。
- dropped sharply、rebounded quickly 用得好，可以保留。

语法有一处真错误：

+ After that, the number... was generally downhill, decreasing to 4000 in 2015 and stayed there... —— decreasing 是分词，stayed 是谓语，两者并列不上。改成 decreased to 4,000 in 2015 and stayed there，或 decreasing to 4,000 in 2015 and staying there。

把 2015 年的波动补进概述，再修掉这处并列，这篇就没什么可挑的了。]

==== 家电普及与家务时间

#prompt(src: "剑16-1")[
  The charts below（@家电普及与家务时间）show the changes in ownership of electrical appliances and amount of time spent doing housework in households in one country between 1920 and 2019.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/家电普及与家务时间.png", width: 70%),
  supplement: [图],
  caption: [家电普及与家务时间])<家电普及与家务时间>

#resp[
The line graphs illustrate one country's ownership of some electrical appliances as a percentage of households between 1920 and 2019, as well as the number of hours per week spent on housework during the same period.

Overall, it is apparent that the weekly housework time declined through the years as more households owned the washing machine, the refrigerator and the vacuum cleaner. Also, the refrigerator was by far the fastest growing home appliance.

It took 60 years for the refrigerator to start from being virtually non-existent (\<3%) in 1920 to 100% ownership in 1980, and the number remained ever since: the highest rate of adoption among all the appliances listed. In comparison, the vacuum cleaner already had a 30% user base back in 1920 and its growth rate was mild but quite steady, achieving total ownership in 2000. The washing machine had the best start (40%) in terms of household ownership in 1920 and slowly increased to 75% only in 2019, with a notable downturn in the years between 1960 and 1980.

As for the housework hours, in 1920 on average, 50 hours were spent per week per household. This number had been decreasing steadily to about 20 hours in 1960. After that, the time had been decreasing still but the rate of change was smaller. In 2019, only a little over 10 hours remain.]

#appraise(ta:8, cc:8, lr:7.5, gra:7)[两张图都照顾到了，洗衣机、冰箱、吸尘器三条线分别给了起点和终点，家务时间从每周 50 小时降到 10 出头也交代清楚，数据基本准确：冰箱 1920 年不到 3%、1980 年到 100%，吸尘器 1920 年约 30%、2000 年 100%，洗衣机 1920 年 40%、2019 年约 75%。

概述把家电普及和家务时间下降写成因果关系（as more households owned...），图本身只显示同步变化，看不出因果，改成 alongside 这类并列表述更准确。概述说冰箱增长最快没问题，吸尘器 2000 年也到了 100%，可以顺带一提。

几处措辞换掉会让行文更利落：

- ownership of some electrical appliances → household ownership of appliances；
- the number remained ever since → the figure has stayed there ever since；
- its growth rate was mild but quite steady → its growth was gradual but steady；
- only a little over 10 hours remain → only just over 10 hours were left，remain 也要用过去时。

语法上 in 1920 on average 语序别扭，放句末或改成 on average in 1920。把因果那句收敛一下，数据覆盖已经够充分了。]

==== 亚洲四国城市化

#prompt(src: "剑18-1")[
  The graph below（@亚洲四国城市化）gives information about the percentage of the population in four Asian countries living in cities from 1970 to 2020, with predictions for 2030 and 2040.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/亚洲四国城市化率预测.png", width: 70%),
  supplement: [图],
  caption: [亚洲四国城市化])<亚洲四国城市化>

#resp[
This is a line chart of the percentages of urban population of four South East Asian countries (the Philippines, Malaysia, Thailand, and Indonesia) from 1970 to 2040, with predictions for 2030 and 2040. An overall upward trend of urbanization is apparent.

Malaysia's percentage of population living in the cities started at 30% in 1970 (a close second next to the Philippines) and grew fast and steady to 75% in 2020. At this rate, it is predicted that 85% of Malaysians will be living in cities in 2040, by far the highest of the four.

In contrast to Malaysia, the urbanization rate of the Philippines has a somewhat uneven journey. It began at just over 30% and fell just short of 50% in 1990, when it encountered a downward turn which lasted until 2010, to about 42%. In 2020, the percentage was restored to 45%, and is predicted to rise steadily to about 55% in 2040.

For Thailand and Indonesia, their growth story is less dramatic. They started at 18% and 14% and grew to 30% and 50% in 2020, respectively, with Indonesia surpassing Thailand in 2000. In 2040, 48% of Thais and 62% of Indonesians are predicted to live in cities.]

#appraise(ta:7.5, cc:7.5, lr:7.5, gra:7.5)[四国分段清楚，马来西亚领跑、菲律宾 1990 年后回落再回升、印尼在 2000 年前后超过泰国这几个转折都点到了，预测数据用 is predicted to 也区分得当。

主要问题是概述太薄：只在开头附了一句 overall upward trend，没说马来西亚始终最高、增长最快，也没点菲律宾中途下滑，这两点才是全图最值得写的特征，建议单独成段写进 Overview。数据上泰国的 2020 年图上约 35%，文中写 30%，略偏低，改成 around 35% 更准。

几处措辞可以换得更贴图表写作：

- a close second next to the Philippines → just behind the Philippines；
- fell just short of 50% → rose to just under 50%，前者容易读成"没到 50"却没说清方向；
- encountered a downward turn → then declined；
- was restored to 45% → recovered to 45%；
- a somewhat uneven journey → fluctuated noticeably。

语法没大错，注意 percentages of urban population of four... countries 略啰嗦，可简化成 the proportion of city dwellers in four Asian countries。把概述补实，分数还能往上走。]

==== 社区中心活动参与

#prompt(src: "剑19-1")[
  The graph below（@社区中心活动参与）gives information on the numbers of participants for different activities at one social centre in Melbourne, Australia for the period 2000 to 2020.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/活动中心各项目参与人数.png", width: 80%),
  supplement: [图],
  caption: [社区中心活动参与])<社区中心活动参与>

#resp[
The line graph shows the number of people participating in 5 activities at one social centre in Melbourne for a period of 20 years.

In overview, the film club attracted the highest number of participants throughout the period shown. Moreover, the number of people interested in table tennis saw a sharp increase in the recent decade.

In 2000, the film club already enjoyed a membership of 65 people, while the figure of the other three activities -- martial arts, amateur dramatics, and table tennis -- stayed well behind at 36, 27, and 16 respectively. As the years progressed, the membership of the film club and martial arts held roughly stable.

On the other hand, the figure for table tennis began to rise dramatically after 2010, reaching a peak of 53 in 2020. In contrast, the participants of amateur dramatics has been steadily declining since 2005, to only under 10 people in 2020. Musical performances, a new activity that began in 2005 and has been gaining popularity, enjoyed a membership of 18 people in 2020.]

#appraise(ta:7.5, cc:7.5, lr:7, gra:7)[概述抓得准：电影俱乐部全程人数最多、乒乓球近十年猛增，这两条是主线，主体也按活动分开写，条理清楚。数据大体对得上：2000 年电影俱乐部 65、武术 36、业余戏剧 27、乒乓球 16；乒乓球 2020 年约 53、音乐表演 18，文中都写对了。

一处还值得核对：音乐表演这条线 2000 年和 2005 年都是 0，2010 年才有约 11 人，说 began in 2005 不准确，改成 appeared after 2005 更准确。

语法有一处主谓不一致：the participants of amateur dramatics has been... 主语是 participants，要用 have been。几处措辞可以顺手换掉：

- the figure of the other three activities → the figures for the other three activities；
- in overview → overall；
- enjoyed a membership of 65 → had 65 members；
- held roughly stable → changed little；
- gaining popularity → attracting more participants。

把音乐表演的起点和主谓理顺，这篇就没硬伤了。]

==== 加勒比岛游客量

#prompt(src: "剑15-2")[
  The graph below（@加勒比岛游客量）shows the number of tourists visiting a particular Caribbean island between 2010 and 2017.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/加勒比岛屿游客数量变化.png", width: 70%),
  supplement: [图],
  caption: [加勒比岛游客量])<加勒比岛游客量>

#resp[
This line graph illustrates how visitors spend their days on a Caribbean island in the years from 2010 to 2017.

Overall, the number of visitors staying on cruise ships had been generally increasing in the 7 year period, whereas that of those who chose to stay on the island largely held still after an initial increase. The total number, however, had been consistently increasing throughout the period, thanks to the strong growth of the cruise ship visitors.

In 2010 and 2011, about 750,000 tourists chose to stay on the island for their visits. In the years that followed, this number steadily rose to 1.5 million in 2013, and except for a small dip in 2016 to about 1.25 million, it had held still at that level for the rest of the period.

The number of tourists staying on the cruise ships started at 250,000 in 2010, only one third of those that chose the island. It rose to 500,000 in 2011 before falling again to 250,000 in 2012. This number saw a consistent increase after 2012, surpassing island visitors at 1.5 million in 2016 before reaching 2 million at the end of the period shown.]

#appraise(ta:7, cc:7.5, lr:7, gra:7)[四段分工清楚，主体把三条线分开写，邮轮游客的起点、2011 年回落、2012 年后持续攀升都对得上图，概述里点出总数靠邮轮拉动也是对的。不过开头一句把图表写成了 visitors spend their days，原图是游客人数，题目改写跑偏了，改成 the number of tourists visiting a Caribbean island 更准确；而且总数在图上单独画了一条线，开头改写时值得点出来。

概述说总数 consistently increasing，其实 2015 和 2016 年都在 2.75 million 上下，基本走平，换成 generally rising 或 an upward trend 更准确。

时态上全文偏爱过去完成时，had been increasing、had held still 用得偏多，单纯描述过去数据用一般过去时就够了。几处措辞可以顺手换掉：

- started at 250,000 → began at 250,000；
- only one third of those that chose the island → a third of the figure for island visitors；
- largely held still → remained broadly flat；
- it had held still at that level → it stayed at that level；
- visitors staying on the island 反复出现，中间穿插 those on the island 避免单调。

把开头的图表类型和概述那处绝对化表述改掉，这篇就完整了。]
