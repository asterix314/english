# 图表重绘手册（charts.md）

《雅思秘籍》图表重绘规范、技法与常见坑：把真题截图里堆叠、字小、留白多的旧图重画成干净横版图。

> 全书插图逐步从 PNG 换成 SVG（2026-12-16 定）。新图直出 SVG；改旧图时把 `image("...png")` 改成 `.svg` 并删 `width:`。下文以 SVG 为准，「遗留 PNG」条款只用于未换的旧图。

---

## 〇、环境

| 用途 | 命令 |
|---|---|
| Python（含 numpy / cv2 / Pillow） | `~/work/common/.venv/bin/python` |
| Typst 0.15.1 | `~/.local/bin/typst` |
| lilaq 文档 | https://lilaq.org/docs/category/reference |

**字体**：本机有 `Noto Sans` / `Noto Sans SC`（含真粗体）：`#set text(font: ("Noto Sans", "Noto Sans SC"), size: 10pt, lang: "en")`。
- 查字体用 `typst fonts | grep -i noto`，不用 `fc-list`（后者只反映 fontconfig，Typst 还含 Windows 字体目录）。
- `main.typ:61` 的 `#show figure: set text(...)` 会接管所有 figure 内容；书里的字形以整书编译为准，别只看独立对照页。figure 内再 `set text` 有效但通常没必要。

**版心**：`bookly` + `orly`、A4、`open-right: false`。列表项内可用宽度 ≈ 150mm（正文 184mm）。真题库图都在列表项里，画布宽设 **151mm**、插图不写 `width:`，10pt 即纸上真 10pt；写 `width: 82%` 会缩到 12.5cm，10pt 只剩 8.3pt。

**临时文件放仓库根 `.charts/`**（已 gitignore）。收尾时删掉预览、裁图、测量 PNG 和一次性脚本；别写进 `images/`、`appendix/probes/` 或仓库根。`ielts/雅思秘籍/.charts/` 是书内工作目录，勿混。

---

## 一、出图规范（硬性）

### 1.0 文字逐字照抄
标题、图例、轴标签、表头、数据逐字沿用原图，不改大小写、标点、连字符，不加说明词。放大原图核对，别凭记忆。

### 1.0a 标题只居中于绘图区
图例在右侧时，标题只居中于绘图区那一列，不压到「图+图例」总宽：把标题放进 `grid` 第一列（与 `lq.diagram(width: …)` 同列），不对整页 `align(center)`。

```typst
#align(center, grid(
  columns: (cw, auto), column-gutter: 4mm, row-gutter: 1.6mm,
  grid.cell(align: center, text(weight: "bold")[...]), [],
  grid.cell(align: top, chart), grid.cell(align: left + horizon, legend-stack),
))
```

### 1.0b 竖排图例左对齐、垂直居中
色块/线样与文字起点落在同一 x：用 `measure()` 量最长标签作固定列宽，两列都 `align: (left + horizon, left + horizon)`。别用 `grid(columns: (auto, auto))` 或 `align: horizon`（文字宽度会让整行漂移）。右侧图例格用 `align: left + horizon` 与绘图区垂直居中；行距用 `stack(dir: ttb, spacing: …)`。仅原图居中的图例破例。

### 1.1 画幅与五条硬指标
优先 2.5:1（151mm ⇒ 60.4mm），高度按内容收。内容略宽时给页面加 `#pad(left: 6mm, right: 6mm, top: 1mm, bottom: 1mm)`；插图不写 `width:`。

| # | 要求 | 做法 |
|---|---|---|
| 1 | 无衬线 10pt | `#set text(font: ("Noto Sans", "Noto Sans SC"), size: 10pt)`，必须写进渲染探针 |
| 2 | 标题加粗 | `#text(size: 10pt, weight: "bold")[...]` |
| 3 | 背景透明 | 页面 `fill: none`，不铺白底 |
| 4 | 裁净四周空白 | 按内容 bbox 收画布，四边留 1.5–2mm 均匀边距 |
| 5 | 灰阶三档 | 白 / 黑 / 30% 灰（`#b3b3b3`）；>3 类用 hatch 或线型/标记 |

