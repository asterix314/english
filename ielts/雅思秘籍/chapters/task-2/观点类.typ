#import "@preview/bookly:5.3.1": *
#import "../../utils.typ": *

观点类（Opinion Essay）是大作文中最常见的题型之一，要求考生针对一个给定观点表明同意或不同意的程度。写作的关键在于立场清晰、贯穿全文，用两到三个理由支撑判断，而不是罗列各方看法。

- *题目特征*：题目给出一个观点，问你在多大程度上同意/不同意（To what extent do you agree or disagree?）。有时问 "Do you agree or disagree?"

- *典型题目*：Some people believe that university education should be free for all students. To what extent do you agree or disagree?

- *推荐结构（4段）*
  + 引言：改写题目 + 明确亮出你的立场（同意/不同意/部分同意）
  + 主体段1：第一个支持你立场的理由 + 解释 + 例证
  + 主体段2：第二个理由（或让步段：承认对方合理之处，再反驳）
  + 结论：重申立场，总结主要论点

- *写作要点*
  - 立场必须贯穿全文，引言亮明、主体论证、结论重申，保持一致
  - 可以用"部分同意"（partially agree）的立场，但必须说清楚在什么条件下同意、什么条件下不同意，不能模棱两可
  - 每个主体段围绕一个核心论点展开，用"观点→解释→举例→回扣"（PEEL）的结构

- *常见陷阱*
  - 引言不亮立场，等到结论才说
  - 主体段写成“列举所有观点”而非“论证自己的立场”
  - 立场前后矛盾（引言说同意，结论说不同意）

下面按话题收录本类题型的真题与范文，便于集中对照同类题目的问法与论证思路。

==== #awesome[环境]

===== 免费供水之辩

#prompt(src: "剑20-1")[
  Access to clean water is a basic human right. Therefore every home should have a water supply that is provided free of charge.

  Do you agree or disagree?

  Give reasons for your answer and include any relevant examples from your own knowledge or experience.
]

#resp(src: "某考生")[
  #plan[
    + paraphrase; human right $≠$ free
    + cost perspective: payment expected
    + contradiction: free $->$ no profit $->$ no supply
    + subsidies $=$ consumer tax $=$ payment
    + conclusion: free water policy impractical
  ]
Just because access to clean water is a basic human right doesn't mean that every home's water supply should be provided free of charge.

  This is simply because clean water, like electricity, gas, central heating, and many other utilities, comes at a cost, regardless of it being a basic human right or not: water has to be collected, treated and processed to remove germs and toxic chemicals until it is clean and safe for everyday use, to which end large water treatment plants have to be built and run. Who should bear the cost? The consumers naturally. So it is only right that households pay a fee for their use of clean water, or gas or electricity etc. for that matter.

  Now consider the opposite: when clean water is forced to be free of charge -- by law for example -- then no water treatment plants can run at a profit, and that means nobody will go to the water treatment business, so no clean water will be provided, and everybody will lose. Paid water is better than no water.

  A case can be made of government subsidies. In consideration of the paramount importance of clean water, some governments may choose to heavily subsidize the water development and treatment sector, or even nationalize it. Even in this case, water is not free, for consumers still pay, though indirectly, through taxes. For poorer countries, this is not even an option.

  In conclusion, to argue for free clean water based on human rights is ignorant of economic realities and therefore doomed to fail. If such bad policies are carried out, they will certainly lead to disastrous outcomes.]

#appraise(ta:8, cc:8, lr:8, gra:7.5)[立场在开篇即已亮明——basic human right 不等于免费，这一区分贯穿全文至结论。反驳政府补贴一段尤其值得借鉴：先充分呈现对方的最佳理由，再指出补贴仍由纳税人承担，从而将论证收束。

  问题主要集中在语言层面：

  - "regardless of it being a basic human right or not" 不顺，regardless of 后接名词性成分，改成 regardless of whether it is a basic human right or not，或 regardless of its status as a basic human right。

  - "A case can be made of government subsidies" 搭配错了，为某事提出理由是 a case can be made for sth，of 要改成 for。

  - "no water treatment plants can run at a profit, and that means nobody will go to the water treatment business, so no clean water will be provided, and everybody will lose" 一长串 and 拖到底，连续使用 and 使句式冗长；拆成两句，或改成 which means / the result is，节奏会利落很多。

  可积累以下表达：

  - basic human right → a fundamental right / an essential entitlement；"免费"除了 free of charge，还可说 at no cost / without charge。

  - bear the cost → foot the bill / shoulder the expense；"补贴"subsidize 可换 offset the cost / provide a subsidy。

  - doomed to fail → bound to fail / heading for failure；disastrous outcomes 可换 dire consequences / unintended backlash，比空泛的 bad results 有分量。

  上述搭配与长句处理妥当后，语言可与其论证质量相称。]

