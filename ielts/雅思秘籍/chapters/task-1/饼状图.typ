#import "@preview/bookly:5.3.1": *
#import "../../utils.typ": *


饼状图把一个整体切成若干扇区，每个扇区的大小与它所代表的类别占比成正比，因此展示的永远是百分比或构成比例。它适合表现可以分解成类别的数据，比如各年龄段人口比例、各产品的销售占比、家庭预算的支出分布。

小作文里你要描述各扇区的占比、比较不同类别、找出主要分布特征。先确认各扇区加起来为 100%，再挑出最大和最小的部分；若是两张饼图，重点比较同一类别在两个年份的占比变化。


==== 上班族时间分配

#prompt(src: "2026-09")[
  The charts below（@上班族时间分配）show the percentage of time working adults spent doing different activities in a particular country in 1958 and 2008.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../../images/上班族时间分配.png", width: 70%),
  caption: [上班族时间分配])<上班族时间分配>

#resp(src: "某考生", ord: 1)[
Information is presented in two pie charts which compare the amount of time, in percentage, that employees spent on six different activities in a country between 1958 and 2008.

Overall, it can be clearly seen that while each activity that working adults did experienced a wide variety of changes, working and sleeping were the most and the second most popular categories in both years respectively. In addition, the most significant change in employees' behavior was travelling to work.

Turning to first main feature, working ranked first in activity that working adults spent their time on over the survey period, contributing to 33% in 1958 and 42% in 2008. Next, sleeping ranked second in the activity that employees did. In 1958 the amount of time that employees slept was an exact 32%, before decreasing slightly to a precise 25% in 2008.

Turning to another main feature, with respect to going out, the popularity of this activity decreased noticeably from a modest 19% in 1958 to only 6% in 2008. Nevertheless, there was also an increase of 5% in relaxing at home. In 1958 only 8% of working adults spent their time on this activity. After that the popularity of this activity rose to a modest 13% in 2008. The last key point to note is travelling to work which rose fourfold from a precise 2% in 1958 to an exact 8% in 2008.]

#appraise(ta:9, cc:9, lr:8.5, gra:9)[在任务完成方面，概述以一句 while each activity... experienced a wide variety of changes 带过全图，随即点出工作与睡眠始终居前两位、通勤变化最显著两条主线，没有堆砌数字，也没有把细节提前透支；主体按升、降分组，工作 33%→42%、睡眠 32%→25%、通勤 2%→8% 逐一与原图核对无误。把最大、第二大的类别与变化幅度最大的类别分开陈述，正是关键特征选取的范例。

在连贯与衔接方面，四段排布清楚：开头改写题目，概述定调，主体两段一升一降。Turning to the first main feature、Turning to another main feature、The last key point to note is 三句路标把两段串成递进顺序，段内先总说再分说，末了用 Nevertheless 引出 relaxing at home 的反向变化，逻辑紧密而不堆砌连接词。

在词汇运用方面，a modest 19%、an exact 32% 与 rose fourfold 把该概括与该精确之处分别交代清楚，modest 这类限定词与精确数值相配，分寸把握得当。以下表达可继续积累：

- "a modest 19%" → a relatively small 19% / a modest share of 19%（限定词贴近占比，不夸大程度）

- "rose fourfold" → increased fourfold / quadrupled（倍数表达可直接替换，语气更简练）

- "the most significant change in employees' behavior" → the most striking change in how time was spent（去掉行为评价色彩，落到时间分配本身）

在语法多样性与准确性方面，while each activity that working adults did experienced a wide variety of changes 以 while 引导对比置入概述，主句再落到两个居前的类别；Next, sleeping ranked second in the activity that employees did 用序数词承接上文，The last key point to note is travelling to work 以名词短语作表语收束，句式有变化。以下句型可供仿写：

- while 引导的对比状语从句：While each activity changed to some extent, working and sleeping remained the two largest categories. 例：While going out declined sharply, time spent at home rose modestly.

- 倍数表达 + 精确数据：... rose fourfold from a precise 2% in 1958 to an exact 8% in 2008. 例：Commuting increased threefold, from 2% to 6%, over the same period.

- there was + 变化幅度 + in：There was also an increase of 5% in relaxing at home. 例：There was a marked rise of 7 percentage points in time spent working.

全篇只有客观描述，无一句议论或图外信息，把概述、升降分组与精确数据结合起来，便是小作文规范的写法。]