### 1.1b 裁净多余空白
用渲染后的像素 bbox 把页面高度收到「内容底 + 顶部边距」，上下留白相等；SVG `viewBox` 随 page 变。宁可高度跟内容走，也不为凑 2.5:1 留整条页底空白。别裁掉文字/刻度/图例，bbox 用密度阈值算（不用 `getbbox()`，会被噪点拉大）。

### 1.2 位图 → SVG
- 全部文字换 `Noto Sans`（含原图衬线标注），逐字照抄，保留原有字重关系；透明底。
- **不逐像素描摹扫描件**：先辨认对象，再用规整直线、圆弧、圆和统一线宽重绘，忽略扫描毛边、断裂、噪点；重复对象用同一造型。参考 `.charts/waste_redraw.py`。
- 线稿与文字分开：先擦原文字、只描线稿，再用 SVG `<text>` 放回文字；别整图直接 vtracer（字会糊成块）。vtracer 1.0.0 已装在 `~/work/common/.venv`。
- 图标/符号/引线可小幅移动给文字让位，但不改含义、连接关系或文字。
- lilaq 重绘一律直出黑白/灰阶 SVG：`typst compile --root . <图名>_渲染.typ images/<图名>.svg`，书里 `image("../images/<图名>.svg")`；线条只用黑白灰，靠线型与灰阶区分，文字导出后转路径。

---

## 二、审美偏好

- 横版优先：纵向堆叠的两栏改左右并排（`grid(columns: (1fr, 1fr))`），成品多在 2:1 ~ 3.5:1。
- 压扁纵向：柱图高度常用 2.5–3.5cm。
- 留白有呼吸感：两栏 `column-gutter` 常 3–4.6em（绘图区间隙 170–600px）；图+表并排可到 14mm。
- 两栏标题齐平：单元格 `align: top`，主体需下移时在标题后插 `#v(...)`，绝不用 `align: horizon`。
- 纯白填充配 0.6–0.9pt 深色描边，否则透明底上看不见。
- 数据系列只用白、黑、30% 灰（`#b3b3b3`）；超过 3 类用 hatch 或线型/标记。网格线、轴线、边框等辅助线不在此限。
- 数据写成一维/二维数组并加注释，方便校准：`#let house-16 = (510, 301, 431, 282)`。
- 图例：多面板共用放底部横排（`grid(columns: (1fr,)*N, align: center)`）；单面板或空间紧用 `stack(dir: ttb)`。不用 lilaq 内置 legend，会压数据。

---

## 三、核心工作流

### 3.1 探针模式（强制：先探针，后替换）
**不自己替换原图。** 重绘稿先做成探针插在原图正上方，用户明确说「可以替换」后才覆盖成品 SVG；提前覆盖过一次，恢复要靠 `git show HEAD:<path>`。

1. 从原图逐像素量取数据点。
2. 重绘稿写成可复用模块 `appendix/probes/<图名>.typ`，导出 `#let probe-figure() = figure(...)`，参数 `kind: image`、`numbering: none`、`outlined: false`、`supplement: [探针]`——不占图号、不进目录。标题写在 figure 内部。
3. `appendix/小作文真题库.typ` 顶部 import，在原图 `#figure(...)` 正上方写一行 `#probe-<图名>()` 并注释「确认后替换并删掉本段与 import」。
4. **按整书规则验证**：复制 `main.typ` 到 `preview/main.typ`，只留 `#include appendix/小作文真题库.typ`，路径改成 `/` 开头根相对形式。保留主题、`#show figure`、页眉页脚、目录、页码，34 页约 7 秒。
   - 快（看数据版式）：`appendix/probes/<图名>_对照.typ`，上探针下原图，`--ppi 300` 一两秒出图。
   - 慢（看书里位置）：最小 harness `appendix/probes/chapter_check.typ`（套 `bookly` + 同样配置，再 `#include "/appendix/小作文真题库.typ"`）；只编 `小作文真题库.typ` 会失败（theme 为 none）。它缺 `#show figure: set text(...)`，不能替代整书验证。
   - 两种都要 `--root .` + `/` 开头路径，否则报 `would escape the project root`。
5. 用户点头后：导出 SVG 覆盖 `images/<图名>.svg`，书里改 `.svg` 并删 `width:`，删探针调用与 import；无 `lq.` 调用时移除 `lilaq` import。**不要主动问「要不要替换」**，探针挂着就是挂着。