===== 糖类食品与健康

#prompt(src: "剑16-3")[
  Many manufactured food and drink products contain high levels of sugar, which causes many health problems. Sugary products should be made more expensive to encourage people to consume less sugar.

  Do you agree or disagree?

  Give reasons for your answer and include any relevant examples from your own knowledge or experience.
]

#resp(src: "某考生")[
  #plan[
    + intro: sugar tax helps, but is not the only remedy
    + problem: sugar illness; sweet tooth + low prices $->$ obesity
    + tax works, but price-insensitive buyers still buy
    + combine: industry standards + sweeteners + education/subsidies
    + conclusion: multi-pronged approach best
  ]
For many years, the high content of sugar in snacks and beverages has raised public concern of the health risks they entail. In my opinion, making these sweet foodstuff mandatorily expensive is only one way to dissuade sugar consumption, among others.

  The scientific research linking high sugar intake to health problems is well established. However, it is unfortunate that human beings, like all primates, have an inveterate preference to sugar: consumers, especially children, just cannot get over their sweet tooth for bakery and soft drinks. To make matters worse, these food products are often sold at low prices, thanks to the efficiency of the modern food industry. Given all the above, is it any wonder that people struggling with obesity, diabetes, or cardiovascular diseases are on the rise  each year?

  That is why the idea of making sugary products more expensive is suggested. To my mind, this is an effective way of discouraging sugar consumption, for example by putting a special tax on these products. However, it is by no means the only way, or even the best way. For example, consumers insensitive to prices may still purchase large quantities of sweets to the detriment of their health. Another idea is putting together industry standards disallowing products with high sugar levels. Yet another is incentivizing producers to use sugar substitutes. I believe the best result can be achieved with a combination of all these methods.

  In conclusion, food products with high sugar levels should be discouraged as they present a host of health issues for consumers, and the most effective strategy is for a number of methods to work in tandem.]

#appraise(ta:7.5, cc:7.5, lr:8, gra:7)[本文立论留有分寸，没有简单地表示同意或不同意，而是将征税定位为 one way among others。这一空间使后文得以展开：先铺陈嗜甜与低价的社会现状，再承认征税有效但不足，兼及行业标准与代糖，结论归于多措并举。带 should 的观点题尤需避免非黑即白，这种留有余地的写法值得借鉴。

  但有几处搭配尚需调整：

  - "sweet foodstuff" 用词不准，foodstuff 多指原料、食材，成品零食饮料用 sweet foods / confectionery 更贴；mandatorily expensive 也生硬，说 made more expensive by law / subject to a levy 更自然。

  - "cannot get over their sweet tooth for bakery and soft drinks" 搭配不对，sweet tooth 后不接 for，改成 have a sweet tooth for bakery products and soft drinks；on the rise 后少了个空格，each 前补上。

  - "it is by no means the only way" 后面连举三个 Another idea / Yet another，句式重复；换成 a second option is... / a complementary measure is...，层次更清楚。

  可积累以下替换表达：

  - health risks they entail → the health hazards they pose / the health problems associated with them（pose 后直接接风险，比 entail 常见）。

  - dissuade sugar consumption → curb / reduce sugar intake；"对价格不敏感的买家"price-insensitive buyers 也可说 those unmoved by price rises。

  - work in tandem → work in concert / be combined / reinforce one another；"多管齐下"还可说 a multi-pronged approach，比 a combination of methods 简洁。

  立论的分寸已具，补足搭配即可达到相应档次。]


==== #awesome[科技]





===== 纸质读物还有未来吗？

#prompt(src: "剑15-2")[
  In the future, nobody will buy printed newspapers or books because they will be able to read everything they want online without paying.

  To what extent do you agree or disagree with this statement?

  Give reasons for your answer and include any relevant examples from your own knowledge or experience.
]

#resp(src: "某考生")[
  #plan[
    + intro: online reading convenient, but print will not vanish
    + screens: portable, multimedia, interactive $->$ strong appeal
    + paper: eye-friendly, immersive, few distractions $->$ value
    + add: not everything online is free
    + conclusion: print still has a place
  ]
