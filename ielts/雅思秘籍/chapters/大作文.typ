#import "@preview/bookly:5.3.2": *
#import "../utils.typ": *

#show: chapter.with(
  title: [大作文（Task 2）],
  abstract: [
    #place(
      top + left,
      dy: -3em,
      image("../images/task-2.svg", width: 40%))

    大作文是雅思写作的主战场，占总分的 2/3。它不考你知道多少，倒要看你能不能在一道给定的题目上把立场说清楚、把道理讲明白。这一章先讲清五种题型各自要什么答案，再讲 40 分钟怎么分配、段落怎么搭、观点怎么展开，最后落到六类常考话题的现成框架上。书中50篇范文逐篇附评，评的不是好坏，而是可以照着改的地方。
  ],
)

#show heading.where(level: 5): set heading(numbering: none, outlined: false)
#show heading.where(level: 5): set align(center)


雅思学术类大作文（Task 2）要求就一个给定话题写出至少 250 词的议论文。它给的时间是 40 分钟，分数权重是小作文的两倍——写作要想拿到目标分，大作文才是主战场。与小作文"把图说清楚"不同，大作文考的是*提出立场并论证立场*的能力：题目只是一个引子，真正要考察的是你的议论文写作功底。

#tip[
  雅思大作文基本情况：

  / 字数与文体: 不少于 250 词，正式议论文体；建议写到 270–280 词，从容且不过分冗长。
  / 时间: 40 分钟，包含审题、规划、写作与检查。
  / 权重: 大作文占写作总分的 2/3，是小作文的两倍。
  / 评分: Task Response、Coherence & Cohesion、Lexical Resource、Grammar 四项各占 25%，独立打分后取平均。
  / 篇幅结构: 无硬性规定；典型为四段：引言 + 两个主体段 + 结论。
]

很多考生把功夫下错了地方：背了一堆"教育类"、"科技类"词汇，却没看清题目问的到底是"同意与否"还是"讨论双方"，结果整篇跑题；或者津津乐道于复杂句和高级词，写出来的文章却观点单薄、例子空泛。高分不是靠运气或天赋，而是*准确地给考官他需要的东西*。

大作文会综合多位考官的评分，且权重高于小作文。四项标准同等重要，但各自的侧重点不同（见@大作文四项评分标准）。四项中，考生最容易吃亏的是 Task Response——它是"方向分"：任务答错了、立场没表态、例子离题，后面三项写得再漂亮也救不回来。而决定你能不能从 6 分跨到 7 分、8 分的，往往是*观点有没有被展开*。@大作文四项标准的差距 概括了各分数段的典型差距（依据官方 band descriptors）：

#figure(
  table(
    columns: (2fr, 3fr, 3fr),
    table.header(
      align(center)[*评分标准*],
      align(center)[*考官看什么*],
      align(center)[*典型误区*],
    ),
    [*Task Response*\
    （任务响应）],
    [任务是否完整回应；立场是否清楚并贯穿全文；观点是否相关、有延伸、有例证。],
    [只答一半题目；立场含糊或前后矛盾；观点只有结论没有解释。],
    [*Coherence & Cohesion*\
    （连贯与衔接）],
    [信息是否按逻辑推进；每段是否只有一个中心；衔接手段是否准确、适度。],
    [一段塞进多个意思；连接词堆砌或机械重复；段落划分随意。],
    [*Lexical Resource*\
    （词汇资源）],
    [用词是否准确、贴题、有变化；能否用同义表达避免重复；拼写与构词是否过关。],
    [照抄题目词汇；为"高级"而生造长词；同一词反复出现。],
    [*Grammatical Range & Accuracy*\
    （语法多样性与准确性）],
    [简单句与复杂句是否搭配；结构是否服务于表达；错误是否影响理解。],
    [通篇简单句；一用复杂句就出错；错误多到妨碍阅读。],
  ),
  caption: [大作文四项评分标准],
  placement: none,
)<大作文四项评分标准>

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
        table.header(
      align(center)[*标准*],
      align(center)[*5 分典型表现*],
      align(center)[*6–7 分典型表现*],
      align(center)[*8 分及以上*],
    ),
    [*TR*],
    [题目只答了一部分；有立场但发展不清；观点有限、常夹杂无关细节。],
    [主要部分都答到；6 分观点展开不足或例子不切题，7 分有展开但可能过于笼统、焦点不集中。],
    [任务充分回应；立场清晰且完全展开；观点相关、延伸充分，例证具体。],
    [*CC*],
    [有组织但缺整体推进；衔接词少用、滥用或用错；段落常缺失或无效。],
    [6 分衔接机械、段落逻辑不总清楚；7 分推进清楚，衔接灵活但偶有过度或不足。],
    [行文毫不费力；衔接几乎不引人注意；段落安排娴熟。],
    [*LR*],
    [词汇量有限，重复题目原词；构词与拼写错误明显。],
    [6 分词够用但不够精准；7 分能用不太常见的词与搭配，偶有不妥。],
    [词汇灵活精准，能传达细微意义；拼写与用词错误极少。],
    [*GRA*],
    [结构简单重复；复杂句一用就错；错误频繁，影响理解。],
    [6 分简单句与复杂句混用，但复杂句错误仍多；7 分结构多样，不少句子完全无误。],
    [结构多样、使用灵活准确；大多数句子完全无误，错误不影响交流。],
  ),
  caption: [从 5 分到 8 分：四项标准的差距],
//  placement: none,
)<大作文四项标准的差距>

#warning[
  高分*不是*靠堆砌长难词和复杂句。用词不准确、不自然，反而扣分；宁愿用你百分之百有把握的结构，也不要写半通不通的"高级句"。把熟悉的东西写准确，比把不熟悉的东西写华丽更安全。
]

== 题型与话题

一道大作文题目由两部分组成：*话题*（题目陈述的内容）和*任务词*（题目最后的指令）。话题千变万化，任务词却只有有限的几种；决定文章怎么写的，是后者。这一节先看任务词怎么决定文章形状，再看话题怎么归类。