#resp(src: "某考生", ord: 2)[
The two diagrams compare the proportion of time spent by adult workers in a specific country on different activities over a 50-year period, from 1958 to 2008.

Overall, it can clearly be seen that in 1958, adult workers divided their time roughly equally between work, sleep, and other activities. However, over the next five decades, there was a remarkable increase in working hours, a significant decrease in sleep time, and the total time allocated to other activities remained nearly unchanged.

It is surprising that adult workers spent almost the same amount of time sleeping (32%) as they did working (33%) in 1958. However, by 2008, they slept 7% less (25%) and worked 9% more (42%), which represents a remarkable increase in working hours. As a result, the time they spent at home for relaxation increased from 8% to 13%. In contrast, the time spent going out with friends and family declined dramatically by one-third, from 19% to 6%. The most striking change, however, was the significant increase in time spent traveling to work, which quadrupled from 2% to 8% over the 50 years.]

#appraise(ta:8.5, cc:8.5, lr:9, gra:9)[在任务完成方面，概述把 1958 年工作、睡眠与其他活动大致均分、此后工作上升睡眠下降的大格局说清楚，主体抓睡眠与工作的对比、外出锐减、通勤翻两番三个重点，working 33%→42%、sleeping 32%→25%、going out 19%→6%、travelling 2%→8% 与原图逐项吻合，quadrupled 与 by one-third 都经得起核对。唯一需收紧的是概述末句 the total time allocated to other activities remained nearly unchanged：在家放松单项由 8% 升至 13%，若把 other activities 理解为各项合计尚可成立，单独点名则与主体数据不合。

在连贯与衔接方面，四段层层推进，概述用 However 转出五十年间的变化，主体以 It is surprising that... 起笔，再由 However、As a result、In contrast 串接各组数据。其中 As a result 用得不当：relaxing at home 从 8% 升到 13% 与 going out 下降并无因果关系，改为 Meanwhile 即可并列两事；其余转折与对照词都贴切，未出现堆砌。

在词汇运用方面，a remarkable increase、a significant decrease、declined dramatically by one-third、quadrupled 都是描述占比变化的地道搭配，remarkable 与 significant 又避免了同一强调词的重复。几处表达可更贴合题目与小作文规范：

- "adult workers" → working adults（与题目原词统一）

- "there was a remarkable increase in working hours" → working hours rose sharply（去掉 there be 结构，趋势动词更直接）

- "the time spent going out declined dramatically" → going out fell sharply（主语落到活动本身，简洁）

- "traveling" → travelling（英式拼法与全文一致）

在语法多样性与准确性方面，almost the same amount of time sleeping (32%) as they did working (33%) 用 as...as 式同级比较带出两项对照；which represents a remarkable increase in working hours 以非限制性定语从句承接前句数据；which quadrupled from 2% to 8% over the 50 years 把变化幅度嵌在同一句里，信息密度高而句法清楚。以下句型可供仿写：

- almost the same ... as ... 同级比较：They spent almost the same amount of time sleeping as they did working. 例：The figure for snacks was almost as high as that for dinner.

- which 引导的非限制性定语从句：..., which represents a significant increase in working hours. 例：Sleeping fell to 25%, which represents a marked decline over the period.

- which + 趋势动词 + from...to...：..., which quadrupled from 2% to 8% over the 50 years. 例：Commuting rose fourfold, from 2% to 8%, within five decades.

把 As a result 与概述末句处理妥当，这篇在数据和语言上已相当成熟。]

#resp(src: "某考生", ord: 3)[
The pie graphs illustrate the amount of time spent by a working class on six different activities (working, relaxing at home, sleeping, travel to work, going out, and others interests) in a country in the year 1958 and 2008.

Overall, the percentage of time spent on all activities had increased in 50 years but going out with friends and sleeping shows a decrease in 2008 as compare to 1958.

In 1958, people spent one-third of the time working, which increased in 2008 by 9% and it remained the top priority among working adults. However, people spent the least time on travelling to work in 1958, which was 2% though by 2008 people started spending 8% of their time commuting to work.

It is evident from both the graphs that people spent almost one-fifth of the time with their family and friends in 1958 which was the third most time-consuming activity. On the contrary, in 2008, this activity became the least preferred activity with only 6% of the time. People also deprived of their sleep in 2008 as it decreased from 32% to 25%.]