These days, people spend much less time on printed books and newspapers than before the internet and cell phone became widespread. Some go on to contend that there will be no place for physical books in the future because everything will be available online for free. While technological improvements of online reading will certainly continue to advance, I believe physical books can hold their ground due to their unique appeal.

  On the one hand, the advantages of reading off a screen are undeniable. For example, the convenience and portability offered by smartphones in unchallenged by physical books:  you can check the news on your phone while taking the subway. Moreover, the media-rich experience of online reading is much more attractive than fixed content books, with enhanced interactivity of AI chats and networked discussion groups. As a result, many students prefer learning from their iPads than using paper books.

  But on the other hand, paper books have not completely phased out either. They are eye-friendly, putting much less of a strain on reader's eyes than electronic screens, a important feature for children. Ironically, the shortcomings of books, such as lack of rich media and interactivity, can be an advantage in this day and age when people's attention is constantly bombarded by ubiquitous media content and chat messages. Many serious readers prefer a quiet, undistracted book reading experience to shallow, fragmented screen browsing. Indeed, research shows that today's students have a shorter attention span as a result of online reading habits. For this reason, some schools already forbid the use of smartphones in classrooms as an aid for learning. Lastly, not everything online is free of charge, and some information is only available in book form.

  In summary, although reading online often provides a convenient and content rich experience, paper books offer an eye healthy and immersive flow that will continue to attract many readers in the future.]

#appraise(ta:8, cc:8, lr:7.5, gra:7)[让步—反驳的两段式在此运用得当：先承认屏幕阅读便携、多媒体与互动之长，再从护眼、沉浸、注意力不被干扰、未必免费等方面回应，结论仍落在纸质书保有一席之地。先承认对方长处再作反驳，比径直否定更有说服力，值得借鉴其结构。

  几处明显错误得先补：

  - "the convenience and portability offered by smartphones in unchallenged by physical books" 拼错了，in 应是 is；"physical books:  you can" 冒号后多了个空格，删掉一个。

  - "a important feature" 冠词错了，important 以元音音素开头，要用 an；"reader's eyes" 指多个考生，宜作 readers' eyes。

  - "forbid the use of smartphones in classrooms as an aid for learning" 逻辑拧了，学校禁手机是因为它妨碍学习，不是"作为学习辅助"，改成 since they distract from learning，或干脆去掉 as an aid for learning。

  以下表达更为正式：

  - hold their ground → stand the test of time / remain relevant / weather the competition；"被淘汰"phase out 也可说 become obsolete / fall by the wayside。

  - eye-friendly → easy on the eyes / less straining on the eyes；"沉浸式体验"可说 an immersive experience / a distraction-free reading experience。

  - content rich 作定语应加连字符 content-rich；fragmented screen browsing 已经不错，同义还能换 shallow, skimming-style reading，和沉浸式对照更鲜明。

  结构完整，补上拼写与逻辑上的疏漏即可。]

===== 论科学改善生活

#prompt(src: "剑18-1")[
  The most important aim of science should be to improve people's lives.

  To what extent do you agree or disagree with this statement?

  Give reasons for your answer and include any relevant examples from your own knowledge or experience.
]

#resp(src: "某考生")[
  #plan[
    + intro: primary aim of science $=$ explore the unknown
    + science driven by what/what may be $->$ applications lag
    + distinguish: engineering delivers utility, science supplies theory
    + conclusion: utility only $->$ science loses its light
  ]
There are those who believe that the most important aim of science should be to improve people's lives. In my opinion, this is a misguided view: science should first and foremost be focused on exploring the unknown, and not directly confined to the betterment of everyday livelihood.

  If you look at history, the spearhead of scientific discoveries has never been aimed at practical matters. Be it the revelation of DNA's mythical double helix structure or the successful proof of Fermat's last theorem, the problems that drive the scientific mind are "what is there" and "what is possible", as opposed to an urge to produce some specific utility. This is manifested by the fact that most of science's achievements do not have immediate applications -- it is often after years have passed that a scientific discovery has inspired some tools to be made.

  That is why science and engineering are separate disciplines taught at universities. Indeed, engineering is what looks after our practical needs and gives us the railway, the washing machine, the internet, and most recently AI. That said, engineers often employ scientific theories or perspectives -- their sharpest tool, some of which developed long ago -- to conquer the technical difficulties.

  To conclude, science is the vanguard of human creativity, a trailblazer forever illuminating the murky terrains of the unknown. If forced to aim at improving people's lives, science would soon lose its lustre and simply disappear behind engineering.]