=== 五大题型：任务词决定结构

大作文常见的五大题型，与本书范文集合的分类一致。@大作文五种题型速查表 给出每类题目的识别标志和主体段安排，作为动笔前的速查表：

#figure(
  table(
    columns: (auto, 2fr, 1fr, 1fr),
    table.header(
      align(center)[*题型*],
      align(center)[*典型任务词*],
      align(center)[*必须完成的事*],
      align(center)[*主体段安排*],
    ),
    [观点类],
    [
      - Do you agree or disagree?
      - To what extent do you agree or disagree?],
    [明确表态（同意或不同意），并用理由贯穿全文。],
    [两段各一个支持立场的理由。],
    [讨论类],
    [Discuss both views and give your own opinion.],
    [讨论双方观点，且给出自己的立场，三件事缺一不可。],
    [一段讲一方，段内表明你为何认同或反对。],
    [利弊类],
    [
      - What are the advantages and disadvantages? 
      - Do the advantages outweigh the disadvantages?],
    [分析利弊；若问 outweigh，必须明确判断利大还是弊大。],
    [一段写利、一段写弊；有权衡要求时结论表态。],
    [解决方案类],
    [
      - What are the causes/problems? 
      - What solutions/measures can you suggest?],
    [分析原因（或问题表现）并提出对应方案；注意区分 causes 与 problems。],
    [一段讲原因／问题，一段讲方案，方案要对应原因。],
    [双问题类],
    [两个独立问句，如一问原因、一问评价。],
    [两个问题分别直接回答，不能只答其一。],
    [一段回答第一个问题，一段回答第二个。],
  ),
  caption: [五种题型速查表],
)<大作文五种题型速查表>

几点补充说明：

- *观点类* 的主战场是理由的质量。两个理由要有层次（如"对个人"与"对社会"），不要两段换个说法讲同一件事。

- *讨论类* 最容易漏掉自己的立场。即便你真心觉得双方都有道理，也必须选一边明确表态——含糊会直接压低 Task Response。

- *利弊类* 看清有没有 "outweigh"。没问就不用权衡，问了就必须在结论中给出判断。注意 outweigh 比的是*分量*而不是*数量*：坐私人飞机的优点可以列很多，但"成本过高"这一条就足以压倒它们。另外，"讨论利弊"型不需要你表态，"利是否大于弊"型才要。

- *解决方案类* 最忌原因与方案脱节。写"原因是缺乏教育"就给"加强教育"的方案，一一对应才显出逻辑。

- *双问题类* 的两个问题地位平等，篇幅大致均衡；常见的失误是把第一问写成第二问的背景，结果只答了一问。

同一话题配不同的任务词，就是完全不同的作文。请看这三个题目，它们都在谈"电脑用于教育"：

/ 利弊题: Computers are being used more and more in education. Discuss the advantages and disadvantages. → 写利弊，两段分别讲好处与坏处。

/ 讨论题: Some people say this is a positive trend, while others argue it leads to negative consequences. Discuss both sides and give your own opinion. → 写讨论，双方都要讲到，而且必须表态。

/ 问题解决题: Students are becoming more and more reliant on computers. What problems does this cause, and what solutions can you suggest? → 写问题与方案，两段一段讲问题、一段讲对策。

话题几乎一样，任务词不同，立场句、主体段、结论全都不一样。*审题第一步永远是划出任务词*，而不是急着想话题词汇。

=== 六种话题

话题看着无穷无尽，但本书范文集合归下来只有六类：环境、科技、社会生活、城市化与全球化、教育、媒体（@大作文六种话题）。每种话题下面都能出五种题型中的任何一种，所以话题决定你调动哪批词汇和例子，题型才决定文章怎么搭。

#figure(
  table(
    columns: (auto, 1.5fr, 1fr),
    table.header(
      align(center)[*话题*],
      align(center)[*本书题目涉及*],
      align(center)[*论证常见的落点*],
    ),
    awesome[环境],
    [免费供水、糖类与健康、物种灭绝、经济与环保、减少乘机出行、污染治理、垃圾分类。],
    [政府监管与公共资源分配对照个人选择与长期代价。],
    awesome[科技],
    [纸质读物、科学改善生活、动物实验、无人驾驶、线上会议、青少年压力、儿童与手机。],
    [技术带来的便利对照伦理、就业与身心代价。],
    awesome[社会生活],
    [工时、储蓄、失业救济、替代疗法、老龄化、风险态度、寿命延长、青少年犯罪、自雇、买房租房。],
    [个人选择的自由对照公共成本与社会稳定。],
    awesome[城市化与全球化],
    [私校免税、人才跨国就业、全球化、货品国际化、城市化、骑车出行、城市运动不足、人口过剩。],
    [发展与流动带来的收益对照地方认同与城市承载力。],
    awesome[教育],
    [驾照进课堂、在校年龄、专业与拓展课、竞争与合作、努力与成功、电脑辅助学习、理财教育、暑假长短、出国度假。],
    [教育内容与方式的取舍对照个人成长与社会公平。],
    awesome[媒体],
    [艺术投资、广告影响力、小学生学农、工作与生活平衡、产品宣传与创新、外国电影。],
    [传播与消费环境对照文化价值与个体福祉。],
  ),
  caption: [大作文的六种话题],
)<大作文六种话题>

把这两件事分开考虑，看到陌生题目时就不会一下子慌。

=== 审题：按三步漏斗锁定那一问

审题可以按三步漏斗来做（@审题三步漏斗），从大到小锁定题目真正问的东西：

#figure(
  grid(
    columns: 5,
    column-gutter: 1em,
    align: center + horizon,
    rect(fill: blue.lighten(90%), stroke: 0.6pt + blue, radius: 3pt, inset: 7pt)[
      *话题词* \
      大类话题
    ],
    [→],
    rect(fill: green.lighten(90%), stroke: 0.6pt + green, radius: 3pt, inset: 7pt)[
      *微观话题词* \
      题目锁定的部分
    ],
    [→],
    rect(fill: orange.lighten(88%), stroke: 0.6pt + orange, radius: 3pt, inset: 7pt)[
      *指令词* \
      要你做什么
    ],
  ),
  caption: [审题三步漏斗],
  placement: none,
)<审题三步漏斗>

