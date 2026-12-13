#import "@preview/bookly:5.3.1": *
#import "../utils.typ": *
#import "../charts.typ": *

#show: chapter.with(
  title: [小作文真题库],
  abstract: [真实的考场到底爱考哪些图？这一附录从近年的真题池里选出50道学术类小作文，按考试日期倒序排好，题目和图表一并给出。开头先用数据说清七类图形的分布——哪些是常客，哪些只是偶尔露面——再往下就是你用来练手、计时、对照的真题。没有玄机，练就是了。],
)

#set figure(placement: auto)

== 数据分析

本附录小作文真题主要取自新东方在线（koolearn）雅思真经题库，并与另外两个独立来源（ielts-blog、ieltsactualtests）进行了交叉核对。通过分析2023年以来共148道真题，不难发现一些有意思的规律。

从图表类型看（@小作文题型分布），*柱状图是绝对的第一大类，约占30\%*——差不多每三道题就有一道；其次是表格（20\%）与曲线图（18\%），三者合计占了近七成。地图、混合图各占约一成，饼状图与流程图最少，都只有6\%。换句话说，*练好柱状图、表格、曲线图这三类，就能覆盖考场上的大部分小作文*；而饼状图、流程图虽然练起来费时，真遇上的概率其实不高。

#figure(
  bar-chart(
    ("柱状图", "表格", "曲线图", "混合图", "地图", "饼状图", "流程图"),
    (30.4, 19.6, 18.2, 10.1, 9.5, 6.1, 6.1),
    ylabel: [占比（\%）],
    width: 12cm,
  ),
  caption: [近年小作文题型分布（n = 148，2023 年以来）],
  placement: none,
)<小作文题型分布>

逐年看（@小作文年度题型），柱状图从2023年到2026年始终保持在每年10～12道，是唯一每年都稳居第一的题型；曲线图在2026年波动明显；地图与流程图在2025、2026年略有增加，但绝对数量仍然很小。最突出的变化是混合图，数量从2024年以来稳步增加，占比从约5\%爬到15\%。这提示复合图表（柱状图+表格、曲线图+表格这类组合）正在变多，值得引起重视。

#figure(
  table(
    columns: 8,
    table.header(
      align(center)[年份],
      align(center)[柱状图],
      align(center)[表格],
      align(center)[曲线图],
      align(center)[混合图],
      align(center)[地图],
      align(center)[饼状图],
      align(center)[流程图],
    ),
    [2023], [12], [6], [8], [4], [3], [1], [1],
    [2024], [12], [10], [8], [2], [2], [4], [3],
    [2025], [11], [5], [9], [4], [5], [1], [4],
    [2026], [10], [8], [2], [5], [4], [3], [1],
  ),
  caption: [2023 年以来各年小作文题型题数（合计 n = 148）],
  placement: none,
)<小作文年度题型>


== 真题列表

下面这50道题，是从上述148道近年真题抽取出来的。我们没有人为均衡各类题型，而是*按真题池自身的分布配额抽样*。其中柱状图15道、表格10道、曲线图9道，恰好也是前三名；地图与流程图各3～5道，与它们在真实考场里的稀有度一致。题目按考试日期倒序排列。其中2026年32道、2025年14道、更早4道。

每道题的指令部分都是相同的“Summarise the information by selecting and reporting the main features, and make comparisons where relevant. Write at least 150 words” ，为节省篇幅都省略掉了。


+ #prompt(src: "2026-11-30")[
  The chart gives information about the average amount of time per day spent on two common leisure activities of different age groups in New Zealand. （@新西兰各年龄段休闲活动时间）
]

  #figure(
    image("../images/新西兰各年龄段休闲活动时间.png", width: 82%),
    caption: [新西兰各年龄段休闲活动时间],
  )<新西兰各年龄段休闲活动时间>

+ #prompt(src: "2026-11-30")[
  The table below shows the results of two surveys conducted in 1980 and 2010 on various aspects of city living in a particular city.

  The units are measured in percentages. （@城市生活两期调查）
]

  #figure(
    image("../images/城市生活两期调查.png", width: 80%),
    caption: [城市生活两期调查],
  )<城市生活两期调查>