一个源文件、两个入口：探针模块把图正文抽成 `#let chart-block = [...]`，`probes/<图名>_渲染.typ` 只 import 它并设 `page(width: 151mm, height: auto, margin: (x: 2mm, y: 2mm), fill: none)` + `#set text(...)` + `#chart-block`，再直出 SVG。两边不会走样。

别留同名旧源文件：`scrape/figures/` 里若有同名的旧 `.typ`，改成一行「已废弃」，免得拿错。

探针模块两坑：`orly` 主题会把 `table` 表头染成黑底白字，需在 table 里写 `fill: none`、表头 `#text(weight: "bold", fill: ink)[...]`；表头加粗后宽 6–8%，列宽按**粗体** `measure()`（10pt Noto Sans：`Country` 40.2pt、`Life expectancy` 77.7pt、`Change from` 64.4pt、`Indonesia` 49.4pt）。

### 3.2 从原图量取数据
先建坐标映射，再逐柱取顶。找网格线：要求整行大部分 x 落在灰阶区间，如 `210 < gray(x, y) < 245` 且占比 > 0.6；用 0 与最大值对应的行定比例尺。

坑：柱顶检测要排除网格灰（`alpha>150` 且 `abs(gray-211)>12`，或从基线向上扫到连续 3–4 行空白）；透明区 RGB 可能为 0，用 `alpha>200` 筛真像素；折线相邻线污染用 ±8px 聚簇；细边框 α 偏低，用 `alpha>150 且 gray<190`；网格线不全时按间距外推。

### 3.3 渲染与裁切（SVG）
成品一律 `.typ` 直出 SVG：`typst compile --root . scrape/figures/t1_xxx.typ 雅思秘籍/images/xxx.svg`（或探针渲染入口）。导出时文字转路径，`viewBox` 就是 page 尺寸。

裁切靠收页面高度，不做后期裁图：渲染 PNG，用 `gray < 250` 找像素 bbox（透明底先铺白底），设 `height = 内容底 + 顶部边距`（约 1.5–2mm），再重导 SVG。删掉旧的 `--ppi 400` / bleed 裁切（SVG 无 ppi）。要精确比例，按**收边后**的内容比例反推图表高度。SVG 放大不糊、文字转路径；全书插图统一去掉 `width:`，印出来满版 151mm。

---

## 四、lilaq 技法

### 4.1 模式
`{}` 代码模式（不写 `#`），`[]` 内容模式（写 `#`）。figure 第一个位置参数直接写 `[ ... ]` 全程 markup 最省心。

### 4.2 轴与刻度
- 轴默认 `mirror: auto`，会在右/上多画一套刻度。只留左 y + 底 x 时各轴显式 `mirror: none`。
- tick 描边默认继承 spine，`stroke: none` 会把刻度一起干掉；要么给 tick 显式 stroke，要么用 `lq.place()` 手绘（但别手绘刻度，见下）。
- **刻度文字直接用 `xaxis/yaxis: (ticks: ...)`，别用 `lq.place` 手画**：lilaq 会给 tick 套自己的默认字体，用户在 tick 里写 `text(font: ...)` 通常无效，已接受；独立编译时刻度可能是衬线，插进书里会被 `#show figure` 接管。手绘刻度曾踩 `lq.place` 无 `dx/dy`、box 高度裁短线、年份标签要额外下边距等一串坑。
- 加 `%` 后缀直接传元组：`yaxis: (ticks: range(0, 601, step: 100).map(v => (v, [#v%])), ...)`。

### 4.3 分组柱
`width`、`offset` 都是数据坐标单位：组内间距 = `2·offset − width`；组总宽 = `2·offset + width`；组间间距 = `1 − 组总宽`。套公式算一次到位，改柱宽时 offset 一起改，否则重叠。例：`lq.bar(range(4), a, width: 0.30, offset: -0.17, ...)` 与 `+0.17`。

### 4.4 截断 y 轴
只设 `ylim: (200, 700)` 不够，柱仍从 0 画起被裁；每根柱都要传 `base: 200`。

### 4.5 不用 `lq.bar` 的 `label:`
`label:` 会让 lilaq 按图例条目处理并画错柱高（实测 60.1 画成 50），且肉眼难看出。一律去掉 `label:`，自绘图例。