以"医疗进步让人们活得更久"那类题目为例：话题词是 medical care，微观话题词是 living longer / life expectancy rising，指令词是 Do the advantages outweigh the disadvantages?。许多考生只看到第一个词就动笔，结果写成泛泛的"医疗进步好不好"，而没有回答题目真正锁定的那一问——这就是"写话题而不是写题目"，也是最隐蔽的跑题。精准审题好比*用狙击枪而不是霰弹枪答题*：写作不是知识测试，考官不关心你知道多少，只看你能否准确命中题目那一问。

更关键的是：题目要求你回答几件事，就必须回答几件事。官方评分标准中，6 分及以上要求"main parts of the prompt are appropriately addressed"；漏答一部分，Task Response 一项最高只能到 5 分。例如题目问"what problems"和"what solutions"，你却写成"causes and solutions"，就已经跑题；题目要"discuss both views and give your own opinion"，你必须完成"讨论第一种观点、讨论第二种观点、表态"三件事，缺一不可。

#tip[
  审题时先做两件事：*划出任务词*，*数清题目要求回答几个问题*。宁可花两分钟把任务拆成清单，也不要写完才发现漏答了一半。另外，两部分任务要*篇幅均等*—— discuss both views 写成八句对两句，和漏答一样失分。
]


== 时间分配与文章结构

=== 合理分配时间

大作文建议用时40分钟。它的节奏与小作文不同——小作文靠读图，大作文靠想观点，所以*规划时间花得值*：考场上临时想论点最耗时，也最容易想出离题的观点。推荐节奏如@大作文40分钟写作节奏：

#figure(
  table(
    columns: 3,
    table.header(
      align(center)[*阶段*],
      align(center)[*用时*],
      align(center)[*要完成的事*],
    ),
    [审题与列提纲], [4 分钟], [划任务词、数清要回答几件事、定立场；为两段各想一个论点和一个例子。],
    [写引言], [4 分钟], [改写题目；写出立场句和提纲句。],
    [两个主体段], [24 分钟], [每段按"主题句—解释—例证—回扣"写 5–6 句，段间有衔接。],
    [写结论], [3 分钟], [总结两个分论点，重申立场；不引入新信息。],
    [检查], [5 分钟], [查任务是否漏答、词数、时态与冠词、单复数、拼写，以及开头是否照抄题目。],
  ),
  caption: [大作文 40 分钟写作节奏],
)<大作文40分钟写作节奏>

最容易被挤掉的是"检查"。留足五分钟，能挽回大量本可避免的失分。宁可主体段少写一个次要例子，也不要把检查时间省掉——尤其要回头核对：题目里有几个问号，你答了几个。

#tip[
  规划别省。高分考生往往会花上十分钟规划；规划好的写作是"想清楚再写"，没规划则是"写—想—删—写"的反复。
]

审题和列提纲这几分钟里，最耗时的是想观点。想观点不必天马行空地头脑风暴——考场上只有两三分钟，最有效的是"咖啡馆聊天法"：想象朋友问你这个问题，你会怎么随口回答，把那些自然的想法记下来。也可以用 who / what / why / how 几个问题快速自查。挑*最熟悉、最能解释、最能举例*的两个观点就够了。考官不要求观点新颖有趣，只要求它相关、可展开、有支撑——最朴素但贴题的观点一样能拿高分。

=== 四段式骨架

大作文的通用结构是四段：引言、两个主体段、结论。它像一条流水线：引言立靶，两段各射一箭，结论收网（@大作文四段结构流程）。这是默认写法，适合大多数题目；三段、五段以及问题—方案逐对展开的排布见本节后半。

#figure(
  grid(
    columns: (1fr, auto, 1fr, auto, 1fr, auto, 1fr),
    column-gutter: 3pt,
    align: center + horizon,
    rect(fill: blue.lighten(90%), stroke: 0.6pt + blue, radius: 3pt, inset: 7pt)[
      *引言* \
      改写·立场·提纲
    ],
    [→],
    rect(fill: green.lighten(90%), stroke: 0.6pt + green, radius: 3pt, inset: 7pt)[
      *主体一* \
      主题句·解释·例证
    ],
    [→],
    rect(fill: green.lighten(90%), stroke: 0.6pt + green, radius: 3pt, inset: 7pt)[
      *主体二* \
      主题句·解释·例证
    ],
    [→],
    rect(fill: yellow.lighten(88%), stroke: 0.6pt + yellow, radius: 3pt, inset: 7pt)[
      *结论* \
      总结·重申立场
    ],
  ),
  caption: [大作文四段结构流程],
  placement: none,
)<大作文四段结构流程>


引言只有 2–3 句，但要完成三件事：

+ *改写题目*（paraphrase）。把题目核心词换成同义表达，证明你看懂了题。照抄题目不算字数，也不会加分。

+ *立场句*（thesis statement）。用一句话说明你对整个问题的态度。观点类通常统一用 "This essay agrees/disagrees that..." 开头，避免用 "I think"，因为文章本身是正式的议论文。

+ *提纲句*（outline）。一句话预告两段要讲什么，让考官对接下来的论证有预期。

立场句该怎么写？取决于任务词。@五种题型的立场句 是五种题型的常见写法。

#figure(
  table(
    columns: (auto, 1fr),
    table.header(
      align(center)[*题型*],
      align(center)[*立场句示例*],
    ),
    [观点类],
    [This essay agrees that some famous people's lifestyles have a detrimental effect on today's youth.],
    [讨论类],
    [Some argue that schools increasing the use of computers is beneficial, while others oppose this view. This essay agrees that it is a positive development.],
    [利弊类],
    [The principal advantage is early language exposure leading to higher proficiency, which outweighs the disadvantage of young children being overwhelmed.],
    [问题解决类],
    [The principal problem is students letting machines do the work for them, and a possible solution is stricter supervision from teachers and parents.],
    [双问题类],
    [This essay will first suggest fair pay as a key factor in job satisfaction, and will then argue that satisfaction for all workers is unrealistic.],
  ),
  caption: [五种题型的立场句],
)<五种题型的立场句>

