#import "@preview/bookly:5.2.0": *
#import "../utils.typ": *


#show: chapter.with(
  title: [小作文（Task 1）],
  abstract: [小作文（Task 1）只做一件事：把图说清楚。这一章先讲清整体打法——评分逻辑、七类图形、二十分钟流程、四段结构、概述段与数据取舍、词汇与语法、自查清单；然后是范文集合，按表格、柱状图、曲线图、饼状图、混合图、地图、流程图逐一拆解。],
)

#show heading.where(level: 4): set heading(numbering: none, outlined: false)
#show heading.where(level: 4): set align(center)

// #show heading.where(level: 2):  set awesome // it => awesome(it.body)


雅思学术类小作文（Task 1）要求考生根据一张或一组图表，用至少 150 词客观汇报主要信息。它考的是*读图、取舍与转述*的能力，不是议论，也不是英语知识的展示。题目千篇一律地写着"Summarise the information by selecting and reporting the main features, and make comparisons where relevant"，这句话就是全部任务说明：*选主要特征、报告出来、作相关比较*。许多考生失分并非语言不够好，而是从第一步就跑偏——没有判断图形类型、没有 overview、把数字抄成流水账，或者忍不住发表看法。

评分由四项标准构成，每项独立打分后取平均：

+ *Task Achievement（任务完成度）*：有没有完成"汇报主要特征"这个任务。是否准确抓住主要趋势与最大差异，是否给出 overview，数据选取是否相关、准确，有没有遗漏题目要求。字数不足 150 会直接压低这一项。

+ *Coherence and Cohesion（连贯与衔接）*：信息组织是否有逻辑，段落推进是否清楚，衔接手段是否恰当。靠机械堆砌连接词并不能加分。

+ *Lexical Resource（词汇资源）*：描述趋势、程度与比较的词汇是否准确、是否足够丰富，能否用同义表达改写题目而不生造词。

+ *Grammatical Range and Accuracy（语法多样性与准确性）*：句式是否灵活，时态与比较结构是否用对，语法错误是否影响理解。

四项同等重要，但考生最容易在 Task Achievement 上吃亏，因为它是"方向分"：图读错了、overview 没写、主要特征选偏了，后面三项写得再漂亮也救不回来。下面这套整体打法，就是围绕这四项展开的。

考场上拿到题，先别急着写。用一两分钟做三件事，能避免大部分灾难性的失分。

+ *判断题型*。是动态图还是静态图？是一个图还是多个图？是数据图还是示意图？题型决定结构、时态与动词。

+ *读清标题、坐标与单位*。横轴是什么（年份、年龄、类别）？纵轴是什么（人数、百分比、金额）？单位是百万还是千？单位看错，整篇数据都跟着错。

+ *圈出主要特征*。在图上找出最显眼的对比与变化：最大值、最小值、交叉点、增幅最大的一项、保持不变的一项。这些就是你正文要写的东西。

题目说明里"make comparisons where relevant"不是客套话。单线图要点出高低与交叉，多线图要做组间比较，柱状图要横向比类别、纵向比时间，地图要比较两期布局，流程图要交代顺序。比较是 Task Achievement 的硬性要求。


== 分清七类图表

图表类型不同，写法也不同。本书后面按七类分别展开，这里先给出判别与应对的总框架。

#figure(
  table(
    columns: (auto, 1fr, 2fr),
    table.header(
      align(center)[*类型*], 
      align(center)[*典型问法*], 
      align(center)[*写法要点*]),
    align: left + horizon,
    [数据·动态], [同一批对象随时间变化（线、柱）], [看趋势：上升/下降/波动/持平；注意时态多用过去时；正文按趋势或对象分组，重点是变化幅度与高低排序。],
    [数据·静态], [同一时间多个对象的对比（柱、饼、表）], [看差异：谁最大谁最小、谁是谁的几倍；用一般现在时；正文按数值大小或逻辑类别分组。],
    [数据·混合], [图 + 表、柱 + 线组合], [先分别读懂每块材料，再找它们的联系；overview 要覆盖各自最主要特征，正文分段处理。],
    [示意图·地图], [两期地图、规划前后对比], [看布局变化：新增、拆除、替换、移位；用被动语态与方位词；时态用过去/现在/将来；不解释原因。],
    [示意图·流程], [生产、加工、自然过程], [看顺序：起点到终点、分叉与汇合；用顺序词与被动语态；不出现个人评价；若题目含未来阶段则相应改时态。],
  ),
  caption: [Task 1 图形分类与写法要点],
  placement: none,
)