+ #prompt(src: "2026-11-30")[
  The bar chart gives information about life expectancy in Japan, Korea, the United States, and Indonesia, and the table shows the change in life expectancy between 1953 and 2008. （@四国预期寿命）
]

  #figure(
    image("../images/四国预期寿命.png", width: 80%),
    caption: [四国预期寿命],
  )<四国预期寿命>

+ #prompt(src: "2026-10-30")[
  The line graph below shows the percentage of the Australian workforce in five industries between 1962 and 2012. （@澳洲五行业就业占比）
]

  #figure(
    image("../images/澳洲五行业就业占比.png", width: 90%),
    caption: [澳洲五行业就业占比],
  )<澳洲五行业就业占比>

+ #prompt(src: "2026-10-30")[
  The maps below show the changes that took place in a historic site between 2004 and 2014. （@历史遗址两期变迁）
]

  #figure(
    image("../images/历史遗址两期变迁.png", width: 76%),
    caption: [历史遗址两期变迁],
  )<历史遗址两期变迁>

+ #prompt(src: "2026-10-30")[
  The diagrams below show the parts of the Orion spacecraft before and after the assembly process. （@猎户座飞船装配）
]

  #figure(
    image("../images/猎户座飞船装配.png", width: 120%),
    caption: [猎户座飞船装配],
  )<猎户座飞船装配>

+ #prompt(src: "2026-09-30")[
  The maps below show a coal mining site before and after redevelopment. （@煤矿场地改建前后）
]

  #figure(
    image("../images/煤矿场地改建前后.png", width: 110%),
    caption: [煤矿场地改建前后],
  )<煤矿场地改建前后>

+ #prompt(src: "2026-09-30")[
  The table and charts below give information about the number and the percentage of doctors by gender and birthplace in Australia between 1986 and 2006. （@澳洲医生性别与出生地）
]

  #figure(
    image("../images/澳洲医生性别与出生地.png"),
    caption: [澳洲医生性别与出生地],
  )<澳洲医生性别与出生地>

+ #prompt(src: "2023-04-08")[
  The chart below shows the qualification of graduates at an engineering company in 1998 and 2008. （@工程公司毕业生学历）
]

  #figure(
    image("../images/工程公司毕业生学历.png", width: 70%),
    caption: [工程公司毕业生学历],
  )<工程公司毕业生学历>

+ #prompt(src: "2026-08-29")[
  The chart below shows the percentage of males and females aged 25-34 with higher education qualifications in five countries in 2001. （@五国青年高等教育学历）
]

  #figure(
    image("../images/五国青年高等教育学历.png", width: 90%),
    caption: [五国青年高等教育学历],
  )<五国青年高等教育学历>

+ #prompt(src: "2026-08-22")[
  The table below shows the information about the percentage of first-year university students rating five aspects of their courses as 'very good'. （@大学新生课程评价）
]

  #figure(
    image("../images/大学新生课程评价.png", width: 76%),
    caption: [大学新生课程评价],
  )<大学新生课程评价>

+ #prompt(src: "2026-08-15")[
  The table shows the energy units produced from different sources in 1990, 1996 and 2000. （@能源来源产量）
]

  #figure(
    image("../images/能源来源产量.png", width: 70%),
    caption: [能源来源产量],
  )<能源来源产量>

+ #prompt(src: "2026-08-08")[
  The table shows the number of people in two age groups who participated in a marathon from 2008 to 2012. （@两年龄段马拉松参赛人数）
]

  #figure(
    image("../images/两年龄段马拉松参赛人数.png", width: 60%),
    caption: [两年龄段马拉松参赛人数],
  )<两年龄段马拉松参赛人数>

+ #prompt(src: "2026-08-01")[
  The charts below show the land area lost (thousand km²) per one-meter rise and the population (million) affected per one-meter rise in sea level in the predicted future. （@海平面上升损失与人口）
]

  #figure(
    image("../images/海平面上升损失与人口.png"),
    caption: [海平面上升损失与人口],
  )<海平面上升损失与人口>