主体段是全文的心脏。评分标准里，5 分作文的典型症状是"一段塞进好几个想法"，而 7、8 分作文每段只有一个中心句，其余句子都用来解释和支持它。

本书推荐用 *PEEL* 四步写一个主体段：

- *P*\oint：段首句亮出本段核心论点，让考官一眼看出这段讲什么。
- *E*\xplanation：解释这个论点为什么成立，回答"为什么会这样"。
- *E*\xample：举例佐证——可以是具体案例、数据，也可以是常见的社会现象。
- *L*\ink：回扣题目或本段论点，形成闭环。

PEEL 管的是段内。段与段之间怎么接、首句要不要承担"信号"功能、以及四段之外还有哪些排布，见「主体段怎么排」与「写作技巧」两节。

这套结构能同时服务于 Task Response 和 Coherence & Cohesion 两项评分。关键在于*解释要到位、例子要具体*。解释时不妨假设考官对这个话题一无所知，用 This is because / The reason is / As a result 把因果说透；但套语用一个就够，不必堆砌。句式上，*主题句用简单句把观点说清楚，展开和举例处再用复合句*——complex sentence 不是越长越高级，只是把几个意思连起来；只用你百分之百有把握的结构。

同一个论点可以写出三档差别：

/ Band 6: The main problem causing traffic jams is too many cars. There are lots more cars these days. —— 观点相关，但没解释、没例子。

/ Band 7: The main problem is too many cars. In many cities there are lots of cars, and this causes traffic jams. For example, car purchases in developing countries are increasing yearly. —— 有解释，但过于笼统，例子与论点联系不紧。

/ Band 8: The main problem is too many cars. When there are more vehicles than a city's infrastructure was designed for, it leads to congestion. For example, Ho Chi Minh City was designed for around 500,000 cars but now has over 2 million, resulting in chronic traffic problems. —— 解释了*为什么*车多会堵，例子具体且与论点紧密扣合。

三档的差别不在词汇多高级，而在*有没有把观点往深处推一步*。"好例子"可以分成三级：笼统的"很多女性当不上 CEO" → 稍好的"亚洲女商人升 CEO 很难" → 具体有力的"2014 年新加坡百家大企业中仅 9 家由女性担任 CEO，尽管女性占劳动力的一半"。*时间、地点、具体事实*齐全，例子才真正支撑论点。想不出真实案例时，编一个符合逻辑的具体例子也可以——考官关心的是你举例的能力，而不是例子的真伪。

结论 1–2 句即可：总结两个分论点，再重申一次立场。它是最不该失分的一段，却常有人在这里画蛇添足——突然抛出一个正文没论证过的新观点，或者套用背来的模板套话。记住五条：*不引入新观点、必须回答题目或表态、用改写而不是照抄、只总结要点不求面面俱到、一定要写*。开头用 In conclusion 或 To conclude 就够了——Finally 意味着还有新观点（属于主体段），In a nutshell 太口语，都不合适。

改写措辞时不必每个词都换：想不出替换就准确重复，好过改错。例如引言说 "students should be taught real-life skills"，结论可以写成 "teenagers ought to learn functional subjects like financial planning"——supports 换 agrees、students 换 teenagers、real-life skills 换 functional subjects，既呼应又不重复。

=== 主体段落展开

四段式（引言＋两主体＋结论）是默认，但不是唯一。选哪种排布，取决于*题目问了几件事*和*你的论点是不是同质的*（@主体段的四种排布）。下面结合解决方案和利弊类问题具体谈谈。

#figure(
  table(
    columns: (1fr, 1.5fr, 2fr, 1.5fr),
    table.header(
      align(center)[*排布*],
      align(center)[*结构*],
      align(center)[*什么时候用*],
      align(center)[*风险*],
    ),
    [两段并列],
    [引言 + 论点一 + 论点二 + 结论],
    [两个独立论点；观点类、讨论类、双问题类的默认写法。],
    [两个论点同质时，两段会互相重复。],
    [三段：\
    两正一反],
    [引言 + 支持一 + 支持二 + 让步/反面 + 结论],
    [立场强硬、需要先承认对方再压过去；或"利大于弊"型写成两利一弊。],
    [每段只剩四五句，展开容易不足。],
    [三段：\
    逐对展开],
    [引言 + 问题一/方案一 + 问题二/方案二 + 问题三/方案三 + 结论],
    [解决方案类；问题与方案严格一一对应时，逻辑最紧。],
    [问题超过三个就退化成清单，每个都写不透。],
    [两段：\
    问题集中、方案集中],
    [引言 + 问题（两三个）+ 对应方案 + 结论],
    [方案少而集中，或题目只问"如何解决"。],
    [对应关系容易松，需要在方案句里显式回指问题。],
  ),
  caption: [主体段的四种排布],
)<主体段的四种排布>

解决方案类最稳的写法是*问题与方案在同一段里成对出现*，而不是"一段讲完所有问题、一段讲完所有方案"。后者的毛病是：写完问题已经过了两段，读者要自己回忆第一个问题对应哪个方案。逐对展开的段内节奏是四步：*问题是什么 → 它具体表现成什么样 → 对应的措施 → 这个措施为什么有效*。例如：

- 第一段: 城市人口密集导致可负担住房短缺 → 在几个大城市，空间不足使市中心租金过高，大量人口被迫住到郊区 → 政府应在市中心提供更多保障性住房 → 曼彻斯特、伦敦的政府住房就在承担这个功能。

- 第二段: 住得远迫使人们每天通勤，造成拥堵 → 上海从东到西可能要开七个小时 → 政府必须改善交通基础设施以管理流量 → 大量人口每天通勤，高效的公共交通直接决定生活质量。

每一段的方案都咬住本段的问题，读者不需要回头。这是"问题—方案"型作文在 Coherence 上最容易得分的地方。