### 4.6 饼图
lilaq 无饼图类型，用 `polygon` 手绘：圆心 + 逐度逼近的弧上点（`R + R*calc.sin(a), R - R*calc.cos(a)`）。标签定位用 `context` + `measure(lab).width` 再 `place(top + left, dx:, dy:)`；直接 `place(dx:, dy:)` 以内容框中心为原点会跑偏。

### 4.7 常用参数速查

| 需求 | 写法 |
|---|---|
| 线型 | `stroke: 2.2pt + luma(137)`；虚线 `(thickness: 2.2pt, paint: black, dash: (7pt, 4pt))`；点线 `dash: "dotted"` |
| 去标记 / 网格 | `mark: none`；`grid: (stroke: 0.5pt + luma(210))` |
| 尺寸 / 留白 | `width: 7cm, height: 3.5cm`；`margin: (left: 6%, right: 2%, top: 3%, bottom: 0%)` |
| 只要横网格 | `grid: none` + `lq.hlines(..range(...), stroke: 0.5pt + luma(220), min: xmin, max: xmax)`（`grid:` 会按 x 刻度画竖线） |
| 单轴隐藏网格 | `#show: lq.cond-set(lq.grid.with(kind: "x"), stroke: none)`，**必须放顶层**，塞进 `#let f = {...}` 不生效 |
| 轴两侧都不要 | `mirror: none` |

### 4.8 线贴轴边界被裁细
`lq.plot` 默认 `clip: true`，线落在 y 上限或 x 边界时线宽和端点标记被裁一半。优先传 `clip: false`（不改轴范围），或给 ylim 留余量（会改刻度）。

### 4.9 图例与多面板
- 自建 `grid`/`stack` 图例，不用内置 `legend:`。
- 多面板对齐用 `grid(columns: ..., align: (top, top))`；`align: (top, horizon)` 会让标题跑偏。
- 标题要跨栏就提到 `grid` 外 `align(center, text(weight: "bold"))`，栏内 `title:` 窄了会折行。
- 表格列宽用 `measure()`：10pt Noto Sans 下 `Life expectancy` 72.1pt、`Change from` 61.5pt、`Indonesia` 46.6pt；列宽 = 最宽单元 + 2×inset。
- 页面宽度要留够：`#set page(width: Wmm)` 小于内容时 Typst 不报错，直接无声裁掉最右列；加 `margin: (x: 2.5mm, y: 2mm)` 兜住描边。

---

## 五、填充与图案

### 5.0 位图「裁切重拼」（仅不重画时）
不重画又要保真字形时，用 `PIL` 按内容带切标题/图/每行图例，图例切紧后按统一 x 粘贴左对齐，在右栏 `paste` 成竖排，饼图等比缩小腾宽；最后按 bbox 裁净留 1.5–2mm 透明边。

坑：同组行距小（~10px）、组间大（~46px）；按饼的 alpha 上下边界算中心放图例（引线标注会让外框偏高，常需再下移 ~30px）；先切出各条目 RGBA 小图再排版，别在整图上反复擦写；`getbbox()` 会切掉 `P` 的首字母，按列扫非透明像素找起点；浅色色块缺边框时内描 2px；grid 相对宽度下 `column-gutter` 会被压成 0，改用三列 `(0.9em, 1em, auto)` 中间放空盒；切块前扫 `alpha>0` 的左右边界，别切掉引线标注。

`convert` 白底转透明：`convert x.png -transparent white -alpha on`。

### 5.1 tiling 图案
`fill` 接受 `tiling` 做斜线/点阵，**tiling 内必须自己铺白色底层**，否则图案间隙透明：

```typst
#let hatch-h(gap: 3.6pt, w: 0.9pt) = tiling(size: (8pt, gap), {
  place(rect(width: 100%, height: 100%, fill: white, stroke: none))
  place(line(start: (0%, 100%), end: (100%, 100%), stroke: w + black))
})
```
白底会让柱子不透明；要全透明底就去掉底层。复刻原图纹样看**图例色块**而非柱身（柱身太窄看不清横竖线）。

---

