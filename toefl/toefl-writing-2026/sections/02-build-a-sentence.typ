#import "../globals.typ": *

// ============================================================================
// 02 —— Build a Sentence
// ============================================================================

#chapter-slide(
  num: "02",
  name: [Build a Sentence],
  en-name: "10 ITEMS · ~6 MIN 50 S · GRAMMAR PUZZLE",
  points: (
    [10 道题、约 41 秒一题，全有或全无],
    [先看标点，再找主谓，最后处理干扰词],
    [最常错的是名词性从句里的语序],
  ),
  color: blue,
  note: [第二章讲第一类任务：它不是写作题，是语法拼图。],
)

== 任务机制：把词块拖成一句话

#grid(
  columns: (1.1fr, 1fr),
  column-gutter: 1.2em,
  align: (left + top, left + top),
  [
    #panel(title: [ETS 官方描述], accent: blue)[
      #text(size: 0.82em)[#en[“Test takers see one intact sentence followed by another sentence with words or phrases in the wrong order. The two sentences form an exchange between speakers.”]]
      #v(4pt)
      #text(size: 0.78em, fill: mute)[考的是 sentence structures——沟通所必需的基本功。]
    ]
    #v(6pt)
    #panel(title: [屏幕上会发生什么], accent: blue)[
      #pts(
        (
          [读到一段*短对话*：A 说一句，你补 B 的回应],
          [回应句里留有若干*空格*，下方是 *4–8 个词块*],
          [词块可能是单词，也可能是短语（personal favorites / would like）],
          [有时*选项多于空格*——多出来的就是干扰项],
          [有些题带*预填锁定词*，它们是现成的结构起点],
        ),
        color: blue,
        gap: 4pt,
        size: 0.8em,
      )
    ]
  ],
  [
    #sample(title: [官方样题（ETS Test Overview）], accent: blue)[
      A: *What was the highlight of your trip?*

      词库：#text(size: 0.9em)[the / tour guides / who / showed us around / the old city / were / fantastic]

      答案：#text(weight: "bold")[The tour guides who showed us around the old city were fantastic.]
    ]
    #v(6pt)
    #kpi("10 题 · 6′50″", [约 41 秒一题，每题独立计时], color: blue, note: [官方 PDF 只写 “A clock will show you how much time you have”])
    #v(6pt)
    #alert-bar(color: crimson)[
      *全有或全无*：#en[“Every word must be in the correct position for you to receive credit (1.0). If even one word is in the wrong place, the item scores 0.0. There is no partial credit.”]
    ]
  ],
)

#src[ETS《Updated TOEFL iBT Test Overview》p.13；Magoosh《TOEFL Build a Sentence: A Complete Guide (2026)》]

#speaker-note[
  强调：这不是写作题，是语法题。10 题约 41 秒一题；错一个词整题归零，所以检查比速度重要。
]

== 三条线索，四个语法模式

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.2em,
  align: (left + top, left + top),
  [
    #panel(title: [三条线索（原文明确排序：they are not equally useful）], accent: blue)[
      #block(below: 1em)[
        #tag[1 · 最重要] #h(5pt) #text(size: 0.84em, weight: "bold")[标点]
        #text(size: 0.78em)[句号 = 陈述句；问号 = 疑问句。#en[“This single clue determines the word order for the entire sentence.”]]
      ]
      #block(below: 1em)[
        #tag[2 · 很有用] #h(5pt) #text(size: 0.84em, weight: "bold")[预填词]
        #text(size: 0.78em)[句首已放 *can* 且句末是句号 → 首词必须是主语（I / you）；若是问号，首词就是疑问词。]
      ]
      #block[
        #tag[3 · 最没用] #h(5pt) #text(size: 0.84em, weight: "bold")[对话语境]
        #text(size: 0.78em)[对话有时并不自然；考试只看*语法是否正确*。]
      ]
    ]
    #v(6pt)
    #soft[
      #text(size: 0.78em, weight: "bold", fill: blue)[干扰词怎么处理]
      #v(2pt)
      #text(size: 0.76em)[找*成对*的选项：动词形式（prevent / prevents）、冠词（a / the）——语法会替你排除一半。放完词后还剩选项是正常的，#en[“Do not try to use every word.”]]
    ]
  ],
  [
    #panel(title: [四个模式覆盖绝大多数题目], accent: blue)[
      #block(below: 1em)[
        #text(size: 0.82em, weight: "bold", fill: blue)[① 主谓宾 SVO]
        #text(size: 0.76em)[#en[The new library downtown (主) opens (谓) next Monday (状).] 先定主语和谓语，再往外搭。]
      ]
      #block(below: 1em)[
        #text(size: 0.82em, weight: "bold", fill: blue)[② 疑问语序：助动词前置]
        #text(size: 0.76em)[看到问号，立刻在词库里找 do / does / did / can / could / will / would / should / have / has / is / are / was / were。题目中*疑问句略多于陈述句*。]
      ]
      #block(below: 1em)[
        #text(size: 0.82em, weight: "bold", fill: blue)[③ 名词性从句 / 嵌入疑问（最难）]
        #text(size: 0.76em)[从句内部*恢复陈述语序*：#en[Do you know if the movie is almost over?] / #en[Could you tell me where I can find the textbook?] 引导词：if, whether, where, what, when, how, who, why。]
      ]
      #block[
        #text(size: 0.82em, weight: "bold", fill: blue)[④ 一致关系]
        #text(size: 0.76em)[主谓一致（#en[The list of items is on the desk.]——主语是 list）与代词一致（#en[Our essays are due Friday. Submit them on time.]）。]
      ]
    ]
    #v(6pt)
    #alert-bar(color: crimson)[
      #en[“Getting this wrong is the single most common mistake on this task.”] ——官方模考 10 题里有 4 题考的就是从句语序。
    ]
  ],
)