再比如，当题目问 Do the advantages outweigh the disadvantages?，而你的判断是利大，可以写成*两个优点段 + 一个缺点段*。关键在第三段的处理：*承认但浅写*。

如果某条弊端本身很复杂（比如多元文化社会若管理不当会引发冲突），用一整段去讲清它反而会削弱你的立场，也吃掉篇幅。正确做法是把它压成三四句：承认存在、说明它是有条件的（"若整合不当"）、立刻指出这个条件可以被政策解决。承认得越干脆，后面的"利大于弊"越可信；纠缠得越久，读者越会觉得你在替反方写作文。

最后，不要平均分段。一个可行方案是：引言约50词，主体段合计170词以上，结论30–40词。全文落在270–290词之间最从容——既明显超过 250 的下限，又不至于因为太长而多犯错、挤掉检查时间。四段时每段主体约70–90词，三段时每段约 55–70 词，宁可少一个例子，也不要让某一段只剩两句。

写得熟练了以后，大作文写到320词以上一般来说是会有利于把观点讲的更清楚、例子更加丰富的，因此分数也会高一些。但需要计划好时间。多写不等于废话连篇，每一句都应该有它的意义和价值。


== 写作技巧

上面两节解决"考什么、怎么搭"。这一节往下钻一层，处理真正把6分和8分拉开的东西：引言怎么改写，段落之间怎么缝合，立场怎么摆得既明确又留有余地，语言怎么在保证准确的前提下变得高效，以及一套可以直接抄用的功能句型与红线清单。顺序也大致按一篇文章从头写到底的过程来排。

=== 引言与段落衔接

一篇文章最先被读到的是引言，上一节已经讲过它要做的三件事。这里专说其中的改写题目：常用四种方法，写作时词汇和语法变化并用，且只用百分之百有把握的。

/ 同义词替换: car → vehicle / motor vehicle。注意"100% 规则"——没把握是同义词就不要换（teenagers 不等于 young people，后者范围过大，用 adolescents 才精确）。 loose synonym（松散同义）会让整篇偏题：young children → young people 年龄范围变了，travelling → commuting 从"旅行"变成"通勤"。核心词不确定就照抄原词——照抄单词可以，照抄整句不行。

/ 改变语序: 把从句前后调换，或把形容词改成定语从句。

/ 改变词性: life spans → live，名词与动词互相转换。

/ 主动变被动: People say global warming is caused by cars. → Global warming is said to be caused by cars.

PEEL管的是*段内*怎么长，接下来是*段与段*怎么接。考官读一篇作文，往往先扫每段的第一句：把这些首句单独连起来读，如果能读成一条完整的思路，这篇的连贯分（CC）就有了；反之如果读不通，文章在他眼里就是散的。所以一个合格的段首句要同时做三件事：

+ *接上文*：告诉读者上一段已经收束，这一段是新的一层。However, / Another argument in favour of... / Building on this, 都在做这件事。
+ *亮本段*：一句话说清这段要论证的判断，而不是做背景介绍。
+ *预告走向*：让读者对接下来三四句有预期，读起来不费劲。

失败的首句几乎都是同一个毛病——写成了事实陈述，观点要读到段中才浮出来。试比较：

/ 差: Computers are now used in many schools. —— 这是事实，不是论点。
/ 好: The most immediate benefit of classroom technology is that it frees teachers from routine tasks. —— 一句话亮出本段要论证的判断。

要做到这三件事，英文段落靠少量固定的信号词（@段首信号词），告诉读者这一段在做什么。把这几个信号用准，段首句就不再是随机发挥：

#figure(
  table(
    columns: (2fr, 1.5fr, 2fr),
    table.header(
      align(center)[*段首信号*],
      align(center)[*交代了什么*],
      align(center)[*使用要点*],
    ),
    [Firstly, one argument in favour of ... is that ...],
    [这是第一条支持理由。],
    [把理由和立场同时锁死，比单写 Firstly 信息量大得多。],
    [Another argument in favour of X is that ...],
    [换一条同类理由，仍支持同一立场。],
    [Another 前面必须真有一条同类理由，否则信号与内容错位。],
    [However, there are those who argue that ...],
    [接下来是*别人*的观点，而且与你相反。],
    [七个词同时交代了转折、归属和立场，是最高效的段首。],
    [On the one hand ... / On the other hand ...],
    [两个对立面，前后成对出现。],
    [成对使用；只写一半会让读者等下文。],
    [One potential stumbling block is ...],
    [主动承认一个反面可能。],
    [利大于弊型最适用；承认之后要立刻收住，不能展开成第二篇作文。],
    [Furthermore, ...],
    [同一方向的追加，不引入转折。],
    [与 However 严格分工：一个递进，一个转折，别混。],
  ),
  caption: [段首信号词举例],
)<段首信号词>

判断用得对不对，只需回读一句：*写了 However 后面是不是真转折？写了 Another 前面是不是真有一条同类理由？* 信号词与内容错位，比完全不用信号词更伤分。

信号词之外，段与段之间、句与句之间最容易上手的承接法是 This + 概括名词：用一句话把上文打包，再从包里抽出新的一层。

/ 例: 上文论证"腐败源自权力位置"，下文接 These factors explain why ... 或 This negative environment ...，一句话就把上一段收进来，同时开启新方向。

可用的概括名词是一张开放清单：argument、approach、concept、context、data、evidence、factor、issue、problem、measure、method、period、policy、principle、process、theory、response、sector、structure、interpretation。用 this / these 加其中一个，比 this thing 或把上句重复一遍都利落。这个结构有一个前提：this 指代的必须是*刚刚出现的那个名词短语*。中间隔了两三句再 this，读者会找不到它指什么——这是中国考生最常犯的指代断裂。

段首负责接上文，段末则可以负责递下文。PEEL 的 L 回扣的是*题目*；这里再补一层——段末还可以回扣*下一段*。做法是把本段的结论边界说清，同时留一个缺口，让下一段自然接上：