## 六、纯表格截图（遗留位图做法）
新图优先 Typst 直出 SVG；只有不必重绘又要保真字形时才切拼 PNG。用 `convert src.png -crop WxH+X+Y +repage`、`-trim`、`-background white -gravity center -extent`、`+append` 横拼 / `-append` 纵拼，中间插空白块控间距。切子标题窗口开大会带入相邻元素，按逐行暗像素数定边界。白底转透明见 §5.0。

---

## 七、验收清单
- [ ] 用户已明确说「替换」（探针阶段不许换成品，见 §3.1）
- [ ] SVG 透明底、无整块白底矩形；遗留 PNG 四角 `alpha == 0`
- [ ] 四边留白均匀 1.5–2mm；SVG `viewBox` 已随 page 收边
- [ ] 书里 `image(...)` 指向 `.svg` 且无多余 `width:`
- [ ] 标题无衬线 10pt（与同字号参考渲染比字形高度）
- [ ] 数据点像素回测误差 ≤ 0.8 数据单位
- [ ] 多面板：标题同行、主体中心对齐（差 ≤ 2px）
- [ ] 表格无双线（行高容得下 10pt 文字，约 28px）
- [ ] 书中 `#figure(` 与 `)<label>` 数量一致
- [ ] 已删探针代码块；无 `lq.` 调用则移除 `lilaq` import

---

## 八、已知陷阱速查

| 现象 | 原因 | 对策 |
|---|---|---|
| 字体变衬线 | 探针漏 `#set text(font: ...)` | 补上并放大标题验证 |
| 柱高错 | 用了 `lq.bar(label: ...)` | 删 `label:`，自绘图例 |
| 柱底被裁 | 只改 `ylim` 没改 `base` | `lq.bar(base: ymin)` |
| 表格双线 | 行高 < 文字行高 | 加大 `inset` 的 y，别改 stroke |
| 柱顶测成网格线 | 未排除网格灰 | `alpha>150` 且 `abs(gray-211)>12` |
| 透明区当深色 | 只读 RGB 未读 alpha | `alpha>200` 筛真像素 |
| 裁后尺寸忽大忽小 | `getbbox()` 被噪点拉大 | 用内容密度阈值 |
| 两栏标题错位 | 用了 `align: horizon` | 改 `align: top`，主体下沉用 `#v()` |
| 图例压数据 | lilaq 内置 legend | 自建 `grid`/`stack` |
| 拼接图标题重复 | 裁剪窗口带入相邻元素 | 按内容带精确切边界 |
| 表头黑底白字 | `orly` 主题 `show table.cell.where(y: 0)` | table 写 `fill: none`，表头 text 显式 `fill: ink` |
| 表头折行/出界 | 列宽按常规字重算 | 按粗体 `measure()`（宽 6–8%） |
| 右列被无声裁掉 | `page(width:)` 小于内容宽 | 加 `margin: (x: 2.5mm)` 或先 `measure()` |
| 探针顶偏图号 | 探针用了默认 figure 编号 | `numbering: none` + `outlined: false` |
| 编译几十分钟 | 用整书验证探针 | 单独编 `probes/<图名>_对照.typ` |
| `would escape the project root` | 子目录编译 + `../` 路径 | `--root .` + `/` 开头根相对路径 |
| 白柱在透明底上消失 | 没描边 | 白柱配 0.5pt 深灰描边 |
| 右/上多一套刻度 | 轴默认 `mirror: auto` | 各轴显式 `mirror: none` |
| 查不准字体 | 用了 `fc-list` | 用 `typst fonts` |
| 独立编译与书里字形不同 | 书里 `#show figure: set text(...)` 接管 | 以书里呈现为准 |
| 轴刻度字体改不动 | lilaq 内部重设 tick 字体 | 不管它，正常用 `ticks:` |
| 图例色块与文字叠 | 外层 `grid` 的 auto/1fr 压扁图例 | 列宽用 `measure()`，别写死或 1fr |
| 图表里 `grid` 列宽乱 | lilaq 把 diagram 内 `grid` 换成数据区网格 | 多列排版放在 `lq.diagram` 外 |
| 刻度显示 `90 + "%"` | 标签写成表达式被当文本 | 用内容块 `(v, text(size: 10pt, [#v%]))` |
| 刻度短线看不见 | 手绘刻度 box 高度不够 | 别手绘刻度 |
| 裁后左右贴边、y 标签像被切 | `scale()` 没开 `reflow`，按未缩放尺寸居中 | `scale(s * 100%, origin: top + left, reflow: true, chart-block)` 或加 `pad(left: ...)` |
| 线/标记是默认蓝橙红 | 只写 `stroke`/`mark-color`，没给 `lq.plot` 传 `color:` | `lq.plot(xs, ys, color: 灰阶, stroke: 粗细, mark: "d"/"s"/"^", mark-size: ...)`；`mark` 收形状字符串，不是 `lq.mark.diamond()` |