#appraise(ta:7, cc:8, lr:8.5, gra:7.5)[论及科学与生活，多数习作沿“科技改善生活”落笔，本文则不落俗套：科学的首要目标是探索未知，改善生活只是副产品，立场始终一致。作者不正面驳斥，而以历史案例说明应用滞后，再将科学与工程区分开来，论证因而稳固。结尾 vanguard、trailblazer 收束有力，值得积累。

  要说毛病，是几处话说得太满：

  - "the spearhead of scientific discoveries has never been aimed at practical matters" 略绝对化，never 容易被举反例，换成 is seldom aimed at 或 is rarely driven by 更稳；"most of science's achievements do not have immediate applications" 也宜说 many，免得被一句 medicines、GPS 反驳。

  - "Be it the revelation of DNA's mythical double helix structure or the successful proof of Fermat's last theorem" 里 mythical 用词不当，mythical 是"神话的"，形容双螺旋结构很怪，删掉或换成 elegant。

  - "their sharpest tool, some of which developed long ago -- to conquer the technical difficulties" 插入语打断了句子，同位语和后面 to conquer 接不上，改成 engineers employ scientific theories, their sharpest tools, many developed long ago, to conquer...。

  可补充以下同义表达：

  - explore the unknown → push the frontiers of knowledge / probe the unknown；"改善生活"可说 improve people's livelihoods / enhance everyday well-being。

  - be confined to → be restricted to / be limited to；applications lag 可说 practical uses often follow years later / applications tend to trail discovery。

  - trailblazer / vanguard → pioneer / pathfinder；结尾的 lose its lustre 用得不错，同义还能说 lose its vitality / be stripped of its purpose。

  角度已具新意，收敛绝对化表述并理清断句，可进一步巩固得分。]


==== #awesome[社会生活]

===== 音乐促进跨代交流

#prompt(src: "剑14-3")[
  Some people say that music is a good way of bringing people of different cultures and ages together.

  To what extent do you agree or disagree with this opinion?

  Give reasons for your answer and include any relevant examples from your own knowledge or experience.
]

#resp(src: "某考生")[
  #plan[
    + intro: music universal, yet often marks subcultures
    + concede: shared music across cultures/ages $->$ common humanity
    + taste formed in teens $->$ generational divides $->$ family case
    + conclusion: music both connects and divides
  ]
  There are those who assert that music, like sport, can unite people from different cultures and ages. In my opinion, while music in general holds universal appeal to people of all backgrounds, it more often than not serves to divide people into their subcultures.

  It is true that humans of all walks of life, irrespective of culture, nationality, or ages, are attracted to music, at least to some degree. One can say that it is simply part of humanity. For example, ancient Chinese flutes made from the bones of bird legs have been excavated, with holes on the instrument representing the seven pitches we usually associate with modern music scores. This shows that very different cultures and ages have a common understanding of how music works. Nowadays, people all over the world can come together in the enjoyment of European classical, Jazz, and African percussionist music.

  On the other hand, music is inherently an expression of one's culture and times, therefore it sometimes also erects walls among people of different subcultures or age groups. I suspect that our taste of music is shaped in adolescence, the formative years of our life, and does not change much afterwards. In my family, Grandpa only listens to Beijing Opera; Father's favorites are the "revolutionary" music in the 1960s, while my daily dose are country and pop prevailing in the 1990s. Moreover, we each cannot stand the other's genre of music. Obviously this is by no means an isolated case.

  In conclusion, though people of different cultures and age groups may sometimes share common music genres, they often tend to get attached to  a particular music representing that group, which in turn becomes part of the group identity.]

#appraise(ta:7.5, cc:8, lr:7.5, gra:7.5)[全文四段规整，开篇亮出立场——音乐固然具有普遍吸引力，但更多是将人划入各自的亚文化，这一判断延续至结尾。两个主体段一让步一反驳：骨笛与跨文化的古典、爵士、非洲打击乐证明其共通，一家三代各有所好且互不相容则论证代际隔阂。家庭一段贴题而具生活气息，是本文最扎实之处。

  但几处推演与句式尚欠严谨：

  - 第二段拿骨笛推出 different cultures and ages have a common understanding of how music works，结论偏大——古人对音阶有共识，推不出今天不同年龄的人也如此，换成 music has universal appeal, which explains why it is enjoyed across cultures 更稳。

  - Grandpa... Father's favorites... my daily dose are... 三样并列，my daily dose are 应改成 my daily listening is；music is inherently..., therefore it... 用逗号连两个句子，也该改成分号或拆开。

  - a particular music 要说 a particular genre/type of music，music 不可数；结尾双空格删掉。

  以下表达可供借鉴：

  - unite people → bridge the gap between generations / transcend cultural divides / foster a sense of belonging（bridge the gap 后接 between A and B）。

  - universal appeal → a universal language / cross-cultural resonance；反过来 erects walls、cannot stand 偏口语，换成 creates divisions / widens the generation gap、has little tolerance for 更正式。

  - taste of music 应作 musical taste（taste 表"品味"不可数）；part of the group identity 可说 a marker of generational identity / a badge of belonging，比空泛的 symbol 更自然。

  例子选得贴切，将几处细节对齐后，语言可与之匹配。]

===== 每周工作时间该缩短吗？

#prompt(src: "剑19-2")[
  The working week should be shorter and workers should have a longer weekend.

  Do you agree or disagree?

  Give reasons for your answer and include any relevant examples from your own knowledge or experience.
]