/ 例: 第一段论证"免费高等教育对个人有利"，段末写 Yet individual benefit does not by itself justify public spending. —— 缺口一开，第二段从社会整体收益论证，就有了台阶。

段落因此不再是并列的三块，而是彼此咬着往前走。这是 7 分与 8 分在连贯性上最容易被看出来的差距。

最后是词层面的衔接。词汇分要求"变化"，但*核心概念的有意复现*并不扣分，两者的分工要分清：*同义替换*用于反复提到同一个东西时避免机械重复（university education → tertiary education → higher education）；*有意复现*用于需要读者记住的概念，本段关键词（如 financial barriers）在段首、段中、段末各出现一次，读者就不会跟丢。真正扣分的是*无意义的重复*：连续三句都以 students 开头，或每句都用 important。判断标准只有一条——这次重复是在帮读者定位，还是只是词穷？

=== 立场与语气

"立场清晰"不等于"立场极端"。这里处理的是分寸：立场可以有几种、每种怎么写、以及为什么绝对化的措辞会反过来扣分。先把四种立场摆开：

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    table.header(
      align(center)[*立场*],
      align(center)[*适用题目*],
      align(center)[*引言怎么写*],
      align(center)[*主体段怎么配*],
    ),
    [完全同意],
    [单向观点类（题目只给一方，问 Do you agree?）。],
    [This essay agrees that ... 后接一句理由概括。],
    [两个支持理由，不需要让步段。],
    [完全不同意],
    [同上。],
    [This essay disagrees that ...，理由要正面立起替代判断。],
    [两个反对理由，逐条打掉题目的前提。],
    [部分同意\
    （有条件的同意）],
    [To what extent 型，题目明显过强。],
    [This essay agrees in principle, but argues that ... 把条件说死。],
    [一段讲同意的部分，一段讲条件的边界。],
    [平衡式\
    （各取一部分）],
    [题目给双方观点、问 What is your opinion。],
    [先承认双方各有一半道理，再给出可判定的结论。],
    [一段讲A合理在哪，一段讲 B 合理在哪，结论必须落到一边。],
  ),
  caption: [四种立场与它们的写法],
)

四种都合法，但有一条底线：*结论必须是可判定的*。考官读完要能一句话复述你的主张。四种立场里最危险的是"平衡式"，因为它离骑墙只有一步之遥。平衡式的正确形状是"*总体倒向一边，但给出条件*"，而不是"两边都有道理，所以我不选"。

/ 骑墙: Both views have merits, and it is hard to say which is better. —— 没有主张，Task Response 直接受损。

/ 平衡: While single-sex schooling may lift exam results in the short term, mixed schools build the social competence that matters more in adult life. —— 承认对方的最好理由，然后明确落到一边。

注意后半句的写法：先让步（While ...），再给判断（... matters more）。这个"让步 + 判断"的双句结构，是平衡式立场最省力的模板，也是讨论类结尾的标准动作。

立场摆好之后，还要注意说话的人是谁。I think / I believe 并非禁用，但*位置*有讲究：*引言与结论*可以用第一人称表态（I would argue that ... / I firmly believe that ... / In my view ...，一句话就够）；*主体段*则改用无人称表达，把主张挂在"人们""证据""事实"上，显得客观（Some people believe that ... / Others argue that ... / It is probably true to say that ... / There is evidence that suggests ... / It is often claimed that ...）。主体段里通篇 I think 的文章，读起来像日记；而全篇一次表态都没有的文章，又会被判"立场不明"。正确的比例是：首尾各一次明确表态，主体段零次。

人称之外，分寸感体现在措辞的强弱上。雅思作文里，除了"水在 100°C 沸腾"这类事实，几乎所有判断都只在一定条件下成立，所以要用*谨慎语*（hedging）给判断留余地，如（@谨慎语的改写示例）所示。

#figure(
  table(
    columns: (2fr, 3fr),
    table.header(
      align(center)[*说满了*],
      align(center)[*留有余地*],
    ),
    [Over-dependence on calculators gives students very low basic maths skills.],
    [Over-dependence on calculators may have a negative effect on the basic mathematical knowledge of some students.],
    [These people are completely wrong.],
    [Recent research suggests that this may not be the case.],
    [X causes Y.],
    [X is likely to contribute to Y.],
    [All parents want their children to succeed.],
    [Most parents want their children to succeed.],
  ),
  caption: [谨慎语的改写示例],
)<谨慎语的改写示例>

常用手段：may / might / could、is likely to、tends to、arguably、it seems that、there is evidence to suggest that、in most cases、to a large extent。

但谨慎语也会用错地方。如果陈述的是客观功能或确定事实，就不该加 might：Annual financial reports might include information from financial statements. 是错的——财务报告的功能就是提供这些信息，加 might 反而暴露不确定。判断标准：*这件事有没有例外？* 有例外就用谨慎语，没有就不用。

同样出于这个道理，底线是不用绝对词。all / every / none / only / always / never / totally / completely 这八个词，是考官最容易抓住的把柄。一句 All students need help with accommodation. 只要有一个反例，整句就站不住。改成 A large number of students need help with accommodation. 意思没弱多少，可信度却高得多。替换思路很简单：把"全部"换成"多数"，把"永远"换成"通常"，把"完全"换成"在很大程度上"。

=== 写得紧凑

四项评分标准里没有"字数"这一栏，但字数和分数关系密切——不是越多越好，而是*每个词都要有活干*。效率的定义是"最少的浪费"，在作文里它意味着：*不重复、不铺陈、不为凑字数拉长句子*。三条可操作的原则：

- *一句一义*：一句话只推进一个意思。三个 and 连成一串的句子，拆成两句，节奏立刻利落。

- *删掉不改变意思的成分*：It is very extremely important → It is essential；In my opinion, I think → I believe；The reason is because → The reason is that。

- *词数是下限，不是上限*：题目写 at least 250，目标应是 270–290。写不到 250 会扣分；写到 350 以上，多出来的部分几乎全是语法和词汇错误的来源，还挤掉了检查时间。