+ #prompt(src: "2026-07-25")[
  The chart below shows the number of residents affected by different types of noise during the day and at night in the urban and rural areas of a particular part of the UK in 2020. （@英国城乡昼夜噪音影响）
]

  #figure(
    image("../images/英国城乡昼夜噪音影响.png"),
    caption: [英国城乡昼夜噪音影响],
  )<英国城乡昼夜噪音影响>

+ #prompt(src: "2026-07-18")[
  The graph shows the different methods used in China to transport goods between 2001 and 2015. （@中国货运方式）
]

  #figure(
    image("../images/中国货运方式.png", width: 82%),
    caption: [中国货运方式],
  )<中国货运方式>

+ #prompt(src: "2026-07-11")[
  The charts show the sources of the electricity produced in four countries in 2008. （@四国电力来源）
]

  #figure(
    image("../images/四国电力来源.png", width: 80%),
    caption: [四国电力来源],
  )<四国电力来源>

+ #prompt(src: "2026-06-27")[
  The table shows the number of temporary migrant workers in four countries in 2003 and 2006 and the number of these workers per 1,000 people in these countries. （@四国外来务工人数）
]

  #figure(
    image("../images/四国外来务工人数.png", width: 76%),
    caption: [四国外来务工人数],
  )<四国外来务工人数>

+ #prompt(src: "2026-06-06")[
  The maps below show the layout of a university campus before and after redevelopment. （@大学校园改建前后）
]

  #figure(
    image("../images/大学校园改建前后.png", width: 82%),
    caption: [大学校园改建前后],
  )<大学校园改建前后>

+ #prompt(src: "2026-05-23")[
  The chart below shows the percentage of population who went to watch live sports events in one country. （@现场体育赛事观众占比）
]

  #figure(
    image("../images/现场体育赛事观众占比.png", width: 82%),
    caption: [现场体育赛事观众占比],
  )<现场体育赛事观众占比>

+ #prompt(src: "2026-05-16")[
  The table and graph below show the number of international tourists (in millions) and income from tourism in four countries in East Asia from 2000 to 2014. （@东亚四国游客与旅游收入）
]

  #figure(
    image("../images/东亚四国游客与旅游收入.png"),
    caption: [东亚四国游客与旅游收入],
  )<东亚四国游客与旅游收入>

+ #prompt(src: "2026-04-25")[
  The charts below give information about weekly rent for houses and apartments (in Australian dollars, AUD) in 4 Australian cities in 2016 and 2017. （@澳洲四城住房周租金）
]

  #figure(
    image("../images/澳洲四城住房周租金.png"),
    caption: [澳洲四城住房周租金],
  )<澳洲四城住房周租金>

+ #prompt(src: "2026-04-18")[
  The two tables below show the number of international students from different countries in Canada and the USA in two school years. （@美加国际学生人数）
]

  #figure(
    image("../images/美加国际学生人数.png", width: 120%),
    caption: [美加国际学生人数],
  )<美加国际学生人数>

+ #prompt(src: "2026-04-11")[
  The bar chart below shows the percentage of people in Australia by age group who had their own home from 1981 to 2011. （@澳洲各年龄段自有住房占比）
]

  #figure(
    image("../images/澳洲各年龄段自有住房占比.png", width: 82%),
    caption: [澳洲各年龄段自有住房占比],
  )<澳洲各年龄段自有住房占比>

+ #prompt(src: "2026-03-28")[
  The table and graph below give information on internet searches in the US between 2004 and 2010. （@美国网络搜索量）
]

  #figure(
    image("../images/美国网络搜索量.png", width: 78%),
    caption: [美国网络搜索量],
  )<美国网络搜索量>

+ #prompt(src: "2026-03-21")[
  The bar chart below shows the number of five different types of non-medical staff employed at a clinic in the UK between 2000 and 2015. （@英国诊所非医护人员数量）
]

  #figure(
    image("../images/英国诊所非医护人员数量.png", width: 82%),
    caption: [英国诊所非医护人员数量],
  )<英国诊所非医护人员数量>