#resp[
  #plan[
    + intro: agree with shorter week, but context matters
    + P1: historical trend $->$ fewer workdays as productivity rises
    + P2: naive to ignore each country economic conditions
    + conclusion: 3-day weekend desirable after careful macro study
  ]
  It has been argued that the working week has too many work days and too few weekend days. I largely agree with this proposal, while also acknowledging that the work-rest balance should reflect economic realities.

  To my mind, it is the trend of history that working days should gradually diminish as the means of production advances. Indeed, work is only a means of subsistence for most people, not life itself, and it is only right that working people should enjoy the fruit of progress in technologies, such as AI, robotics, and automation, most notably by reducing the work days and spending more quality time enjoying themselves -- with families and friends, on a trip, or reading books -- the possibilities are endless. This trend is evidenced, for example, when Saturday was officially recognized as a weekend day in China in the 1990s, and I see no reason why the same trend cannot continue.

  On the other hand, it is also naive to ignore the economic conditions on the ground of each country when making such far-reaching decisions as reducing the work days in a week. One must be fully aware that radically cutting work days may lead to a decrease in production output, under-employment, and other unforeseen social upheavals. Therefore meticulous care must be taken to ensure accurate measurement and analysis before going forward with a new national work-rest balance.

  To conclude, I look forward with optimism to a 3-holiday week provided the decision is made after a thorough study of the macro-economic conditions.]

#appraise(ta:7, cc:7.5, lr:8, gra:7)[有条件的同意较难把握，本文处理得当：总体赞成，但须视经济条件而定，结论以 provided 扣回前提，前后一致。两个主体段分述历史趋势与现实风险，支持与顾虑兼具。此类立论宜辅以实例，本文两段议论偏多、实例偏少，是其主要不足。

  以下用词需调整：

  - "working days should gradually diminish" 用词不准，diminish 多指数量、价值的减少，天数变少用 decrease / be reduced 更自然；"reduce the work days" 也一样，说 shorten the working week / cut the number of workdays 更地道。

  - "as the means of production advances" 里 means 是单复数同形，谓语该用 advance；"on the ground of each country" 搭配错了，"考虑到"是 given / in light of，这里是"各国的经济状况"，改成 given the economic conditions of each country。

  - "a 3-holiday week" 表达生硬，说 a three-day weekend 或 a shorter working week 更清楚；"too few weekend days" 也宜说 too few days off。

  以下搭配在写作中较为常用：

  - work-rest balance → work-life balance / the balance between work and leisure（这个搭配写作里高频，值得记牢）。

  - fruit of progress → the dividends of progress / the benefits of technological advances；"享有闲暇"可说 enjoy more leisure time / spend more quality time。

  - far-reaching decisions → decisions with wide-ranging consequences；unforeseen social upheavals → unintended social consequences / ripple effects，后者更克制。

  框架尚完整，补足实例并调整搭配，可望有所提升。]


===== 论存钱

#prompt(src: "2026-04")[
  It is important for everyone, including young people, to save money for their future.

  To what extent do you agree or disagree with this statement?

  Give reasons for your answer and include any relevant examples from your own knowledge or experience.
]

#resp[
  #plan[
    + intro: saving money is wise $->$ fully agree
    + reason 1: rainy-day buffer $->$ job loss case + insurance analogy
    + reason 2: cures spendthrifts; savings $->$ bonds/funds $->$ delayed gratification
    + conclusion: start the habit early
  ]
We often hear the age-old advice telling people, young and old, to save money for the future. From my personal experience, I cannot agree more to this wise suggestion.

Life is full of surprises, some good, some not. I believe saving some money for a rainy day is always a wise decision. So when I was suddenly downsized a couple of years ago, I thanked my lucky stars that I had still kept some savings, accumulated through the years, to keep me afloat until I found another job. The little extras put together go a long way in carrying you through difficult times; that's why we have insurances, some versions of which are even mandatory, required by state laws.

In fact, the habit of putting cash in the bank once in a while has more benefits than just rescuing you from hot waters. It is a great cure for spendthrifts, for example. All the expensive but ultimately useless gizmos and trinkets should be your money sitting in the bank. Better still, with a little care, the savings deposits can be used to buy bonds, funds, and pensions: investments that will increase in value. Even young people can learn something from the habit: it teaches them about delayed satisfaction -- a key differentiator of long-termism achievers from the rest, studies show.

In conclusion, I fully appreciate the wisdom in saving money regularly, and would heartily encourage everyone, children and adult, to start or continue the good habit as early as possible.]