#appraise(ta:7, cc:7, lr:7, gra:7)[在任务完成方面，概述想抓工作、睡眠、外出的变化，方向是对的，但有硬伤：the percentage of time spent on all activities had increased 与同句 going out with friends and sleeping shows a decrease in 2008 as compare to 1958 自相矛盾，all activities 应改为 most activities，或拆成两句分说升降；此外概述未点出工作始终占比最大、通勤变化最显著这两项关键特征，只报涨跌方向，信息价值打了折扣。主体挑工作、通勤、外出、睡眠四点，没有逐块念图，33%→42%、19%→6%、32%→25%、2%→8% 也基本无误，这是本篇得分的基础。

在连贯与衔接方面，四段安排尚完整，但段间推进偏松散：In 1958... However... On the contrary... 把四组数据并列摆出，缺少按升、降或按占比大小分组的意识；第三段的 It is evident from both the graphs that... 与第二段开头句式重复，未起到重新聚焦的作用。衔接词本身如 However、On the contrary 使用无误，问题在于结构层次而非连接词堆砌。

在词汇运用方面，one-third of the time、almost one-fifth of the time 这类分数表达把占比说得直观，spent 8% of their time commuting to work 也贴合时间分配的语境；但主观色彩与搭配错误拉低了这一维度：a working class 不是 working adults 的对应说法；the top priority、the least preferred activity 带价值判断，用于饼图不合分寸；as compare to 更是搭配错误。以下替换请逐一记取：

- "a working class" → working adults（与题目描述一致）

- "the top priority" → the largest share；"the least preferred activity" → the smallest category（去掉偏好判断，回到占比）

- "the most time-consuming activity" → the third largest category；"as compare to" → compared with（前者按占比排序，后者为固定过去分词形式）

在语法多样性与准确性方面，which increased in 2008 by 9% 用非限制性定语从句承接数据是可取的；但 going out with friends and sleeping shows a decrease 主语为两项活动，谓语却用单数 shows，应为 show；People also deprived of their sleep 缺反身代词，应为 deprived themselves of sleep，或径直写成 slept less；此外 had increased 与全文一般过去时的叙述基调不合。以下句型可供仿写：

- 非限制性定语从句补充变化：Working, which rose by 9%, remained the largest category. 例：Commuting, which quadrupled over the period, was still the smallest category.

- 并列主语 + 复数谓语：Going out and sleeping showed a decrease in 2008. 例：Working and sleeping remained the two largest categories throughout.

- 过去分词短语作状语：Compared with 1958, going out fell to 6% in 2008. 例：Compared with the earlier year, time spent sleeping declined noticeably.

把矛盾句、搭配和主谓一致逐项改准，文章的意思就能准确传达。]

#resp(src: "某考生", ord: 4)[
The pie charts illustrate the proportion of time cost by different activities for the working adults in a certain nation in 1958 and 2008.

Looking from an overall perspective, the percentage of time spent on working, relaxing at home and other interests or playing sports were increased in the given years. However, the time of other three activities consumed were decreased at the same time.

In terms of the events which experienced an increase of time, the percentage of time of working rose 9 percent, up to 42 percentage in 2008 and become the most time-consuming activity. The activities of relaxing at home and other interests or playing sports were separately increased 5 percentage and 2 percentage in terms of time consuming.

As regards to going out, travel to work and sleeping activities, they were all decreased in different percentage of time. The most noticeable one was going out with friends or family, which dramatically dropped from 19 percentage to 6 percentage, approximately one third of the former proportion in 1958. As for the percentage of sleeping and travel to work, they were both declined over the given fifty years.]

#appraise(ta:7, cc:7.5, lr:6.5, gra:7)[在任务完成方面，概述按升、降把六项活动分成两组，主体顺着分组展开，19% 降到 6%、通勤 2% 涨到 8% 等关键数字核对无误；但概述只说三项增加、三项减少，未点出工作始终占比最大、外出降幅最显著这两项主要特征，也没有指出通勤虽涨仍是最小的类别之一，关键特征选取不够聚焦，这是得分止步的原因。开头 the percentage of time cost by different activities 中的 cost 用词也不准确，应为 spent on。

在连贯与衔接方面，两段主体分别以 In terms of the events which experienced an increase of time 与 As regards to going out, travel to work and sleeping activities 领起，与概述的升降分组对应，条理是清楚的；每段先列类别再报数字，最后以 As for the percentage of sleeping and travel to work 收束。问题在于 As regards to 多了一个 to，规范形式为 As regards，衔接词本身的形态需修正。