动态图与静态图的区别尤其关键。动态图（如曲线图、跨年份柱状图）写的是"变化"，核心动词是 rise / fall / fluctuate / level off，时态以过去时为主；静态图（如饼图、某一年份的柱状图或表格）写的是"差异"，核心动词是 account for / represent / be the largest，时态用一般现在时。一张图里既有时间又有类别时，先判断主任务是比时间还是比类别，再决定分组方式。

地图与流程图属于"非数据图"，没有数字可抄，评分重点转为*空间/顺序的组织与语言准确度*。地图的得分点是抓住最显著的布局变化（如某建筑被拆除、新道路建成），流程图的得分点是完整交代主要阶段与关键分支。不要把这两类写成数据报告，也不要加入图中没有的原因解释。


=== 按图型找主要特征

上面的分类解决"怎么写"，这一步解决"写什么"。读图时按图型走一遍下面的清单，主要特征基本就浮出来了。

/ 柱图与曲线图: 先看标题定话题，再读横纵轴与单位（人数、年份还是百分比）；接着看整体走势和组间差异，最后留意相似处与保持不变的区间。有时间段就判断过去、现在还是将来，据此决定时态。

/ 表格: 表格没有图形可依赖，线索全在标题、行列标题和单位里。先读标题，再看各行各列代表什么，把单位记牢，然后才找最高、最低与变化最大的格子。

/ 饼图: 饼图永远是百分比。先确认各项加起来为 100%，再挑出最大和最小的扇区，其余按大小排序；若是两张饼图，重点比较同一类别在两图中的占比变化。

/ 流程图: 先分清线性还是循环——线性有明确的起点和终点，循环则周而复始。再数清步骤（多的话顺手编号），看能否分成几个阶段，找出原料与成品，最后确认有没有分支或汇合。

/ 地图: 地图通常给两到三期，分别代表过去、现在或未来规划。先认准方位与图例，再逐一看新增、拆除、替换和移位，挑变化最显著的几处写。

有一点值得放平心态：雅思考的是英语，不是数学。图中不需要复杂计算，能读多少写多少，把注意力放在准确描述与清楚比较上就够。


== 时间分配与文章结构

小作文建议用20分钟完成，*建议先于大作文写*——它耗时更可控。推荐节奏如下。

#figure(
  table(
    columns: 3,
    table.header(
      align(center)[*阶段*], 
      align(center)[*用时*], 
      align(center)[*要完成的事*]),
    align: left + horizon,
    [读图与规划], [2分钟], [判断题型、读单位、圈主要特征、想好四段怎么分。],
    [开头与概述], [4分钟], [改写题目；用 1–2 句写出最主要的趋势或差异，不写数字。],
    [两个主体段], [12分钟], [每段围绕一个主要特征，挑关键数据展开，作比较。],
    [检查], [2分钟], [查拼写、时态、单复数、数据、词数与开头是否抄题。],
  ),
  caption: [小作文20分钟写作节奏],
  placement: none,
)

这个节奏里最容易被挤掉的是"检查"。留出两分钟，能挽回许多本来可以避免的语法与拼写错误。宁可正文少写一个次要数字，也不要把检查时间省掉。

篇章结构上，小作文的通用结构是四段：开头、概述、两个主体段。图特别简单时可以压成三段（把两个特征合在一段），但概述不能省。

#tip-box[
  小作文的通用 4 段结构为：

  + 改写题目，1–2 句。只交代图的内容，不写趋势，不写数据。
  + 概述：概括主要特征，1–2 句。如果只能用一句话概括这张图，你会说什么？
  + 主要特征一，用数据展开，3–4 句。
  + 主要特征二，用数据展开，3–4 句。
]

=== 开头段：改写题目，仅此而已

开头只需一句话，作用是告诉考官"我看懂题目了"。方法是把题目的核心词换成同义表达，而不是原句照抄。

#figure(
  table(
    columns: 3,
    table.header(
      align(center)[*题目原句*], 
      align(center)[*不合格：照抄*], 
      align(center)[*合格：改写*]),
    align: left + horizon,
    [The graph shows the number of visitors to a museum between 2000 and 2010.],
    [The graph shows the number of visitors to a museum between 2000 and 2010.],
    [The line graph illustrates how many people visited a museum over the decade from 2000 to 2010.],
  ),
  caption: [开头段改写示例],
  placement: none,
)

改写时有几条稳妥的套路：

- show → illustrate / depict / compare / provide information about；
- the number of → how many / the figure for；
- between X and Y → from X to Y / over the period from X to Y / during the decade。