#appraise(ta:7, cc:7.5, lr:8, gra:6.5)[立场从首段就明确——完全赞同，且以亲身经历支撑，这一点比空谈道理有力。第二段用"失业时靠存款撑到找到新工作"作论据，再类比强制保险，论证路径清晰；第三段转出"存款还能治乱花钱、可买债券基金养老金"，并落到延迟满足这一概念，立意有提升。词汇是本文的长处，rainy day、keep me afloat、rescue from hot waters、spendthrifts、delayed satisfaction 都用得生动，明显高于同等分数段的平均水准。

  精确性与句法上有几处需订正：

  - "I cannot agree more to this wise suggestion" 搭配不当，agree 后接 with，改 cannot agree more with this wise suggestion。

  - "it teaches them about delayed satisfaction" 术语有误，心理学通行的说法是 delayed gratification；"long-termism achievers" 也生造，改 people who achieve long-term goals。

  - "children and adult" 单复数不一致，改 children and adults；"some versions of which are even mandatory, required by state laws" 语序绕，改 some of which are even mandatory under state law。

  理财话题的表达可积累如下：

  - save for a rainy day → set aside money for emergencies / build a financial buffer；keep me afloat → tide me over / keep me solvent。

  - spendthrift → a compulsive spender / someone who lives beyond their means；delayed gratification → self-restraint / forgoing instant rewards。

  - put cash in the bank → deposit money / set money aside；increase in value → appreciate / yield a return。

  语言底子不错，把搭配和术语订正后，分数还可再上。

]

==== #awesome[城市化与全球化]

===== 私校家庭该免税吗

#prompt(src: "2026-04")[
  Families who send their children to private schools should not be required to pay taxes that support the state education system. To what extent do you agree or disagree with this statement?
]

#resp(src: "某考生")[
  #plan[
    + intro: disagree - private families still owe state schools
    + P1: hard to calculate fair rebate; bureaucracy costs
    + P2: social cohesion $->$ all taxpayers fund common system
    + conclusion: no tax relief for private schooling
  ]
Some people believe that parents of children who attend private schools should not need to contribute to state schools through taxes. Personally, I completely disagree with this view.

For a variety of reasons, it would be wrong to reduce taxes for families who pay for private education. Firstly, it would be difficult to calculate the correct amount of tax reduction for these families, and staff would be required to manage this complex process. Secondly, we all pay a certain amount of tax for public services that we may not use. For example, most people are fortunate enough not to have to call the police or fire brigade at any time in their lives, but they would not expect a tax reduction for this. Finally, if wealthy families were given a tax discount for sending their children to private schools, we might have a situation where poorer people pay higher taxes than the rich.

In my opinion, we should all be happy to pay our share of the money that supports public schools. It is beneficial for all members of society to have a high quality education system with equal opportunities for all young people. This will result in a well-educated workforce, and in turn a more productive and prosperous nation. Parents of children in private schools may also see the advantages of this in their own lives. For example, a company owner will need well qualified and competent staff, and a well-funded education system can provide such employees. In conclusion, I do not believe that any financial concessions should be made for people who choose private education.]

#appraise(ta:7.5, cc:7.5, lr:7, gra:7.5)[立场清楚——完全不同意减免私校家庭的税负，全文未有动摇。论证次序务实：先陈操作层面的难处（减免额度难核算、行政成本高），再申原则（公共服务人人纳税、低收入者不应承担更高税负），最后补充公共教育的社会效益，照顾到私校家庭亦受其惠这一点。警察与消防的类比将抽象原则具体化，值得借鉴。

  类比虽好，桥还得自己搭：

  - "we all pay a certain amount of tax for public services that we may not use" 后面举警察、消防的例子，逻辑对，但接一句 but they would not expect a tax reduction for this 后，最好点明类比到教育上，否则论证衔接尚欠紧密；加一句 The same logic applies to state schools 会更顺。

  - "a high quality education system" 作定语要加连字符 a high-quality education system；"well qualified and competent staff" 同样作定语，宜作 well-qualified and competent staff。

  - 结尾 In conclusion 和前面 In my opinion 都放在段内，两个信号词叠在最后一段，读着重复；保留一个即可。

  可积累以下同义表达：

  - tax reduction / tax discount → tax relief / a tax break / a financial concession；"免税"还可说 be exempt from taxes。

  - public services → essential services / state-provided services；"社会凝聚力"social cohesion 在这类题里很好用，可换 the social fabric / a shared sense of community。

  - well-educated workforce → a skilled workforce / a competent labour force；prosperous nation → a thriving economy / a more prosperous society。

  类比到位，补足衔接并统一连字符，即可巩固现有评分。]


==== #awesome[教育]





===== 驾照该进课堂吗

#prompt(src: "2026-11")[
  Driving a car is a valuable skill and should therefore be taught in schools. Do you agree or disagree?
]

#resp(src: "某考生")[
  #plan[
    + intro: driving $=$ skill, but not school's job
    + P1: parents best for practical skills; instructors if needed
    + P2: emergency argument weak; schools focus academics
    + conclusion: leave driving to family / learner
  ]