在词汇运用方面，the most noticeable drop、approximately one third of the former proportion 尚能表达降幅，但把 percentage 当百分号使用是这一维度失分的主因：from 19 percentage to 6 percentage、up to 42 percentage、rose 9 percent 都不规范，规范写法是 from 19% to 6%、to 42%、by 9 percentage points，percentage 与 percent 不能直接跟在数字后代替 %。以下几组表达需改准：

- "time cost by different activities" → time spent on different activities（搭配固定，符合时间分配的语境）

- "were increased / were decreased" → rose / fell；"they were both declined" → both declined（涨跌动词多用主动，去掉多余被动）

- "As regards to" → As regards；"up to 42 percentage" → to 42%（前者去多余介词，后者改用百分号）

在语法多样性与准确性方面，The activities of relaxing at home and other interests or playing sports were separately increased 5 percentage and 2 percentage 把不及物的 increase 用作被动，语法上不成立，应改为 rose by 5 and 2 percentage points；which dramatically dropped from 19 percentage to 6 percentage 的从句结构本身可取，数值写法错误另计；rose 9 percent, up to 42 percentage in 2008 and become the most time-consuming activity 中 become 承接过去叙述应为 became。以下句型可供仿写：

- 主动趋势动词 + by + 幅度：Working rose by 9 percentage points, to 42% in 2008. 例：Time spent commuting increased by 6 points over the period.

- which 引导的非限制性定语从句：Going out, which dropped from 19% to 6%, showed the sharpest decline. 例：Sleeping, which fell by 7 points, was still the second largest category.

- with 复合结构补出数值：..., with 21% and 10%, respectively. 例：Relaxing at home rose to 13%, with going out falling to 6%.

先纠正数字与被动语态的写法，再补上概述里的关键特征，表达就准确了。]

==== 美国人三餐营养摄入

#prompt(src: "剑14-1")[
  The charts below（@美国人三餐营养摄入）show what percentage of their daily intake of various nutrients the average person in the USA consumes in each meal and in snacks. These nutrients may be unhealthy if eaten too much.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../../images/三餐与零食营养摄入占比.png", width: 70%),
  caption: [美国人三餐营养摄入])<美国人三餐营养摄入>

#resp[
The bar charts compare the average American's daily intake of some nutrients (sodium, saturated fat, and added sugar) as a percentage contribution from breakfast, lunch, dinner, and snacks. Note that these nutrients may lead to health issues if eaten too much.

Overall, dinner ranks as the top contributor of both sodium and saturated fat. Also, the average American takes more added sugar from snacks than any meals.

Almost half (43%) of the intake of sodium comes from dinner, far surpassing lunch (29%) which ranks second. Both breakfast and snacks contribute a moderate 14% to the daily sodium consumption. The percentage ranking of meal types for saturated fat is roughly in line with sodium, with dinner taking a slightly less prominent role at 37%, followed by lunch at 26%, then snacks (21%) and breakfast (16%).

As for added sugar, the comparison is more drastic. As much as 42% of added sugar comes from snacks, almost double the amount from dinner (23%), the second largest contributor. The figure for lunch and breakfast are 19% and 16%, respectively.]

#appraise(ta:8, cc:8, lr:8, gra:8)[在任务完成方面，四段结构标准，开头改写题目，概述点出晚餐是钠和饱和脂肪的最大来源、零食是添加糖的最大来源，两项关键特征都点到；主体分钠与饱和脂肪、添加糖两组展开，43%、37%、42% 等峰值与原图一致，数据准确性是这篇的强项。有一处需更正：开头写成 bar charts，原图是三张饼图，应改为 pie charts。概述说零食的添加糖"多于任何一餐"属实，但"几乎是晚餐两倍"已在主体写到，概述不必重复。

在连贯与衔接方面，开头—概述—两组主体的顺序清楚，Also 引出第二个关键特征，主体以 As for added sugar 转入另一组数据，转折自然；The percentage ranking of meal types for saturated fat is roughly in line with sodium 一句把两组数据挂钩，避免割裂。段内用 far surpassing、followed by、then 排顺序，信息密集而不乱。

在词汇运用方面，far surpassing lunch (29%)、a moderate 14%、almost double the amount from dinner 都贴合占比描述的语境，respectively 把并列数据的对应关系交代清楚。以下表达可更简洁准确：

- "as a percentage contribution from" → the share contributed by（省掉一层绕弯的名词化结构）