一个自查动作：写完每段，问自己*这句话删掉，本段论证还成立吗？* 如果成立，就删。删不下去的地方，才是真正的内容。

句子删干净之后，还可以让剩下的内容更密。学术写作大量使用名词短语，因为名词短语能在同样的篇幅里塞进更多信息。对比一下：

#grid(
  columns: 1,
  row-gutter: 1.2em,
  [
    / 动词句: They have increased the temperature.
    / 名词化: the increase in temperature],
  [
    / 动词句: If governments implement this strategy, pollution may fall.
    / 名词化: The implementation of this strategy by governments may lead to reductions in pollution.
  ],
  [
    / 动词句: The area would benefit if businesses increased the amount they produced.
    / 名词化: The area would benefit from an increase in business productivity.
  ]
)

改写的操作步骤只有一步：*先找出句中的动词，再把其中一两个变成名词短语*。常见的转换是 increase → an increase in、reduce → a reduction in、implement → the implementation of、fail → failure to、grow → growth in。名词化的好处是紧凑、正式、便于概括趋势与因果；坏处是堆多了会让句子失去动作感、读起来发闷。正确用法是*与动词句交替*：一段里用一两处名词化收束观点，其余仍用动词句推进。全段名词化的文章，考官读两句就要停下来喘气。

紧凑还有一层是词的正式度：把口语词换成书面词（@口语表达与书面替换）。

#figure(
  table(
    columns: 2,
    table.header(
      align(center)[*口语/随意*],
      align(center)[*书面/正式*],
    ),
    [more businesses],
    [
      - an increasing number of businesses（可数）
      - a growing amount of waste（不可数）],
    [quite a lot more],
    [significantly more],
    [a lot of businesses],
    [
      - a significant number of
      - a sizeable number of],
    [can't pay],
    [be unable to pay],
    [get / receive],
    [obtain / acquire],
    [help],
    [assist / support],
    [to do X],
    [in order to do X / so as to do X],
    [like A, B],
    [such as A and B / for instance],
  ),
  caption: [口语表达与书面替换举例],
  placement: none,
)<口语表达与书面替换>

=== 论证功能句型

@论证句型模板 是按*论证功能*分类的句型模板。你缺的往往不是更难的句子，而是"这一步该怎么说"的现成句型。每类记两三个，够用一整场考试。

#figure(
  table(
    columns: (auto, 2fr, 1fr),
    table.header(
      align(center)[*功能*],
      align(center)[*句型*],
      align(center)[*用在哪*],
    ),
    [点出重要性],
    [
      - One of the most significant causes of X is ... 
      - X is one of the most important aspects of ...
      - X is becoming increasingly important because ...],
    [引言第一句，替代空泛的 With the development of society。],
    [表达立场],
    [
      - I would argue that ...
      - I firmly believe that ...
      - It seems to me that ... 
      - I tend to think that ...],
    [只用在引言与结论。],
    [引入对立观点],
    [
      - It could be argued that ...
      - Some people would argue that ...
      - It is often suggested that ...],
    [让步段开头，把对方观点挂在别人名下。],
    [部分承认],
    [
      - While I admit that ..., I would argue that ...
      - Admittedly, in some ways ...
      - To a certain extent, there is some truth in this ...],
    [承认之后必须紧跟转折。],
    [削弱对方],
    [
      - This is partly true, but ...
      - However, the implication that ... is an oversimplification.
      - There is little evidence to support the claim that ...
      - I am unconvinced that ...],
    [反驳段，注意语气要克制。],
    [提供支持],
    [
      - It can be generally observed that ...
      - Statistics demonstrate ... 
      - In my experience ... 
      - Indeed, ...],
    [举例前的一句铺垫，或例子后的定性。],
    [界定与解释],
    [
      - By this I mean ... 
      - In other words, ... 
      - To be more precise, ...
      - Here I am referring to ...],
    [概念模糊时自救，比重复原句有效。],
    [提出方案],
    [
      - One approach would be ...
      - A second possibility would be to ...
      - This could involve ... 
      - ... would be particularly beneficial.],
    [解决方案类，方案句比 The government should ... 更有层次。],
    [收束],
    [
      - In the final analysis, ... 
      - Ultimately, ...
      - To conclude / In summary, ...],
    [结论首句，比反复用 In conclusion 有变化。],
  ),
  caption: [论证句型模板],
  placement: none,
)<论证句型模板>

句型之外，落地到句子之间靠的是连接词。连接词不是越多越好，而是*用在该用的地方*，所以按频率分成两级，写作时按级取用：

- 克制使用：firstly / secondly / moreover / in addition / furthermore / nevertheless / on the one hand / on the other hand / besides / consequently / in contrast / in comparison

- 适度使用：while / although / despite the fact that / even though / as a result / however / since / similarly / thus / in turn

每段开头最多一个；同一段内不要再叠第二个同功能的词。比如Moreover 和 Furthermore 连用是纯浪费。*先想清楚两句之间是什么关系（递进、转折、因果、举例），再挑一个词*。如果反过来做——先挑词再硬塞内容——往往就会造成连接词堆砌。

=== 红线、失分与自查

前面几节讲的是"该怎么做"，这一节反过来讲"什么绝对不能做"，再给一套收尾时能用的核对办法。

先看红线。下面这些东西（@大作文的九条红线），出现在大作文里几乎一定是减分项。它们不属于"语言水平不够"，而属于"不知道这是考试"。