名词与动词搭配要自然，"the amount of visitors"这类错误会直接扣词汇分（visitors 可数，用 the number of）。开头段*不写趋势、不写结论、不发表观点*，这是概述段的任务。

=== 概述：全篇最重要的一段

概述（overview）用 1–2 句概括整张图最主要的一两个特征。可以把它当作一道测试题：*如果只能说一句话告诉别人这张图讲了什么，你会说什么？* 那句话就是 overview。

#important-box[
  概述里*不要出现具体数字*。它要的是概括性语言：总体上升、基本持平、A 始终高于 B、最显著的变化发生在……。具体的百分比和数值留到主体段去写。把数字搬进概述，会让它退化成正文的重复。
]

- 动态图写总体趋势：The number of X rose steadily over the period, while that of Y remained relatively stable.

- 静态图写最大差异：A was by far the largest category, whereas B and C accounted for similar, much smaller proportions. 

- 地图写最显著的布局变化：The most striking change is the replacement of the ... by a .... 

- 流程图写整体过程：The process consists of several stages, beginning with ... and ending with ....

没有概述是Task Achievement最常见的硬伤之一，往往直接把这一项压在较低分档。请把它写成独立的、以 Overall、It is clear that、The most striking feature is 开头的自然段。


=== 主体段：选特征，不抄数字

两个主体段各写一个主要特征。选特征时问自己：哪两组数据最值得比？哪条线的变化最突出？哪两个类别的差距最大？选定的特征要能支撑 overview 的概括，段与段之间按逻辑递进（如"先总体趋势，再组间差异"或"先最大项，再其余各项"）。

写段落时记住*选取而非罗列*。一张表有几十个数字，你只需要挑那些能说明主要特征的：极值、交叉点、变化最大或最小的一项、成组相似的类别。常见错误有两种：一是逐格抄数字，写成没有重点的清单；二是只写趋势不提供数据支撑，段落空洞。好的主体段是"概括 + 关键数据 + 比较"的组合——先说"This category saw the most dramatic rise"，再用"from 20% to 55%"把它坐实，最后指出"overtaking X in 2005"。

数据表达要准确。如：

- 百分比用 a large / small proportion
- 人数用 a large / small number
- 比较倍数用 twice as many as、three times the figure for。
- 数值不必精确到小数，但要与原图一致：约数用 approximately / roughly / just over / just under，避免把"接近 50%"写成"超过 50%"。


== 写作技巧

=== 开头与总趋势词汇

小作文的词汇与语法是"服务于描述"的。准确使用熟悉的表达，比堆砌华丽但用错的词得分更高。下面几节把入门到进阶的表达按用途整理，挑自己用得顺的记牢即可，不必全背。

开头段改写题目时，可以把 show 换成更书面的动词：demonstrate（显示）、illustrate（说明）、portray / depict（描绘）、outline（概述）、highlight（突出）、examine / explore（审视、探究）。例如 The bar graph clearly demonstrates the significant increase in sales over the past year。选择时要贴合物件：graph / chart / table 搭配不同，别生硬套用。

描述总体趋势的常用词按方向分两组：

/ 上升: increase、rise、grow、climb（稳步上升）；surge、skyrocket、soar（急升猛涨）；spike（短暂冲高）；upward trend（上升趋势）

/ 下降: decrease、fall、decline、drop（下降）；plummet、plunge（急跌猛降）；dip（小幅短暂回落）；downward trend（下降趋势）

/ 波动与持平: fluctuate / oscillate / undulate（波动）；plateau / level off（趋平后稳定）；stagnate（停滞）；remain stable / stay constant（持平）；steady trend（平稳走势）

这些词既能作动词也能作名词，搭配要得当：a sharp rise in prices 与 prices rose sharply 都对，但 prices risen sharply 缺助动词是错的。程度副词放对位置：rose sharply，不是 sharply rose（刻意倒装除外）。

=== 程度、极值与倍数

/ 描述变化: 动词与修饰语要搭配得当。按程度大致可分三档：

- *小幅*：slight / modest / marginal + rise / increase / fall / decline
- *中幅*：steady / gradual / moderate / significant + change
- *大幅*：substantial / considerable / dramatic / sharp + rise / fall

/ 表示速度: abrupt / rapid / quick / swift（快）、steady / gradual / moderate（中）、slow / gentle / marginal（慢）；副词对应 abruptly / rapidly / quickly / swiftly、steadily / gradually / moderately、slowly / gently / marginally。表示变化幅度另有 substantial / considerable / significant / huge / enormous（大）、moderate / slight（小 / 中），副词形式 substantially / considerably / significantly / hugely / enormously / moderately / slightly / minimally。