---

## 九、成品与在途

### 9.0 已替换进书的成品（尺寸 / 比例 / 要点）

| 图 | 尺寸 | 比例 | 要点 |
|---|---|---|---|
| 澳洲五行业就业占比 | 3552×1706 | 2.08 | 五折线，灰阶+虚线 |
| 澳洲四行业就业占比 | 151mm | 2.50 | 图例右置竖排左对齐；SVG `images/澳洲四行业就业占比.svg`（`appendix/probes/澳洲四行业就业占比.typ` + `_渲染.typ`） |
| 海平面上升损失与人口 | 3565×1420 | 2.51 | 柱+饼+共享图例 |
| 澳洲医生性别与出生地 | 4036×1827 | 2.21 | 表+双柱（上下） |
| 东亚四国游客与旅游收入 | 4046×1183 | 3.42 | 表+折线，图例底横排 |
| 英国城乡昼夜噪音影响 | 4588×1445 | 3.18 | 位图切块重拼，图例移右栏竖排居中 |
| 历史遗址两期变迁 | 1652×1686 | 0.98 | 位图文字重排（Arial 30/22/13px），线稿 2× 放大；`.charts/hist_relayout.py` |
| 澳洲四城住房周租金 | 4151×1403 | 2.96 | 双面板分组柱，2016/2017 灰阶 |
| 三航司非洲航线票价 | 4106×1351 | 3.04 | 双面板三系列，y 轴截断自 200 |
| 美加国际学生人数 | 1522×345 | 4.41 | ImageMagick 切拼（纯表格） |
| 四国预期寿命 | 3518×1539 | 2.29 | 柱+表左右并排，标题通栏，Korea 白+描边 |
| 新西兰各年龄段休闲活动时间 | 3490×1872 | 1.86 | 两系列分组柱（补回 Music），Reading 深灰/Music 浅灰+描边 |
| 现场体育赛事观众占比 | 3530×1412 | 2.50 | 三系列分组柱，图例右置，柱 0.5pt 描边（#d9d9d9/#7f7f7f/#000） |
| 澳洲各年龄段自有住房占比 | 3452×1383 | 2.50 | y 轴自 40%，图例右置，四系列黑/浅灰/点阵/交叉点阵 |
| 工程公司毕业生学历 | 3019×1021 | 2.96 | 双饼+右栏三组图例（每组两行左对齐），色块统一 57×57 2px #7a7a7a 边 |
| 美国网络搜索量 | 3498×2261 | 1.55 | 表+折线上下；折线 2:1、图例右置、日期 -45°；SVG `images/美国网络搜索量.svg` |
| 英国四机场乘客出行目的 | 3492×890 | 3.92 | SVG `images/英国四机场乘客出行目的.svg`（`scrape/figures/t1_英国四机场乘客出行目的.typ`）：四饼左、图例右竖排居中 |
| 三国房价走势 | 2325×935 | 2.49 | 三折线+菱形/方块/三角，图例右置，线过标记中点 |
| 各地区两性工作时间 | 2246×659 | 3.41 | 两表改左右并排（栏距 10mm），列宽 measure 定 |
| 四组人群家务时间 | 151mm | 2.50 | 四系列分组柱，图例右置，`ylabel:` 竖排；SVG `images/四组人群家务时间.svg` |
| 英国三地区汽车数量 | 2351×939 | 2.50 | 三折线重绘，图例右置，y 轴千分位；SVG `images/英国三地区汽车数量.svg` |
| 四国医疗支出 | 151mm | 2.50 | 四线重绘，图例右置，Italy 浅灰 #808080 加宽虚线；SVG `images/四国医疗支出.svg` |
| 英格兰住房产权变化 | 151mm | 2.50 | 两系列分组柱，图例右置；SVG `images/英格兰住房产权变化.svg` |
| 十国电力生产与消费 | 151mm | 1.50 | 横条图（生产上/消费下），图例右置，条末标数值，Typst grid+rect 逐行对齐，9pt |
| 美国各年龄独居比例 | 151mm | 2.50 | 五系列分组柱，按原图纹样，图例右置；SVG `images/美国各年龄独居比例.svg` |
| 家庭每周支出构成 | 151mm | 1.53 | 横条图（1968 黑/2018 浅灰），同类紧贴加粗，图例入绘图区 |
| 两城建房数量变化 | 151mm | 2.22 | 分组柱（Derby 黑 / Nottingham 白底描边），图例右置 |
| 五城市咖啡茶消费习惯 | 151mm | 2.42 | 三系列分组柱（黑/交叉网格/灰），图例右侧三行 |
| 各国奥运奖牌数量 | 151mm | 2.34 | 灰阶堆积横条，图例右侧，12 国顺序照抄 |
| 煤矿场地改建前后 | 151mm | 3.35 | 双地图并排，按 §1.2 语义重绘，标题 10pt 粗体、标签 8pt；SVG `images/煤矿场地改建前后.svg`（`.charts/mine_redraw.py`） |
| 学生宿舍两期平面 | 151×80mm | 1.89 | 语义重绘，量取墙段门洞，逐字抄录（含 `Livingroom`、`Entance`）；`images/学生宿舍两期平面.svg`（`scrape/figures/t1_学生宿舍两期平面.typ`） |
| 公园今昔布局变化 | 151×60.45mm | 2.50 | 上下改并排，语义重绘+水景 vtracer 描摹（映射 #111/#b3b3b3/#fff），标题 10.5pt 粗体、标签 7–9pt；`images/公园今昔布局变化.svg` |
| 学校场地改建规划 | 151×60mm | 2.52 | 按原 PNG 量测重画（不用 vtrace），统一线宽 0.8pt，自绘 69 棵树+罗盘，标题 9pt、标签 7.5–8pt，仅 #111/#b3b3b3、白底透明；`images/学校场地改建规划.svg` |
| 医院道路通达变化 | 128.5×57.6mm | 2.23 | 两期并排、标题居中，统一 0.5pt，路口全画通，环岛四/五口，Bus station 双引道平行线；`images/医院道路通达变化.svg`（`.charts/hosp_vt/geo10.py`） |
| 机场改扩建布局 | 151×154mm | 0.98 | 去标题下空白，全部文字 9pt，出发/到达门照原图重画，AFTER 双列图例，线宽加粗一档；`images/机场改扩建布局.svg`（`scrape/figures/t1_机场改扩建布局.typ`） |
| 港口今昔布局变化 | 175×73.17mm | 2.39 | 2026-12-29 重做：原图道路/路径拓扑不变，主路加宽，全部 8pt，沙滩文字入海面，罗盘右移，Cafés & shops 两行+0.3pt 细框，Road 移路下，沙点均匀满铺，无白晕；灰/黑双层 vtracer（speckle=6、simplify=0.8，填充全透明（仅文字白晕），349 KB）；`images/港口今昔布局变化.svg`（`scrape/figures/t1_港口今昔布局变化.typ` + `.charts/port_vt/gen_port_v5.py`） |
| 农场今昔布局变化 | 151×65.90mm | 2.29 | 2026-12-28 重做：1950/Today 并排，双层 vtracer + 擦字重排 Noto Sans 8pt（标题 9pt 粗体），标注框放大、菱形和平行四边形退到道路两侧留白隙；`images/农场今昔布局变化.svg`（`.charts/farm_vt/clean_farm.py`+`gen_farm.py`；vtrace 经 `trace_opt.py` 简化，1950 Track 改用均匀点阵，填充全透明（仅文字白晕），459 KB） |