#src[Magoosh《TOEFL Build a Sentence: A Complete Guide (2026)》；ETS 官方全套模考 Practice Test 1（Writing 部分 10 题）]

#speaker-note[
  线索有优先级：标点 > 预填词 > 语境。四个模式里，名词性从句语序是最大失分点，官方模考 10 题中占 4 题。
]

== 六步法 + 官方样题拆解

#grid(
  columns: (1fr, 1.1fr),
  column-gutter: 1.2em,
  align: (left + top, left + top),
  [
    #panel(title: [六步法（原文 Step 1–6）], accent: blue)[
      #steps(
        (
          [*看标点*：判断是陈述句还是疑问句],
          [*找主语和谓语*：在词库里扫名词/代词与动词],
          [*查一致*：is / are 之类的二选一],
          [*向外搭建*：宾语紧跟动词；时间状语通常放句末],
          [*放置剩余词*，并识别干扰项],
          [*通读整句*再提交——#en[“One wrong word means zero points.”]],
        ),
        color: blue,
        gap: 4pt,
      )
      #v(3pt)
      #text(size: 0.74em, fill: mute)[时间预算：读线索 10 秒 + 搭建 20 秒 + 检查 10 秒；练熟后多数题不到 30 秒。]
    ]
  ],
  [
    #sample(title: [官方样题拆解（ETS Practice Test 1 · 第 2 题）], accent: blue)[
      A: *I heard Anna got a promotion.*

      词库：do / you / know / if / a different department / moving to / she will be

      答案：#text(weight: "bold")[Do you know if she will be moving to a different department?]

      拆解：主句用*疑问语序*（Do you know…），从句用*陈述语序*（she will be moving…）。
    ]

    #panel(title: [常见错误], accent: crimson)[
      #pts(
        (
          [混淆疑问与陈述语序：#en[I don't know where is it.] #sym.crossmark → #en[where it is.] #sym.checkmark],
          [忽略一致：#en[The list of items are…] #sym.crossmark → #en[is…] #sym.checkmark],
          [时间状语位置：#en[I this morning left early.] #sym.crossmark → #en[I left early this morning.] #sym.checkmark],
          [不检查就提交；不用标点当线索],
        ),
        color: crimson,
        gap: 4pt,
        size: 0.76em,
      )
    ]
  ],
)

#soft[
  #text(size: 0.76em, weight: "bold", fill: blue)[怎么练] #h(6pt)
  #text(size: 0.76em)[① 先判断句型（陈述 / 疑问 / 含名词性从句）② 复习上面四个模式——#en[“Just these four covers the vast majority of Build a Sentence items.”] ③ 做完题要*说出每个词为什么放这里* ④ 用 41 秒计时，模拟真实节奏。]
]

#src[Magoosh《TOEFL Build a Sentence: A Complete Guide (2026)》《Free TOEFL Writing Practice》；ETS Practice Test 1]

#speaker-note[
  六步法的核心是第 1 步和第 6 步：先看标点定语序，最后通读一遍。练习时要求学生讲出理由，而不是只对答案。
]