/ 峰值与谷值: reach a peak / hit a high of 表示最高点，bottom out / hit a low of 表示最低点；peak 和 bottom out 可直接作动词。crest、summit、pinnacle、apex / vertex 同为"顶点"，trough、nadir、floor 为"谷底"，但偏夸张，图表写作里 reach a peak / hit a low 已经够用，知道其余词即可，不必硬塞。

/ 倍数变化: double / triple（treble）/ quadruple / halve 比 "increase by X times" 干净。两倍说 twice as high as 或 twice the figure for，三倍说 three times as much。注意 doubled 是"变成两倍"，increased by two times 容易被理解成"增加了两倍"，含义不同。表示"相同 / 大约相同"可用 exactly / precisely the same、roughly / practically the same。

/ 近似与比较: just over / just under、approximately / nearly / around / close to 用来限定近似值；描述占比还可说 X out of Y、X in every Y、a proportion / fraction / share of。比较差异用 marginally（略微）、substantially / considerably / markedly（显著地）、relatively / comparatively（相对地）、by comparison / in contrast to / as opposed to（对比）；表示相似可用 bear a striking resemblance to、share many similarities with、have a lot in common、be comparable to、in many respects。这类词用对一个，往往比换一个冷僻动词更得分。

比较结构要写完整：A was higher than B、A was twice as high as B、A accounted for a larger proportion than B。"more higher than"这类双重比较是典型错误。

=== 高阶词汇与常用搭配

多数考生反复使用 increase、decrease、fall、fluctuate、climb 这些词，堆多了反而限制词汇分。下面一组高阶词可以在确有其意时替换基础表达，但*宁准勿炫*：拿不准就不要用。

/ 替换基础动词: constitute（= make up / comprise，构成）、correlate（= connect / relate，相关）、proportional to（成比例）、discrepancy / disparity（差异）、incline（= tend，倾向）、augment（= increase，增加）、alleviate / mitigate / abate（= reduce，减轻）、escalate（= rise rapidly，急升）、attain（= reach / achieve，达到）、prevail（= dominate，占主导）、ameliorate（= improve，改善）、impede（= hinder，阻碍）、intermittent（= sporadic，间歇的）、unilateral（单方面的）、unprecedented（前所未有的）、penultimate（倒数第二）。

/ 常见升降表达: illustrate / as the diagrams suggest / from this graph it is quite evident that 引出描述；slump / dive / go into free-fall / take a nosedive / slide（下跌）；soar / skyrocket / surge（飙升）；deteriorate（恶化）；plateau（趋平）；steep（陡峭的）；dramatic（显著的）；gradual（渐进的）；decline（下降）；upward / downward trend（升 / 降趋势）。

/ 描述与列举: delineate（详述）、elaborate（展开）、enumerate（逐一列举）、respectively（依次地）、consecutively（连续地）、trifling（微不足道的）、substantial（可观的）、remained stable（保持稳定）、stood at（处于某数值）、acclivity（上坡）/ declivity（下坡）、radically（彻底地）。

/ 常用搭配: show a significant increase/decrease、experience a rapid rise/fall、display a steady growth/decline、present a sharp increase、reflect a gradual change、reach a high/low point、remain constant/stable、sustain a steady pace、register a sharp increase、represent a minor/major shift、demonstrate a clear trend、display a noticeable pattern。这些搭配不必全记，挑几个有把握的用熟就好。

=== 正式语体与过渡衔接

小作文是正式报告，避免 go up / go down / a lot of / kids 这类口语词，改用 increase / decrease / much / many / children。下面是常见的口语—正式对照：look at → examine、find out → discover、point out → indicate、get → obtain、think about → consider、seem → appear、show → demonstrate / illustrate、start → commence、keep → retain、but → however、so → therefore / thus、also → in addition / additionally、in the meantime → in the interim、in the end → finally、lots of → much / many、cheap → inexpensive、get together → assemble、put off → postpone、end up → conclude、make up → compose、huge → enormous、tiny → minuscule。同义替换要谨慎："100% 规则"——没把握是同义词就不要换，照抄原词远远好过用错词。

段落过渡词按时间顺序有 then、next、after、afterwards、subsequently、following that、followed by、previously / former / latter、prior to、simultaneously、during、finally；按逻辑关系有 in addition、additionally、while、likewise、in contrast、however、besides、moreover、on top of that、on the other hand、furthermore、similarly、nonetheless。描述数据时还常用 reached、attained、surpassed、achieved、maintained、retained、peaked、bottomed out、varied、fluctuated、hovered、marginally。段落内部的过渡要准确，不要为了"显得有连接"而堆砌。