#figure(
  table(
    columns: (auto, 1.4fr, 2fr),
    table.header(
      align(center)[*不要出现*],
      align(center)[*为什么*],
      align(center)[*改成*],
    ),
    [问号（向读者提问）],
    [议论文不向读者提问，提问是把思考的活推给考官。],
    [直接陈述：把 What is the best way to reduce pollution? 改成 The most effective way to reduce pollution is ...。],
    [感叹号],
    [口语化、情绪化，与正式议论文体冲突。],
    [句号。强调靠位置和措辞，不靠标点。],
    [缩写 don't / can't / it's],
    [口语标志。],
    [do not / cannot / it is。],
    [以 But / And 开头],
    [口语连接方式。],
    [However, / Furthermore, / In addition,。],
    [etc. 与省略号],
    [显得没写完、偷懒。],
    [列全两三项：A, B, and C，三项以上可省但不加 etc.。],
    [thing / things],
    [模糊，且浪费了一个可以展示词汇的机会。],
    [换成具体名词：skills / factors / measures / outcomes。],
    [you / we / us / me],
    [把读者或自己卷进论证，破坏客观性。],
    [people / students / workers / society。],
    [括号补充说明],
    [正式文体少用，且常掩盖结构问题。],
    [改写进句子，或整句删掉。],
    [most 与 almost 混用],
    [most 是形容词（大多数），almost 是副词（几乎）。],
    [most students（大多数学生）/almost all students（几乎所有学生）。],
  ),
  caption: [大作文的九条红线],
  placement: none
)<大作文的九条红线>

还有一条不是语言问题、但同样致命：*别把题目写成"我国的情况"*。题目问的是普遍现象，通篇写"在我所在的城市""我们国家"，会把一篇议论文降格成个人经历陈述。要写就用全球视角：Many people ... / A large number of cities ... / Factories across the world ...。个人经验可以用，但要*概括成普遍现象*再用。

把上面各节反过来读，就是一张失分清单。以下九条是最高频的坑，按出现顺序排列：

+ *任务漏答*：题目问两件事只答一件，或把 causes 写成 problems。Task Response 直接封顶 5 分。

+ *立场摇摆*：观点类写"部分同意"却没说清同意到哪、反对哪，讨论类不表态，全文找不到明确主张。部分同意本身合法，问题出在边界含糊——见「立场与语气」一节。

+ *观点空转*：只有结论没有解释，或者有解释但停在"有很多人这样做"的层面，没有推进到"为什么"。

+ *例子空泛*：举例与论点联系松散，或通篇没有一个具体例子。

+ *一段多意*：一个主体段塞进两三个意思，考官需要回头才能跟上你的思路。

+ *连接词堆砌*：每句开头都用 Firstly / Moreover / Furthermore，或使用不当。用得准确、适度才加分，多写不得分——哪些词该克制、哪些可适度，见「论证功能句型库」一节。

+ *照抄题目*：开头原封不动抄写题干，既不算字数，又暴露词汇贫乏。

+ *生造高级词*：为追求"学术感"使用不准确的长词和搭配，反而扣 Lexical Resource。

+ *复杂句失控*：滥用从句和长句，语法错误密集到影响理解；不如用你有把握的句式写准确。

#tip[
  这些坑里，只有最后两条属于"语言问题"，其余七条都是*任务与结构问题*。也就是说，把一个 5 分作文提到 6–7 分，最先要改的不是背更多单词，而是审题、立场和段落展开。
]

考场上没法回头重读上面这些，所以收尾时另有两条快筛。最后五分钟，按下面几项快速扫一遍，能挽回不少本可避免的失分：

- *任务*：题目里的每个问题都答到了吗？有没有把 causes 写成 problems、把"讨论双方"写成只讲一方？
- *立场*：引言里表态了吗？全文有没有前后矛盾？
- *结构*：四段齐全吗？每段是不是只有一个中心？
- *展开*：每个分论点后面有解释和例子吗？例子扣题吗？
- *字数*：达到 250 词了吗（一般写到 270–290 词比较从容）？
- *开头*：是改写而不是照抄吗？
- *衔接*：连接词有没有用错、用滥？指代清楚吗？
- *语言*：时态、冠词、单复数、拼写有没有明显错误？有没有重复堆砌同一个词？
- *结论*：有没有冒出正文没论证过的新观点？

把这张清单变成习惯，考场上就不用临场回忆规则——它已经变成动作了。

如果想更快定位问题，可以换成考官的眼睛：写完不要只查拼写，按四项标准各问自己一个问题，比逐字校对更能找到失分点。

#figure(
  table(
    columns: (auto, auto, 1fr),
        table.header(
      align(center)[*标准*],
      align(center)[*一句话自问*],
      align(center)[*具体查什么*],
    ),
    [*TR*],
    [题目每个问句都答到了吗？],
    [立场能否用一句话复述；每个主体段首句是不是判断而不是事实；两个问题是否篇幅相当。],
    [*CC*],
    [把各段首句连起来读，通不通？],
    [每段只有一个中心；段末有没有给下一段留台阶；连接词有没有同功能连用。],
    [*LR*],
    [有没有为了"高级"用错词？],
    [开头是否照抄题目；同一概念有没有两三种表达；搭配是否自然；拼写是否过关。],
    [*GRA*],
    [有没有哪句自己读两遍才懂？],
    [简单句与复合句是否交替；冠词、单复数、时态是否集中出错；标点是否规范。],
  ),
  caption: [四项标准的自评问题],
)<四项标准的自评问题>

最后三问，专治"看起来写完了"：

+ *只读每段第一句和最后一句，能读懂全部论证吗？* 不能，说明段落内部的推进没做够。
+ *有没有哪句话删掉后文章毫无变化？* 有，就删——那是凑字数的句子。
+ *结论里有没有出现正文没论证过的东西？* 有，删掉或补论证。

#tip[
  这一部分的技巧有一个共同点：它们都不要求你背更多单词，只要求你在*已有的词汇量*上改变组织方式。段落缝合、立场分寸、名词化、功能句型——每一样都能在下一次练习里单独练，练熟一样再上一样。
]

下面进入范文集合。每篇范文后的点评会反复用到本章的几个概念——立场句、段首信号、逐对展开、名词化、功能句型——读的时候不妨对照着看：高分作文不是另一种写法，而是把这套打法用到了没有多余动作。

== 范文合集


=== 观点类

#include "task-2/观点类.typ"

=== 讨论类

#include "task-2/讨论类.typ"

=== 利弊类

#include "task-2/利弊类.typ"

=== 解决方案类

#include "task-2/解决方案类.typ"

=== 双问题类

#include "task-2/双问题类.typ"