- "far surpassing" → well ahead of（比较语气更平实，不与图外评价相连）

- "moderate 14%" → a similar 14%（与前一句呼应）

- "almost double the amount from dinner" → almost twice that from dinner（用 that 指代 figure，更简洁）

在语法多样性与准确性方面，far surpassing lunch (29%) which ranks second 以现在分词短语作补充说明、后接定语从句点出名次；with dinner taking a slightly less prominent role at 37%, followed by lunch at 26% 用 with 复合结构加过去分词串起排序；Almost half (43%) of the intake of sodium comes from dinner 以分数加百分比作主语，主谓一致。需改一处：The figure for lunch and breakfast are 19% and 16% 主语为两项，谓语应为 The figures ... are。以下句型可供仿写：

- 分数/比例 + 百分比作主语：Almost half (43%) of the intake comes from dinner. 例：Just over a third of the sugar comes from snacks.

- with + 名词 + 现在分词 + 过去分词：..., with dinner taking a slightly less prominent role at 37%, followed by lunch. 例：..., with snacks accounting for 42%, followed by dinner at 23%.

- 倍数比较 + 同位语：..., almost double the amount from dinner, the second largest contributor. 例：Snacks supplied 42%, almost twice that from dinner, the next largest source.

挑对特征、数据可靠，再把主谓一致与开头图表类型改准，这篇便无可指摘。]

==== 三国出口商品目的地

#prompt(src: "2018-09")[
  The pie charts（@三国出口商品目的地）show the destination of export goods in three countries in 2010.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../../images/三国出口商品目的地.png", width: 85%),
  caption: [三国出口商品目的地])<三国出口商品目的地>

#resp(src: "某考生")[
The given pie charts illustrate the percentage breakdown of goods exported from three South American countries, in 2010.

It is clear that while Argentina and Chile's exports were distributed more evenly amongst other nations, the large majority of Mexico's exports were to the USA.

From the charts it can be seen that Argentina and Chile's export trends were almost identical, with the majority of their exports going to other Latin American countries, at 38% for Argentina, and 31% for Chile. Meanwhile, 26% of Argentina's exports went to Europe, 16% to the USA, and 20% to other countries. Similarly, Chile's exports consisted of 30% to Europe, 18% to the USA, and 21% to other countries.

In contrast, the large majority of Mexico's exports were to the USA, at 82%. The remaining exports from Mexico were to Europe, at 6%, other Latin American countries, at 6%, and other countries, also receiving 6%.]

#appraise(ta:8, cc:8, lr:8, gra:8)[在任务完成方面，四段结构清楚，概述用 Argentina and Chile 对 Mexico 的对比立住全文主线，主体两段分别铺开两国数据与墨西哥的出口去向；38% 流向拉美、31%、82% 输美与原图逐项对得上。概述说阿根廷和智利出口分布更均匀属实，两国四大去向均在 16–38% 之间，没有过度集中到某一目的地。须改一处：开头 three South American countries 严格讲不成立，墨西哥位于北美，写作 three countries 即可避开争议。

在连贯与衔接方面，开头一句改写题目，概述先立对比，主体先合述阿根廷与智利、再以 In contrast 转写墨西哥，层次分明。Meanwhile、Similarly、In contrast 分别承担并列、类比与转折，各组数字用 at 38% for Argentina, and 31% for Chile 这样的结构对齐，比较关系一目了然。末段三段各 6% 并列写成 at 6%, ... at 6%, and ... also receiving 6%，句式重复，改为 each accounting for 6% 一笔带过更妥。

在词汇运用方面，the large majority、were distributed more evenly amongst、percentage breakdown 都切合出口目的地的语境，the remaining exports 也交代了余量。以下替换可使表达更准确：

- "percentage breakdown" → breakdown（前者略啰嗦）

- "went to the USA" → were shipped to the USA（更贴出口语境）

- "distributed more evenly amongst" → spread across a wider range of destinations（突出目的地分散，而非平均分配）

- "the large majority" → the vast majority（避免与前文 large 重复）

在语法多样性与准确性方面，while Argentina and Chile's exports were distributed more evenly amongst other nations, the large majority of Mexico's exports were to the USA 用 while 把两组情形并置；with the majority of their exports going to other Latin American countries, at 38% for Argentina... 以 with 复合结构附带数据；The remaining exports from Mexico were to Europe, at 6%, ... also receiving 6% 用现在分词短语收尾。以下句型可供仿写：