=== 语法与时态

/ 时态跟着数据走: 有年份就看年份——过去的数据用一般过去时（Sales rose in 2010.），没有年份或泛指图表用一般现在时（The chart shows / accounts for.），未来数据用将来时（will / is projected to / is expected to）。常用时态还包括现在完成时、现在完成进行时和将来完成时。关键是别频繁换时态：只在表达某一信息确实需要时才切换。

/ 地图与流程多用被动语态: The old theatre was demolished and a car park was built in its place. The mixture is heated and then poured into moulds. 被动语态能突出动作对象，符合"客观描述"的语体。

/ 句式要有变化: 简单句、分词结构、which 引导的从句穿插使用：The number doubled, reaching a peak of 2 million in 2005. / After peaking in 2005, the figure fell steadily. 通篇都是"What + be + 数字"的简单句，会限制 Grammar 一项。

/ 主谓一致与单复数: The number of visitors was ...（number 单数），但 A number of visitors were ...（许多，复数）。data 在学术写作中常作复数，但 the figure 是单数。

/ 介词: 介词把名词、代词与句子其他部分连起来，小作文里最容易出错。of 表所属或来源（the trend of energy consumption）；in 表较大范围或时间（in the month of June）；on 表表面或时间点（the highest point on the graph is in August）；to 表方向或终点（from January to December）；from 表起点或来源（collected from different sources）；by 表动作执行者或手段（analysed by experts）；with 表伴随或关联（presented with clear data）；between 用于两者之间（the difference between the two data sets）；among 用于三者以上的群体（highest among the cities）。

/ 冠词: 特指或上文已提过的名词前用 the（The graph shows the trend.）；首次提到的单数可数名词用 a / an（A bar graph is a useful tool.）；不可数名词（energy、information）与泛指复数名词（cities、months）前不加冠词；最高级前用 the（the highest point）；特指的地理名称前用 the（the United States）。冠词用错常不影响大意，但积累多了会拉低语言分。

=== 连贯与衔接：让考官跟上你的思路

段落内部与段落之间要有清晰的逻辑。衔接主要靠三种手段：

/ 逻辑连接: Overall、By contrast、Meanwhile、In contrast to this、After that、As a result。这些词标明关系，但每篇用六到八个即可，过多反而显得机械。

/ 指代: 用 this / these / it / they / such a trend 回指前文提到的内容，避免重复同一串名词。指代必须清楚，不能让读者猜"it"指什么。

/ 词汇衔接: 用同义词与上下义词串联，如 visitors → tourists → arrivals；car ownership → the proportion of households with a car。这比反复使用同一个词更自然，也是 Lexical Resource 的得分点。

不要给段落标号（First paragraph、Secondly 之类的小标题），写成自然段即可。段内按"概括 → 数据 → 比较"推进，段间用 overview 与主体段的顺序建立预期：overview 先说总趋势，主体段就按总趋势展开。

=== 交卷前的自查清单

最后两分钟，按下面几项快速扫一遍，能挽回不少本可避免的失分：

- *字数*：是否达到 150 词（写 160–180 词比较从容）？
- *四段*：开头、overview、两个主体段是否齐全？overview 独立成段了吗？
- *开头*：是改写而非照抄吗？有没有混入趋势或观点？
- *数字*：抄进正文的数据与原图一致吗？单位（%、百万、千）对吗？
- *时态*：过去的数据用过去时了吗？预测用将来时了吗？
- *比较*：有没有做相关比较，而不是只报数？
- *语言*：单复数、主谓一致、拼写是否过关？有没有重复堆砌同一个词或同一个连接词？
- *边界*：有没有出现图中没有的原因、评价或图外信息？

把这张清单变成习惯，考场上就不用临场回忆规则——它已经变成动作了。

下面的范文集合中，我们按图形逐类拆解，把这套整体打法落实到每一种题型上。


== 范文集合

=== #awesome[表格]
#include "表格.typ"

=== #awesome[柱状图]
#include "柱状图.typ"

=== #awesome[曲线图]
#include "曲线图.typ"

=== #awesome[饼状图]
#include "饼状图.typ"

=== #awesome[混合图]
#include "混合图.typ"

=== #awesome[地图]
#include "地图.typ"

=== #awesome[流程图]
#include "流程图.typ"