+ #prompt(src: "2026-03-14")[
  The plans below show an Australian market garden in 1950 and now. （@澳洲农贸市场布局）
]

  #figure(
    image("../images/澳洲农贸市场布局.png", width: 84%),
    caption: [澳洲农贸市场布局],
  )<澳洲农贸市场布局>

+ #prompt(src: "2026-03-07")[
  The two bar charts compare the average price (USD) of flights operated by three different airlines from City H to four cities in Africa, in October and December 2017. （@三航司非洲航线票价）
]

  #figure(
    image("../images/三航司非洲航线票价.png", width: 70%),
    caption: [三航司非洲航线票价],
  )<三航司非洲航线票价>

+ #prompt(src: "2026-02-28")[
  The chart below shows the waste disposal in one European country in four years: 2005, 2006, 2007, and 2008. （@欧洲某国垃圾处理）
]

  #figure(
    image("../images/欧洲某国垃圾处理.png", width: 82%),
    caption: [欧洲某国垃圾处理],
  )<欧洲某国垃圾处理>

+ #prompt(src: "2026-02-07")[
  The table shows the number of universities ranked top 200 in the world (2011) in three subjects in five countries. （@五国大学排名学科分布）
]

  #figure(
    image("../images/五国大学排名学科分布.png", width: 84%),
    caption: [五国大学排名学科分布],
  )<五国大学排名学科分布>

+ #prompt(src: "2026-01-31")[
  The table below shows the number of visitors to six world heritage sites in Australia from 1996 to 2000. （@澳洲六处世界遗产访客）
]

  #figure(
    image("../images/澳洲六处世界遗产访客.png", width: 80%),
    caption: [澳洲六处世界遗产访客],
  )<澳洲六处世界遗产访客>

+ #prompt(src: "2026-01-24")[
  The chart below shows the percentage of people enjoying different kinds of music in the UK in 2014. （@英国音乐喜好占比）
]

  #figure(
    image("../images/英国音乐喜好占比.png", width: 82%),
    caption: [英国音乐喜好占比],
  )<英国音乐喜好占比>

+ #prompt(src: "2026-01-10")[
  The charts below give information about the purposes of passengers flying from four different airports in the UK in 2016. （@英国四机场乘客出行目的）
]

  #figure(
    image("../images/英国四机场乘客出行目的.png", width: 82%),
    caption: [英国四机场乘客出行目的],
  )<英国四机场乘客出行目的>

+ #prompt(src: "2024-10-12")[
  The diagrams illustrate the structure and application of a solar heater. （@太阳能热水器结构）
]

  #figure(
    image("../images/太阳能热水器结构.png", width: 90%),
    caption: [太阳能热水器结构],
  )<太阳能热水器结构>

+ #prompt(src: "2024-07-20")[
  The graph below shows the average house price (thousand dollars) in three different countries between 1997 and 2014. （@三国房价走势）
]

  #figure(
    image("../images/三国房价走势.png", width: 80%),
    caption: [三国房价走势],
  )<三国房价走势>

+ #prompt(src: "2025-11-22")[
  These maps below show the layout of two kitchens. （@两间厨房布局）
]

  #figure(
    image("../images/两间厨房布局.png", width: 85%),
    caption: [两间厨房布局],
  )<两间厨房布局>

+ #prompt(src: "2025-11-15")[
  The chart below shows the percentage of people choosing different ways of transport for different purposes in the UK in 2013. （@英国出行方式与目的）
]

  #figure(
    image("../images/英国出行方式与目的.png", width: 82%),
    caption: [英国出行方式与目的],
  )<英国出行方式与目的>

+ #prompt(src: "2025-11-01")[
  The line graphs below show the percentages of people using public and private transport between 2000 and 2010. （@公私交通使用占比）
]

  #figure(
    image("../images/公私交通使用占比.png", width: 100%),
    caption: [公私交通使用占比],
  )<公私交通使用占比>