There are many important life skills such as the ability to operate a vehicle that are developed both through childhood and early adulthood, but teaching these should not necessarily be left to education departments, as will now be argued.

The principal provider of knowledge to a child should be the parent, and although more academic subjects such as science and languages should be left to professionals, abilities like driving and swimming are best taught by parents, at least initially. If the parent feels they are not suited to the task, or the law in that country does not allow parents to teach their children to drive, then a driving instructor should be sought, not a school. In addition, it could be argued that although operating a car is a useful skill, it is not essential and should be something that each individual decides rather than being a compulsory part of their education. Other subjects which provide a more rounded education should be emphasised, as this will allow the student to be able to find a position of employment more easily once they graduate from school or further studies.

However, an argument could be made that the ability to drive could be required in an emergency situation, and therefore should be taught. Yet situations where this would actually be required would be rare, and less valuable than other skills such as first aid.

To conclude, it would be better for schools to focus on academic topics, leaving the parents or the student to decide when and how to learn other skills like driving.]

#appraise(ta:7.5, cc:7.5, lr:7.5, gra:7)[立场是“驾驶有价值，但学校不宜承担教学”，首尾一致。主体先论父母或教练才是合适的任教者、驾驶并非常规必修，再以“情况罕见、不如学习急救”让步化解反方论点。让步段简洁有力，未喧宾夺主——让步本就不宜写成第二篇正文，此处的分寸值得借鉴。

  以下几处套话与搭配需删改：

  - "teaching these should not necessarily be left to education departments, as will now be argued" 里的 as will now be argued 像是在宣布下文要写什么，属于论文式的铺垫，雅思短文里显得刻意，删掉即可；"developed both through childhood and early adulthood" 搭配也松，改成 are developed in childhood and early adulthood 更简洁。

  - "not essential and should be something that each individual decides" 逻辑可再紧一点，把"非必修"和"个人选择"之间补个因果：since it is not essential, the decision of whether to learn it should be left to each individual。

  - "Other subjects which provide a more rounded education should be emphasised" 里英式拼法 emphasised 没错，但全文其它地方用美式还是英式要统一；这里可改 emphasized 保持一致。

  可积累以下表达：

  - a valuable skill → a useful / practical life skill；"必备技能"可说 an essential skill / a core competency。

  - compulsory part of their education → a mandatory part of the curriculum；"选修"the elective option / optional，写作里常和 compulsory 对举。

  - a more rounded education → a well-rounded education / a broad education；first aid 已经很具体，同义还能说 basic emergency training。

  删去那句铺垫、统一拼法后，表达可更连贯。]

===== 十八岁前必须在校吗

#prompt(src: "2026-02")[
  Everyone should stay at school until 18. To what extent do you agree or disagree?
]

#resp(src: "某考生")[
  #plan[
    + intro: stay to 18 partly good, not for all
    + P1: benefits $->$ skills + qualified workforce + maturity
    + exceptions: weak students, gifted talents learn by doing
    + conclusion: keep policy but allow flexible paths
  ]
It is said that all children should continue schooling until the age of eighteen. While this policy may prove to be beneficial to a certain extent, I hold the view that it is not fit for all.

To begin with, there are a number of apparent reasons for keeping school leaving age to eighteen. First, it is of paramount importance to equip youngsters with fundamental life skills and knowledge so that they can enter the workforce as highly-qualified candidates. Working at an early age, albeit providing valuable hands-on experience, is likely to deter kids from pursuing higher education. In fact, without the proper education and training, rarely could children under eighteen make right career decisions as well as possess appropriate skill sets to negotiate higher base salary. Moreover, teenage years are theoretical milestones of adolescents' development in shaping their personality traits. Thus, only by staying in education under the guidance and orientation of adults could young people grasp moral behaviours and become law-abiding citizens.

On the other hand, I strongly believe that not all children are obliged to attend a school until eighteen. A notable exception is for those with poor academic performance. There are multiple cases of successful entrepreneurs who drop out of school, yet managed to establish a thriving business without any formal education background. In other words, there is no one-size-fits-all approach to learning. Some individuals would learn best through direct contacts with real life circumstances. In addition, gifted kids with special talents should be noticed and nurtured in a different training course to boost their innate ability to the fullest. For example, a girl bestowed with a great voice should spend time on practicing singing skills so that her talent can prosper instead of learning subjects which are not her forte.

In short, compulsory education until the age of eighteen is acceptable since children in teenage years still lack intellectual and emotional maturity. However, the essence of education is to tap into the potential in learners. Therefore, kids should be given the freedom to follow the most suitable learning path based on their individual style and inborn talents.]