- while + 对比分句：While Argentina's exports were spread across several destinations, Mexico's were heavily concentrated in the USA. 例：While the two dinners differ in protein, their glucose content is similar.

- with + 名词 + 现在分词作伴随说明：..., with the majority of exports going to other Latin American countries. 例：..., with most of the sugar coming from snacks.

- 现在分词短语作补充说明：..., each destination accounting for roughly a sixth of the total. 例：..., with each meal contributing a similar share of the sodium.

已在用对比组织信息，保持这种挑重点的写法即可。]

==== 两顿晚餐营养成分

#prompt(src: "2026-10")[
  The pie graphs（@两顿晚餐营养成分）show the nutritional consistency of two dinners. Write a report to a university lecturer describing the data.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../../images/两顿晚餐营养成分.png", width: 50%),
  caption: [两顿晚餐营养成分])<两顿晚餐营养成分>

#resp(src: "某考生")[
The given pie charts compare the nutritional ingredients of two different meals. They provide the precise percentages of carbohydrates, protein, glucose, saturated fat and other nutrients in medium baked potato as well as in macaroni.

As is shown by the charts, more than half of the macaroni is consisted of carbohydrates as opposed to 35% in a baked potato. In contrast, while a quarter of the baked potato is composed of protein, it is only 11% of macaroni come from protein.

In terms of sugar content, both dinners have rather similar quantities of glucose, with 15% and 11% in the baked potato and macaroni, respectively. Macaroni contains as twice the percentage of saturated fat as the baked potato, with 21% and 10%. As the other nutrients in the baked potato constitute 15%, the remaining unmentioned ingredients stand at 5% of the macaroni.

Overall, as illustrated by these charts, there are obvious differences between medium baked potato and macaroni regarding their nutritional content. This variety is mainly demonstrated in the carbohydrates, protein and saturated fat.
]

#appraise(ta:8, cc:8, lr:7.5, gra:7.5)[在任务完成方面，数据核对无误：烤马铃薯碳水 35%、蛋白质 25%、葡萄糖 15%，通心粉碳水 52%、饱和脂肪 21%，都与原图一致；通心粉饱和脂肪是烤马铃薯两倍（21% 对 10%）的对比也准确。概述点出两者在碳水化合物、蛋白质和饱和脂肪上的差异，主要特征抓得准，没有把五种成分逐一平均用力。

在连贯与衔接方面，开头介绍图表，主体以 As is shown by the charts、In terms of sugar content 分段推进，as opposed to、In contrast 把两组成分对照起来，段落安排本可成立；但 Overall 一段被放到了最后。雅思小作文习惯把概述置于开头段之后，让阅卷人一上来看到全局，建议把末段移到介绍段之后，主体紧随其后，结构就合规了。

在词汇运用方面，more than half、as opposed to 35%、with 15% and 11% ... respectively 都是描述占比与对照的地道搭配，rather similar 也把糖类差异不大的关系说清楚了。但搭配上有几处硬伤：be consisted of 不成立，quantities of glucose 把百分比当成绝对量，stand at 5% 用于占比也不贴切。以下替换请一并记取：

- "be consisted of" → consist of 或 be composed of（主动形式或被动形式二择一）

- "quantities of glucose" → proportions of glucose（图中是百分比，不是绝对数量）

- "stand at 5%" → account for 5%（占比用 account for 表达）

在语法多样性与准确性方面，while a quarter of the baked potato is composed of protein 用 while 引导对照，with 15% and 11% ... respectively 以介词短语补足并列数据，As the other nutrients ... constitute 15% 以原因状语从句引出推算，句式有层次。需改两处：it is only 11% of macaroni come from protein 结构杂糅，应为 only 11% comes from protein；Macaroni contains as twice the percentage of saturated fat as the baked potato 倍数表达语序有误，应写作 twice as much saturated fat as。以下句型可供仿写：

- while 引导的对比句：While a quarter of the potato is protein, only 11% of the macaroni is. 例：While dinner supplies the most sodium, snacks supply the most added sugar.

- with + 数字 + respectively：Both dinners contain glucose, with 15% and 11%, respectively. 例：The two meals differ in fat, with 21% and 10%, respectively.

- 倍数表达 twice as ... as：Macaroni contains twice as much saturated fat as the baked potato. 例：Snacks provide almost twice as much added sugar as dinner.

观察力不错，把概述位置与上述语法、搭配改准，表达就严谨了。]