**地图章 7 张**（2026-12-24）与两间厨房、生活垃圾发电均已用 SVG：地图章统一公共助手 `scrape/figures/maplib.typ`，`typst compile --root . ielts/scrape/figures/t1_<图名>.typ ielts/雅思秘籍/images/<图名>.svg` 直出，文字转路径、无位图，只用 `#111111` / `#ffffff` / `#b3b3b3`。

**全部 lilaq / Typst 源码重绘的图已改用 SVG 入书（2026-12-15）**，直接 `typst compile --root . <源文件> images/<图名>.svg`，书里 `image("../images/<图名>.svg")`。已切换 24 张：

| 图 | 源码 | 导出入口 |
|---|---|---|
| 新西兰各年龄段休闲活动时间 | `appendix/probes/新西兰各年龄段休闲活动时间.typ` | `_渲染.typ` |
| 四国预期寿命 | `appendix/probes/四国预期寿命.typ` | `_渲染.typ` |
| 澳洲四行业就业占比 | `appendix/probes/澳洲四行业就业占比.typ` | `_渲染.typ` |
| 四国电力来源 | `scrape/figures/t1_四国电力来源.typ` | 直接编译（polygon 饼图） |
| 现场体育赛事观众占比 | `appendix/probes/现场体育赛事观众占比.typ` | `_渲染.typ` |
| 澳洲各年龄段自有住房占比 | `appendix/probes/澳洲各年龄段自有住房占比.typ` | `_渲染.typ` |
| 美国网络搜索量 | `appendix/probes/美国网络搜索量.typ` | `_渲染.typ` |
| 英国四机场乘客出行目的 | `scrape/figures/t1_英国四机场乘客出行目的.typ` | 直接编译（polygon 饼图） |
| 三国房价走势 | `appendix/probes/三国房价走势.typ` | `_渲染.typ` |
| 公私交通使用占比 | `scrape/figures/t1_公私交通使用占比.typ` | 直接编译 |
| 五国病床数与手术等候 | `scrape/figures/t1_五国病床数与手术等候.typ` | 直接编译 |
| 英格兰住房产权变化 | `appendix/probes/英格兰住房产权变化.typ` | `_渲染.typ` |
| 十国电力生产与消费 | `appendix/probes/十国电力生产与消费.typ` | `_渲染.typ` |
| 美国各年龄独居比例 | `appendix/probes/美国各年龄独居比例.typ` | `_渲染.typ` |
| 家庭每周支出构成 | `appendix/probes/家庭每周支出构成.typ` | `_渲染.typ` |
| 两城建房数量变化 | `appendix/probes/两城建房数量变化.typ` | `_渲染.typ` |
| 五城市咖啡茶消费习惯 | `appendix/probes/五城市咖啡茶消费习惯.typ` | `_渲染.typ` |
| 各国奥运奖牌数量 | `appendix/probes/各国奥运奖牌数量.typ` | `_渲染.typ` |
| 全球用水与两国消耗 | `scrape/figures/t1_全球用水与两国消耗.typ` | 直接编译 |
| 澳洲观影调查 | `scrape/figures/t1_澳洲观影调查.typ` | 直接编译 |
| 三城市气温与日照 | `scrape/figures/t1_三城市气温与日照.typ` | 直接编译 |
| 人类学毕业生去向与薪资 | `scrape/figures/t1_人类学毕业生去向与薪资.typ` | 直接编译（polygon 饼图） |
| 某国出口额与类别变化 | `scrape/figures/t1_某国出口额与类别变化.typ` | 直接编译 |
| 小镇图书馆使用情况 | `scrape/figures/t1_小镇图书馆使用情况.typ` | 直接编译 |

（`scrape/`、`appendix/probes/` 被 gitignore，只在本地；SVG 在 `images/` 下入库。）

### 9.1 探针待确认（不主动替换）
（无）

柱状图章 7 张（英格兰住房产权变化、十国电力生产与消费、美国各年龄独居比例、家庭每周支出构成、两城建房数量变化、五城市咖啡茶消费习惯、各国奥运奖牌数量）已逐张复核通过，由 `_渲染.typ` 重导 SVG 入书。

### 9.2 还没重绘的（按值得重画排序）
判据：原图纵向堆叠、或排进书里 <7pt 才值得重画；地图/流程图/纯表格不在其列。

| 优先 | 图 | 现状 | 打算 |
|---|---|---|---|
| 高 | 澳洲农贸市场布局 | 4425×3742 上下两幅地图 | 左右并排（保留位图） |
| 高 | 五国病床数与手术等候 | 已是 lilaq，三图挤一行 | 复查字号 |
| 中 | 七国大城市与其余城市人口 | 分组柱，图例压数据 | 重画 |
| 中 | 四国电力来源 | 已是重绘饼图 | — |