+ #prompt(src: "2025-10-25")[
  The chart below shows the percentage of population in the largest two cities and the rest of cities in seven countries in 2017. （@七国大城市与其余城市人口）
]

  #figure(
    image("../images/七国大城市与其余城市人口.png", width: 82%),
    caption: [七国大城市与其余城市人口],
  )<七国大城市与其余城市人口>

+ #prompt(src: "2025-10-11")[
  The graphs below show the number of hospital beds per 1,000 people, and the percentage of patients who waited up to one month and those who waited more than one month for elective surgery in five countries in 2010, 2014 and 2018. （@五国病床数与手术等候）
]

  #figure(
    image("../images/五国病床数与手术等候.png", width: 100%),
    caption: [五国病床数与手术等候],
  )<五国病床数与手术等候>

+ #prompt(src: "2025-08-30")[
  The graph below shows the proportion of workers employed by four different fields in Australia from 1900 to 2000. （@澳洲四行业就业占比）
]

  #figure(
    image("../images/澳洲四行业就业占比.png", width: 82%),
    caption: [澳洲四行业就业占比],
  )<澳洲四行业就业占比>

+ #prompt(src: "2025-08-09")[
  The diagram below shows how household waste is recycled to produce electricity. （@生活垃圾发电）
]

  #figure(
    image("../images/生活垃圾发电.png", width: 100%),
    caption: [生活垃圾发电],
  )<生活垃圾发电>

+ #prompt(src: "2025-08-02")[
  The bar chart below shows the monthly rainfall in five cities in 2020. （@五城市月降雨量）
]

  #figure(
    image("../images/五城市月降雨量.png", width: 82%),
    caption: [五城市月降雨量],
  )<五城市月降雨量>

+ #prompt(src: "2024-09-07")[
  The graph below shows the percentage of workers from five different European countries that were absent for five days or more due to illness per year from 1991 to 2001. （@欧洲五国病假比例）
]

  #figure(
    image("../images/欧洲五国病假比例.png", width: 85%),
    caption: [欧洲五国病假比例],
  )<欧洲五国病假比例>

+ #prompt(src: "2025-07-19")[
  The chart below shows the average daily hours spent on housework by four different groups of people from 1985 to 2005. （@四组人群家务时间）
]

  #figure(
    image("../images/四组人群家务时间.png", width: 85%),
    caption: [四组人群家务时间],
  )<四组人群家务时间>

+ #prompt(src: "2025-06-28")[
  The tables below show the working time of males and females in different regions in the year 2002. （@各地区两性工作时间）
]

  #figure(
    image("../images/各地区两性工作时间.png", width: 82%),
    caption: [各地区两性工作时间],
  )<各地区两性工作时间>

+ #prompt(src: "2025-06-21")[
  The chart below shows the percentage of women working in different fields in 2007 and 2009. （@女性各行业就业占比）
]

  #figure(
    image("../images/女性各行业就业占比.png", width: 82%),
    caption: [女性各行业就业占比],
  )<女性各行业就业占比>

+ #prompt(src: "2025-06-14")[
  The graph below shows the average government spending on health in Belgium, the UK, Iceland, and Italy from 2006 to 2013. （@四国医疗支出）
]

  #figure(
    image("../images/四国医疗支出.png", width: 82%),
    caption: [四国医疗支出],
  )<四国医疗支出>

+ #prompt(src: "2025-05-24")[
  The table below shows the income and expenditure of Harckley Hall, a public venue available for hire in the UK, over a period of three years. （@英国场馆收支）
]

  #figure(
    image("../images/英国场馆收支.png", width: 56%),
    caption: [英国场馆收支],
  )<英国场馆收支>

+ #prompt(src: "2025-05-17")[
  The graph below shows the number of cars in three regions in the UK from 1998 to 2008. （@英国三地区汽车数量）
]

  #figure(
    image("../images/英国三地区汽车数量.png", width: 82%),
    caption: [英国三地区汽车数量],
  )<英国三地区汽车数量>

