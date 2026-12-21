# 新托福写作全解（2026 新格式）· Touying 讲义

中文培训讲义，24 页，基于 Magoosh TOEFL 官方博客 2026 新格式系列文章与 ETS 官方材料整理。

## 编译

```bash
typst compile main.typ out/toefl-writing-2026.pdf
# 演讲者备注（pdfpc / Pympress 可用）
typst query main.typ --field value --one "<pdfpc-file>" > out/toefl-writing-2026.pdfpc
# 逐页预览图（生成物已加入 .gitignore）
mkdir -p out/preview && typst compile main.typ out/preview/p-{p}.png --ppi 90
```

依赖：`@preview/touying:0.6.1`（已缓存）。字体：Fira Sans + Noto Sans SC（正文）、Georgia（英文例句）。

## 目录结构

```
toefl-writing-2026/
├── main.typ                 # 入口：主题配置 + 全局排版 + include 各章
├── globals.typ              # 调色板、字体、页眉页脚、组件、封面/章节页/结尾页
├── sections/
│   ├── 00-intro.typ         # 封面 + 路线图
│   ├── 01-overview.typ      # 改革全景、任务结构表、评分与分数换算
│   ├── 02-build-a-sentence.typ
│   ├── 03-write-an-email.typ
│   ├── 04-academic-discussion.typ
│   ├── 05-practice.typ      # 通用原则、语言基本功、练习闭环、考场红线
│   └── 06-closing.typ       # 要点回顾 + 资料来源
└── out/                     # 编译产物（PDF + pdfpc 备注）
```

## 组件（globals.typ）

`panel` `soft` `sample` `kpi` `tag` `pts` `steps` `dtable` `right` / `wrong` `alert-bar` `src`
以及三个特殊版式：`cover-slide` `chapter-slide` `closing-slide`（均支持 `note:` 演讲者备注）。

## 资料来源

- Magoosh Blog · TOEFL Writing（2026 新格式）：<https://magoosh.com/toefl/writing/>
  - TOEFL Write an Email: A Complete Guide (2026) / Sample Responses
  - TOEFL Academic Discussion: A Complete Guide (2026) / Sample Responses
  - TOEFL Build a Sentence: A Complete Guide (2026)
  - TOEFL Writing Templates（Write an Email / Academic Discussion 两份 PDF）
  - Free TOEFL Writing Practice、How to Improve Your TOEFL Writing Score (2026)
  - One-Month TOEFL Study Schedule (2026)、Good TOEFL Score: 2026 Guide to New & Old Scales
  - TOEFL Writing Tips eBook (2026)
- ETS：Updated TOEFL iBT Test Overview（2026）、Writing Scoring Guide、TOEFL iBT Full-Length Practice Test 1

原始页面与转换文本抓取后已清理；上述链接与文号可重新获取。

## 口径说明

- 写作总时长以 ETS 官方 **23 分钟 / 12 题** 为准；Magoosh 材料写 “about 24 minutes”（7+7+10）。
- 单题 0–5 分，写作 band 1–6（0.5 递增），写作原始分 0–20；新旧分数对照以 ETS Table 3 为准。
- 邮件 100–120 词、讨论 120–130 词是 Magoosh 的目标区间；ETS 只规定讨论 “at least 100 words”。