#appraise(ta:8, cc:8, lr:8, gra:7)[立场为有条件赞成——读至 18 岁总体可取，但不适用于所有人，理由与例外兼顾，结论落到为不同天赋的学生提供灵活路径。论证的突出之处在于视角：正面论及技能、就业与品格养成后，又举退学创业与天才儿童两例，文章因而更有厚度。能否写出例外，是本文优于一般习作之处。

  以下表达不够自然，需调整：

  - "rarely could children under eighteen make right career decisions" 倒装用得没必要，而且 make right career decisions 缺冠词，改成 can hardly make the right career decisions，更自然也更稳。

  - "teenage years are theoretical milestones of adolescents' development" 里 theoretical 是误用，想说的应是"关键阶段"，改成 crucial / formative milestones；adolescents' 和前面的 teenage years 语义重复，留一个即可。

  - "a girl bestowed with a great voice should spend time on practicing singing skills so that her talent can prosper" 表达偏奇，bestowed with、talent can prosper 都不自然，改成 a girl with a gifted voice should spend time practising singing so that her talent can flourish。

  可建立如下同义链：

  - equip youngsters with fundamental life skills → equip young people with essential life skills / give them a solid foundation；"合格的求职者"可说 competitive candidates / well-qualified applicants。

  - one-size-fits-all approach → a uniform approach / a blanket policy；"因材施教"可说 tailor education to individual needs / personalised learning。

  - tap into the potential → unlock / nurture students' potential；innate ability → natural talent / inborn aptitude，和前面的 gifted、talent 形成同义链。

  论证角度与例外皆已具备，理顺上述句式后，语言可与之相称。]


==== #awesome[媒体]





===== 艺术投资是浪费吗

#prompt(src: "2026-07")[
  Government investment in the arts, such as music and theatre, is a waste of money. Governments must invest this money in public services instead. To what extent do you agree with this statement?
]

#resp(src: "某考生")[
  #plan[
    + intro: arts spending not a waste
    + P1: public services vital $->$ health, roads, schools
    + P2: arts $->$ culture, identity, tourism, soft power
    + conclusion: both needed; arts deserve support
  ]
These days, the government spends a large part of its budget not only on public services, but also arts. Although I agree that it is important to spend money on public services, I do not think spending on the arts is a waste of money.

There are several reasons for spending a significant amount of the government budget on public services. First and foremost, public services are the things such as hospitals, roads and schools, and these things determine the quality of life that most of us will have. For example, if the government does not spend enough money on hospitals, the health of our society may decline. Similarly, if not enough money is spent on schools, our children may not be properly educated. Also, it will be the poor in our society that will be affected more if we do not spend enough on these things because they are the ones more dependent on such services.

However, this does not mean that the arts should be completely neglected. To begin, it is difficult for many arts institutions to generate much profit, so without some help from the government, many theaters and other such places may have to close. Moreover, the arts also have an important impact on our quality of life. Many people get great pleasure in going to see music and theatre performances so it is important that the government assists such institutions so that they can continue to provide entertainment to the public.

To sum up, there are clear benefits of ensuring a large amount of investment goes into public services as this influences the quality of life for nearly all of us. That said, I do not believe spending money on the arts is a waste of money as this too provides important benefits.]

#appraise(ta:7, cc:7.5, lr:6.5, gra:7)[立场清楚——公共服务固然重要，但艺术并非浪费，两边兼顾，结尾以 That said 温和收束而立场未变。论证先承认公共服务关乎多数人的生活质量和弱势群体的依赖，再从剧院盈利困难、艺术提升生活质量两方面为艺术辩护。结构完整，不足在于句式简单、重复较多，较好的观点未获得相称的语言支撑。

  需先处理重复与口语化表达：

  - "public services are the things such as hospitals, roads and schools, and these things determine the quality of life" 里 the things / these things 反复出现，很口语；改成 public services such as hospitals, roads and schools underpin our quality of life，一句顶三句。

  - "if the government does not spend enough money on hospitals, the health of our society may decline. Similarly, if not enough money is spent on schools..." 两句几乎一个模子，可合并：inadequate funding for hospitals and schools would put public health and education at risk。

  - "To begin" 作"首先"讲不地道，应是 To begin with；结尾 a waste of money 原样重复了题目和开头三遍，换成 a misuse of public funds / an unjustifiable expense 更好。

  词汇层面可作如下调整：

  - a large part of its budget → a substantial portion of its budget；"投资艺术"可说 fund the arts / allocate funds to cultural programmes。

  - generate much profit → be commercially viable / turn a profit；"难以盈利"可说 struggle to break even，比 does not generate much profit 更精确。

  - quality of life → well-being / living standards；important benefits → tangible / invaluable benefits，避免通篇 important 一个词。

  论点成立，将句子写得简洁准确，文章档次可相应提升。]
