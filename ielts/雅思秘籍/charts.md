# 图表重绘手册（charts.md）

本文件记录《雅思秘籍》附录图表重绘的**规范、技法与踩过的坑**。目标场景：把真题截图里的旧图（通常是上下堆叠、字小、四周有大片空白）重画成排进书里的干净横版图。

> **全书插图正在从 PNG 逐步换成 SVG**（用户 2026-12-16 明确目标）。新画的图一律直接导出 SVG；改旧图时顺手把书里的 `image("...png")` 改成 `.svg` 并删掉 `width:`。以下规范里的成品输出以 SVG 为准，标注「遗留 PNG」的条款只适用于还没换的旧图。

---

## 〇、环境

| 用途 | 命令 |
|---|---|
| Python（有 numpy / cv2 / Pillow，系统 python3 没有） | `~/work/common/.venv/bin/python` |
| Typst | `typst`（0.15.1，`~/.local/bin`） |
| lilaq 官方文档（API 拿不准时查这里，比翻包源码快） | https://lilaq.org/docs/category/reference |

**字体**：`Noto Sans` 和 `Noto Sans SC` 本机都有，带真粗体，规范写法照旧：

```typst
#set text(font: ("Noto Sans", "Noto Sans SC"), size: 10pt, lang: "en")
```

- **查字体用 `typst fonts | grep -i noto`，不要用 `fc-list`**：`fc-list` 只反映 fontconfig，Typst 走自己那套（也含 Windows 字体目录）。我曾因 `fc-list` 没列 `Noto Sans` 就断言"没装"，还把文档字体全改成 DejaVu，纯属误判。
- **书里的字体会被 `main.typ` 的 `#show figure: set text(font: ("Noto Sans", ...))` 接管**：`main.typ:61` 这条规则会让所有 `figure` 内容用 Noto Sans。所以探针/图上看到的字体，要按"书里"来判断，别只看独立编译的对照页。
- 在 figure 内容块内部再 `set text(...)` 是生效的（bookly + orly 下实测三种写法都正常），但**没必要**——除非要和书里不同的字体。

**版心实测**：`bookly` + `orly`、A4、`open-right: false`。用第 241 页那张老图反推：`width: 80%` 时墨迹宽 12.01cm ⇒ 可用宽度 **≈ 15.0cm**（编号列表项的缩进已扣掉）。正文无编号处可到 18.4cm，但真题库里的图都在列表项内，**150mm 是上限**。

所以给真题库画图时把画布宽设为 **151mm**（标题一行放得下），插入时不写 `width:`，让它 100% 输出——这样 10pt 就是纸上真 10pt。若沿用 `width: 82%` 之类，图会被缩到 12.5cm，10pt 实际只剩 8.3pt。


**临时文件一律放仓库根的 `.charts/`**（用户 2026-12-16 明确要求；该目录已加入根 `.gitignore`，不入库）：

- 中间预览、裁切对照、自动裁边脚本、一次性的测量 PNG 等都丢进 `.charts/`（可以在里面再建子目录，如 `.charts/xxx_sweep/`）。
- **收尾时必须清理**：做完一张图/一批图就删掉自己产生的临时文件，别把 `.charts/` 留下一堆 PNG/脚本。clean up 是任务的一部分，参考用户那句「clean up your tmp files」。
- 别把临时文件写进 `images/`、`appendix/probes/` 或仓库根当垃圾；`ielts/雅思秘籍/.charts/` 是书内既有的工作目录，不要跟根 `/.charts/` 混。

---

## 一、出图规范（硬性要求）

### 1.0 文字：逐字照抄原图

- **标题、图例项、坐标轴文字、表头、每一格数据，一律逐字沿用原图**——不改写、不改大小写、不改标点、不添加任何说明性词语（如给孩子图补 "by age group"）。
- 原图的书写习惯也照抄：`Home Ownership in Australia (1981-2011)` 里用半角连字符 `1981-2011`，就不要改成 en dash `1981–2011`；`Ownership` 的大写 O 也保留。
- 核对方法：把原图标题/图例裁出来放大看一眼，别凭记忆写。

### 1.0a 标题居中于绘图区（不含右侧图例）

**图例在右侧时，图标题只压在绘图区上方居中，不要压到整个 图+图例 的总宽**（用户 2026-12-16 明确要求）：标题的居中列 = 绘图区那一列（也就是 `lq.diagram(width: …)` 的宽度），不是图表页面的 151mm / 整块外框。做法：把标题或 `stack(dir: ttb)` 放进 `grid` 的第一列，与 chart 同列；不要用 `align(center)` 直接居中于整页。

```typst
#align(center, grid(
  columns: (cw, auto),          // cw = diagram width
  column-gutter: 4mm,
  row-gutter: 1.6mm,
  grid.cell(align: center, text(weight: "bold")[...]),  // title，仅占第一列
  [],
  grid.cell(align: top, chart),
  grid.cell(align: left + horizon, legend-stack),
))
```

### 1.0b 图例成栏时默认左对齐

**竖排 / 成列的图例，一律默认左对齐**（用户明确要求）：每条「色块或线样 + 文字」的文字起点必须落在同一 x 上。不要依赖 `grid(columns: (auto, auto))` 或 `align: horizon`——auto 列会随每条文字宽度变化，让整行跟着居中漂移。做法：用 `measure()` 量出最长标签宽度作固定列宽，线样列也定宽，`align: (left + horizon, left + horizon)`：

```typst
#let longest = series.map(s => measure(text(size: 9pt)[#s.name]).width).reduce(calc.max)
grid(
  columns: (swatch-w, longest),
  column-gutter: 5mm,
  align: (left + horizon, left + horizon),
  sample(s), [#s.name],
)
```

只有原图本身是居中排的图例才破例居中，且要在注释里写明理由。

**右侧图例要垂直居中对齐绘图区**（用户 2026-12-16 明确要求）：`grid` 的图例那一格 `align: left + horizon`（或 `left + horizon` 的 `grid.cell`），让整列图例的垂直中心落在 chart 的垂直中心。不要用 `align: left + top`（图例挤在顶部）。图例行距用 `stack(dir: ttb, spacing: …)` 控制，`column-gutter` 是 chart 与图例之间的横向间距。

### 1.1 画幅：优先 2.5:1

真题库里的图**优先做成 2.5:1**（宽 151mm ⇒ 高 60.4mm）。用户明确偏好这个比例。裁掉空白后以实际内容比例为准（见 §1.1b），别为了凑比例在页底留空。

- 渲染入口页面：`#set page(width: 151mm, height: 60.4mm, margin: 0mm, fill: none)`（高度最后按内容 bbox 收，见 §1.1b）；
- 图内容比 151mm 略宽时（y 轴标签会伸出绘图区），给页面加 `#pad(left: 6mm, right: 6mm, top: 1mm, bottom: 1mm)` 再居中，否则左侧刻度会被页面边界裁掉；
- 图正文排好后可 `scale()` 整体缩放进"画布 − 2mm"的框里；比例 100% 由画布决定，不受图内标题/图例行高影响；
- **插图时不要写 `width:`**：留 `width: 80%` / `86%` / `110%` / `120%` 会把图缩到 12cm 或撑出版心被裁。替换图时一定顺手删掉旧的 `width`。SVG 直接编出来的，检查 `viewBox` 宽度 ≈ 428pt（151mm）；旧 PNG 可用 `pdfimages -list` 核对实际打印宽度（应该在 15.2–15.3cm）。

所有交付的图（SVG 优先，遗留 PNG 同标准）必须同时满足五条：

| # | 规范 | 做法 |
|---|---|---|
| 1 | **无衬线字体，10pt** | `#set text(font: ("Noto Sans", "Noto Sans SC"), size: 10pt)` |
| 2 | **标题加粗** | `#text(size: 10pt, weight: "bold")[...]` |
| 3 | **背景透明** | 页面 `fill: none`；不得铺白色底 |
| 4 | **裁掉四周空白** | 渲染后按内容 bbox 收画布，四周留约 1.5–2mm 均匀边距（见 §1.1b） |
| 5 | **灰阶只用三档** | 白 / 黑 / 30% 灰（`#b3b3b3`）；类别 >3 用 hatch 或灰阶+hatch 混搭（见 §二） |

字体声明**必须写进渲染探针**。Typst 默认是衬线体，漏写这一行会静默回退，成图与书内其他图格格不入——这是本会话犯过的错，且靠肉眼在小图上看不出来，必须放大标题看字形有没有衬线脚。

### 1.1b 成品四边空白要裁净（含 SVG）

**成品图的上下左右不许留多余空白**（用户 2026-12-16 明确要求）：出图后按内容 bbox 量出实际内容边界，把页面/画布收到内容尺寸，只留均匀的小边距（约 1.5–2mm）。不要留整块页底空白。

- Typst 渲染入口：测量页面渲染的 content bbox，把 `#set page(height: …)` 调到 `内容底 + 与顶部相同的边距`，使 bottom gap == top gap；一次性图表多时可写脚本自动收敛。
- 导出的 SVG 自带 viewBox：裁完检查 viewBox 是否随 page 高度变小（`typst compile` 会按 page 尺寸输出）。
- 常见毛病：画布比例定死 2.5:1 而内容只占上半，页底空一大条。宁可让画布高度跟内容走。
- 别把内容裁到：文字/刻度/图例必须在页内，用 **渲染后** 的像素 bbox 判断（不是 measure 的 ink 范围）。

### 1.2 位图 → SVG 转换

把旧位图转成 SVG 时，同样遵守上面的风格偏好（用户 2026-12-15 明确要求）：

- **全部文字用无衬线 `Noto Sans`**（`font-family="Noto Sans, Noto Sans SC, sans-serif"`），原图里即使是衬线字（如尺寸标注的 Times）也改成无衬线，不留衬线。
- 文字逐字照抄原图，保持原有字重关系（原图粗体就 bold，原图常规就 regular）；标题仍加粗。
- 背景透明，不加白底。
- **不要逐像素描摹扫描件**（用户 2026-12-15 明确要求）：先辨认每个图形是什么对象，再用规整的直线、圆弧、圆和统一的线宽重绘；忽略纸张扫描造成的毛边、断裂、噪点和歪斜。重复对象（房屋、汽车、电塔）用同一套干净造型。参考实现：`.charts/waste_redraw.py`（生活垃圾发电）。
- 线稿与文字分开处理：先清掉原文字只追踪线稿，再用 SVG `<text>` 放回文字，不要把整张图直接 vtracer（字会被描成模糊块）。扫描噪点多的图不要只靠 vtracer 降噪，按上面的语义重绘。
- 可以小幅移动图标/符号/引线来给文字让位（用户 2026-12-15 允许）；但不得改变符号含义、连接关系或文字内容。
- 工具：`~/work/common/.venv` 已装 vtracer 1.0.0；不必再用工作区 `.charts/pylibs` 的临时副本。

**lilaq 重绘一律导出 SVG 入书（用户 2026-12-15 明确要求）**：以后每次 lilaq 重绘都要导出**黑白或灰阶的 SVG** 放进书里，不再用 PNG。做法：渲染入口直接 `typst compile --root . <图名>_渲染.typ images/<图名>.svg`，书里 `image("../images/<图名>.svg")`。线条只能用黑、白、灰阶，靠线型（实线/虚线/点线/点划线）和灰阶深浅区分（灰阶的选用原则见 §二：数据只用白 / 黑 / 30% 灰三档）；文字导出后转成路径，不依赖字体。

---

## 二、审美偏好（软性，但同等重要）

记录的这些偏好来自审阅意见，属于"默认就这么做"：

- **横版优先**。原图纵向堆叠的两栏，一律改成左右并排（`grid(columns: (1fr, 1fr))`）。成品比例多在 2:1 ~ 3.5:1。
- **压扁纵向**。柱状图高度常用 2.5–3.5cm；宁可牺牲一点竖向精度，也要让图排得下、不占版面。
- **留白要"呼吸感"**。两栏之间的 `column-gutter` 常给到 3–4.6em，实测两绘图区之间留 170–600px 空隙才舒服。**图 + 表并排**时用户偏好再宽一点，实测 `column-gutter: 14mm`（图宽 56mm、表 ~76mm）比 9mm 舒服。
- **两栏标题必须齐平**。用 `align: top` 对齐单元格顶部；若某一栏主体需要下移，**在标题之后**插 `#v(...)`，绝不能改用 `align: horizon`（那会把标题一起带偏）。
- **纯白填充要加描边**。透明底上白色柱完全看不见，必须配 0.6–0.9pt 深色描边。
- **灰阶只用三档：白、黑、30% 灰（`#b3b3b3`）**（用户 2026-12-16 定三档，2026-12-17 定为 30% 灰，取代 50% 灰及更浅灰的例外）。只用于区分**数据系列**（填充、线、标记、图例色块）；三档之间缩小后要能一眼分开。类别多于 3 个时，用**填充纹（hatch）**或线型/标记区分（例：实心白／黑／30% 灰 + 斜线、点阵、交叉线）。网格线、轴线、边框、底纹等辅助线条不在此限，保持浅灰层级即可（不要拿它们当系列灰阶用）。
- **数据点写成一维/二维数组并加注释**，方便手工校准：

  ```typst
  #let house-16 = (510, 301, 431, 282)
  #let house-17 = (541, 380, 541, 318)
  ```

- **图例**：多面板共用时放底部横排，用 `grid(columns: (1fr,)*N, align: center)` 均匀铺满宽度；单面板或空间紧张时用 `stack(dir: ttb)` 竖排。lilaq 内置 legend 在窄图里会压到数据区，一般不用。

---

## 三、核心工作流

### 3.1 探针模式（**强制**：先探针，再等用户点头）

**铁律：不要自己替换原图。** 重绘稿先做成探针插在原图**正上方**，用户核对数据点与版式、明确说"可以替换"之后，才允许生成成品 SVG 覆盖 `images/*.svg`（并在书里把 `image(...png)` 改成 `.svg`）。提前覆盖过一次（2026-12-13，四国预期寿命），用户当场制止——恢复原图还得靠 `git show HEAD:<path>`，白费一轮。

流程：

1. 从原图逐像素量取数据点
2. 重绘稿写成**可复用模块** `appendix/probes/<图名>.typ`，里面导出 `#let probe-figure() = figure(...)`：
   - `kind: image`、`numbering: none`、`outlined: false`、`supplement: [探针]`——**不许占图号、不许进图表目录**，否则后面所有「图 C.x / 表 C.x」编号全被顶偏
   - 标题写在 figure 内部（不靠 caption 当标题）
3. 在 `appendix/小作文真题库.typ` 顶部加 `#import "probes/<图名>.typ": probe-figure as probe-<图名>`，并在原图 `#figure(...)` **正上方**写一行 `#probe-<图名>()`，加注释说明"确认后替换原图并删掉本段与 import"
4. **交付前必须按整书规则验证**（用户明确要求）。做法：复制 `main.typ` 到 `preview/main.typ`，只把 `#include` 删到剩 `appendix/小作文真题库.typ`，并把 `utils.typ`、图片、include 的路径改成以 `/` 开头的根相对形式。这套**保留全部书级规则**（bookly 主题、`#show figure`、页眉页脚、TOC/LOF、页码），34 页、7 秒编完，比以前那种"只编一章"的 harness 真实得多。`appendix/probes/chapter_check.typ` 只能用来检查有无编译错误，**不能代替这一步**——它缺 `main.typ` 的 `#show figure: set text(...)`，字体、图号、页边距全都不一样。

   验证分两级：
   - **快（看数据/版式）**：对照页 `appendix/probes/<图名>_对照.typ`，上半 `#probe-figure()`、下半 `#image("/images/<原图>.png", width: 92%)`，中间一条细线隔开。`typst compile --root . appendix/probes/<图名>_对照.typ <预览>.png --ppi 300`，一两秒出图，能直接比数据点
   - **慢（确认插进书里没错位）**：只编这一章。用最小 harness `appendix/probes/chapter_check.typ`，`#show: bookly.with(...)` 配同样的 theme/fonts/config-options，再 `#show: appendix` + `#include "/appendix/小作文真题库.typ"`；20 多页、几秒到十几秒。直接 `typst compile appendix/小作文真题库.typ` 会失败（`bookly-themes.typ` 里 `states.theme.get()` 是 none），必须套这一层
   - 两种都要 `--root .`，import/图片路径用 `/appendix/...`、`/images/...` 这类**以 `/` 开头**的根相对路径，否则报 "would escape the project root"
5. **等用户核对。** 用户点头后：用渲染入口 `typst compile --root . <图名>_渲染.typ images/<图名>.svg` 覆盖 `images/<图名>.svg`，书中把 `image("...<图名>.png", width: …)` 改成 `image("...<图名>.svg")` 并**删掉 `width:`**，删探针调用 + probes import；若该文件再无 `lq.` 调用则移除 `lilaq` import

**一个源文件，两个入口**（避免"探针好看、成品走样"）：探针模块里把图正文抽成 `#let chart-block = [...]`，`#probe-figure()` 只是 `figure(chart-block, ...)` 的包装；再配一个 `probes/<图名>_渲染.typ`：

```typst
#import "/appendix/probes/<图名>.typ": chart-block
#set page(width: 151mm, height: auto, margin: (x: 2mm, y: 2mm), fill: none)
#set text(font: ("Noto Sans", "Noto Sans SC"), size: 10pt, lang: "en")
#chart-block
```

```bash
typst compile --root . appendix/probes/<图名>_渲染.typ \
  雅思秘籍/images/<图名>.svg
```

探针里调过的位置/栏距/填充会原样进成品，不存在两边各改一遍的问题。导出 SVG 后按 §1.1b 检查 `viewBox` 与四周留白。

**别留同名旧源文件**：`scrape/figures/` 里曾有一份早期的 `t1_四国预期寿命.typ`（Korea 浅灰、栏距 9mm），和成品不一致，很容易拿错。图正文只留 `appendix/probes/<图名>.typ` 一处；`scrape/figures/` 里的同名文件改成一行"已废弃"的说明。

**探针模块的两个坑**：

- `figure` 里的 `table` 会被主题规则染色。`bookly` 的 `orly` 主题有 `show table.cell.where(y: 0): set text(weight: "bold", fill: white)` + `set table(fill: (_, y) => if y == 0 {black})`，表头会变成**黑底白字**。要在自己的 table 里显式压回去：`fill: none`，每个表头 cell 写成 `#text(weight: "bold", fill: ink)[...]`。
- 表头加粗后会变宽，列宽必须按**粗体**重量。10pt Noto Sans 实测：`Country` 40.2pt、`Life expectancy` 77.7pt、`Change from` 64.4pt、`Indonesia` 49.4pt（粗体比常规宽约 6–8%）。按常规字重量算列宽会折行。

**用户核对完之后我该做的**：不要主动问"要不要我继续替换"——用户会自己说。探针挂着就是挂着。

### 3.2 从原图量取数据

**关键**：先建立坐标映射，再逐柱取顶。

```python
# 找网格线（去噪：要求整行大部分 x 都落在灰阶区间内）
rows = [y for y in range(h)
        if sum(1 for x in range(x0, x1) if 210 < gray(x, y) < 245) > (x1-x0)*0.6]
# 0 与最大值对应的行 → 比例尺
```

**踩坑清单**：

- **网格线会被当成柱顶**。柱顶检测要排除网格灰（约 211–230），判据：`alpha>150` 且 `abs(gray-211)>12`；或从基线向上扫、遇到连续 3–4 行空白才停。
- **透明背景的像素 RGB 可能是 0**。必须用 `alpha > 200` 筛真像素，否则整片透明区会被当成深色。
- **相邻线污染**（折线图尤其严重）。单列采样会串色，改为 ±8px 窗口内聚簇，再选"最接近预期值"的簇。
- **细边框 alpha 偏低**。200dpi 下表格横线可能只有 1px 且 alpha<200，用 `alpha>150 且 gray<190` 才能拿全；漏掉两条会让表格中心算偏十几像素。
- **加密网格掩盖结构**。检测不到全部网格线时，用间距外推补全缺失的那条。

### 3.3 渲染与裁切（SVG）

**成品一律导出 SVG**（用户 2026-12-16：要逐步把全书 PNG 图换成 SVG）。做法：源 `.typ` 直接编到 `雅思秘籍/images/<图名>.svg`：

```bash
typst compile --root . scrape/figures/t1_xxx.typ 雅思秘籍/images/xxx.svg
# 或探针渲染入口：
typst compile --root . appendix/probes/<图名>_渲染.typ 雅思秘籍/images/<图名>.svg
```

文字导出时转成路径（Typst 导出 SVG 时不依赖阅读端字体）；`viewBox` 就是 page 尺寸，所以**页面多大，图就多大**。

**裁切：按内容 bbox 收页面高度，不靠后期裁图**。渲染一份 PNG 量像素 bbox，把 `#set page(height: …)` 调到「内容底 + 与顶部相同的边距」（约 1.5–2mm），使 bottom gap == top gap，再重导 SVG。要点：

```python
# 渲染后按"内容密度"找 bbox（透明底的 PNG 要先铺白底再转灰度）
m = gray < 250
ys, xs = np.where(m)
top, bottom_gap = ys.min(), h - 1 - ys.max()
```

- 不能直接用 `getbbox()`（会被噪点拉大）；同 §1.1b、§3.3 旧的密度阈值思路。
- 裁切宁松勿紧：文字/刻度/图例必须在画布内，用渲染后的像素 bbox 判断。
- 删掉旧的窄边距画法（`--ppi 400`、`chart_png.py` 的 bleed 裁切）：SVG 没有 ppi，别改源文件只为「印刷 400ppi」。
- **比例校准**：想要精确 2:1 之类，看**收边后**的内容比例反推图表高度，不能看页面初始设定——标题、图例、轴标签占的边距都在 bbox 里。

**为什么不再用 PNG**：SVG 放大不糊、文字是路径随页面变清晰；全书统一 `.svg` 后插图也统一去掉 `width:`，印出来就是 151mm 满版。

---

## 四、lilaq 技法

### 4.1 模式

`{}` 是**代码模式**（不能写 `#`）；`[]` 是**内容模式**（必须写 `#`）。figure 的第一个位置参数直接写成 `[ ... ]`，全程 markup 模式最省心：

```typst
#figure(
  [
    #set text(font: ("Noto Sans", "Noto Sans SC"), size: 10pt)
    #let data = (1, 2, 3)
    #lq.diagram(...)
  ],
  caption: [...],
)
```

### 4.2 去轴线但保留刻度

**先看默认值**：lilaq 的轴默认 `mirror: auto`，会在绘图区**右侧/上方也画一套刻度**（细看才发现，成品上很脏）。凡是「只留左侧 y 刻度 + 底部 x 刻度」的图，三个轴参数都要显式写 `mirror: none`：

```typst
yaxis: (ticks: ..., stroke: none, mirror: none, subticks: none),
```

lilaq 的 **tick 描边默认继承 spine**，所以 `stroke: none` 会把刻度一起干掉。要么给 `tick-args` 显式设 stroke，要么用 `lq.place()` 在 y 负值处手绘短竖线 + 文字：

```typst
// x 轴只留刻度与年份
xaxis: (ticks: none, stroke: none, mirror: none, subticks: none),
..years.map(y => lq.place(y, -0.6, align: center + top,
  line(length: 5pt, angle: 90deg, stroke: 0.8pt + luma(70)))),
..years.map(y => lq.place(y, -4.2, align: center + top,
  text(size: 10pt)[#y])),
```

### 4.2b 轴刻度文字：直接交给 lilaq

**规范：刻度文字直接用 `xaxis: (ticks: ...)` / `yaxis: (ticks: ...)` 给，不要用 `lq.place` 手画。**

- lilaq 会给 tick 内容套自己的默认字体，所以在 tick 里写 `text(font: ...)` 通常不起作用。**这一点用户已明确接受**——不去跟它较劲。
- 独立编译时会看到刻度是衬线、正文是无衬线；插进书里后 `main.typ` 的 `#show figure: set text(...)` 会接管，呈现是完整的，不用担心。
- 之前为了让刻度字体可控，我改用 `lq.place` 手绘标签，结果踩了一串坑（`lq.place` 没有 `dx/dy` 要绕 `box(inset:)`；包刻度的 box 高度不够会把短线裁掉；年份标签要额外给下边距才能落到轴下方）。**这些都不要了**，手绘只用于原本就该手绘的元素（例如标注、引线）。

### 4.3 分组柱：用公式算，别试错

`width`、`offset` 都是数据坐标单位：

- 组内间距 = `2·offset − width`
- 一组总宽 = `2·offset + width`
- 组间间距 = `1 − 组总宽`

调间距前先想清楚是改**组内**还是**组间**，套公式算一次就到位。柱宽和 offset 要一起改，只改 offset 会导致重叠。

```typst
lq.bar(range(4), a, width: 0.30, offset: -0.17, ...)
lq.bar(range(4), b, width: 0.30, offset:  0.17, ...)
```

### 4.4 截断 y 轴

只设 `ylim: (200, 700)` 不够——柱子仍从 0 画起，底部被裁。必须同时给每根柱传 `base`：

```typst
ylim: (200, 700),
lq.bar(..., base: 200, ...),
```

### 4.5 **千万不要用 `lq.bar` 的 `label:`**

`label:` 会让 lilaq 把它当图例条目处理，导致柱子高度渲染错误（实测 60.1 被画成 50）。分组柱图一律去掉 `label:`，自己用 `grid` 画图例。这个 bug 极难从图上看出，必须靠像素回测才能发现。

### 4.6 饼图

lilaq 没有饼图类型，用 `polygon` 手绘：圆心 + 逐度逼近的弧上点。

```typst
let pts = ((R, R),)
for k in range(steps + 1) {
  let a = a0 + (a1 - a0) * k / steps
  pts.push((R + R * calc.sin(a), R - R * calc.cos(a)))
}
polygon(fill: fills.at(i), stroke: 0.55pt + luma(70), ..pts)
```

标签定位用 `context` + `measure(lab).width` 算宽度，再 `place(top + left, dx:, dy:)`——直接用 `place(dx:, dy:)` 会以内容框中心为原点，位置会跑偏。

### 4.7 轴刻度标签

`format-ticks` 的参数是 `(ticks, tick-info: ...)`，签名复杂。要给刻度加 `%` 等后缀，最简单是显式传元组：

```typst
yaxis: (ticks: range(0, 601, step: 100).map(v => (v, [#v%])), ...)
```

### 4.8 常用绘图参数速查

| 需求 | 写法 |
|---|---|
| 线型 | `stroke: 2.2pt + luma(137)`；虚线 `(thickness: 2.2pt, paint: black, dash: (7pt, 4pt))`；点线 `dash: "dotted"` |
| 去掉数据点标记 | `mark: none` |
| 网格 | `grid: (stroke: 0.5pt + luma(210))` |
| 图表尺寸 | `width: 7cm, height: 3.5cm` |
| 绘图区留白 | `margin: (left: 6%, right: 2%, top: 3%, bottom: 0%)` |
| 只要横向网格线 | 不要用 `grid:`（它会按 x 刻度也画竖线）；用 `grid: none` + `lq.hlines(..range(...), stroke: 0.5pt + luma(220), min: xmin, max: xmax)` |
| 单轴要隐藏网格 | `#show: lq.cond-set(lq.grid.with(kind: "x"), stroke: none)`——**必须放在顶层**；塞进 `#let f = { show: ...; lq.diagram(...) }` 里不生效（show 只作用于块内内容，不作用于后续表达式） |
| 轴两侧都不要 | `mirror: none`（默认 `auto` 会画出右侧/顶部那一套） |

### 4.8b 线贴到轴边界时会被裁细

lilaq 的 `lq.plot` 默认 `clip: true`（裁到数据区）。当某条线正好落在 y 轴最大值、或末端落在 x 轴边界时，线宽和端点标记会被裁掉一半，看上去"变细/缺一块"。对策：给该 `lq.plot` 传 `clip: false`（不会改变轴范围），或者给 ylim 留一点余量（如 104）。余量方案会改刻度范围，优先用 `clip: false`。

### 4.9 图例与多面板

- **图例别用 lilaq 内置 `legend:`**：窄图里它会压住数据区。自建 `grid`/`stack`。
- **多面板对齐**：`grid(columns: ..., align: (top, top))` 让各栏顶部齐平；`align: (top, horizon)` 会让每格内容各自垂直居中，标题就跑偏了。
- **标题要跨栏**：两栏各自带 `title:` 时，栏一窄标题就自动折行（`Life expectancy in four countries, 2008` 在 64mm 里被折成两行）。除非原文就是分开的两个标题，否则把标题提到 `grid` 外面、`align(center, text(weight: "bold"))` 通栏一次。
- **表格列宽用 `measure()` 量，别猜**：10pt Noto Sans 下 `"Life expectancy"` = 72.1pt、`"Change from"` = 61.5pt、`"Indonesia"` = 46.6pt。列宽 = 最宽单元 + 2×inset，否则不是折行就是右边被裁。
- **页面宽度必须留够**：`#set page(width: Wmm)` 小于实际内容时，Typst 不会报错，而是直接把最右一列**裁掉**（表格外框消失）。先按估算画，再量 `pdfimages`/裁切结果反推，最后在页面加 `margin: (x: 2.5mm, y: 2mm)` 兜住描边。


---

## 五、填充与图案

### 5.0 纯位图"裁切重拼"（图表本身不重画时）

有些图（饼图、示意图）原图的字形和图案已经很对，只是**版式不合**——比如图例横排铺在底下、占掉一整行高度。这时不必重画，直接切块重拼：

- 用 `PIL` 按内容带切：标题 / 饼一（含它的引线标注）/ 饼二 / 每一行图例分开切
- 图例条目按"上下两项一组"重新组装成块，再在右栏 `paste` 成竖直列表，**x 坐标统一**即左对齐
- 饼图 `resize(..., Image.LANCZOS)` 等比缩小给右栏腾宽；只有位图才需要这一步
- 最后按内容 bbox 裁到内容、四周留约 1.5–2mm 均匀透明边（见 §1.1b）
- **图例条目要左对齐**：先把每个条目按自身 `getbbox()` 切紧（原图 Figma/PPT 里文字带缩进，留着缩进就会看起来居中），再以统一 x 粘贴；同组两行共用同一左边界，色块大小一致的条目自然对齐
- **图例要"和饼水平对齐"**：用饼的实际 `alpha` 上下边界算中心再放图例，而不是均分外框——饼的引线标注会让外框偏高，纯居中看起来图例偏上，实测再下移 ~30px 才顺眼
- **组间留白**：同组两行间距要小（~10px），三组之间要明显大（~46px），否则六个条目会连成一片、看不出分组
- **别在整图上反复擦写**：先把每条图例（色块+文字）裁成独立的 RGBA 小图，之后只在这六张小图上排版。在整图上"擦掉→重画→再按 bbox 切"很容易把邻列内容卷进来（实测出现过残留的半个色块、被切掉首字母的 `PhD`）
- **`getbbox()` 会吃掉字母 P**：`P` 的洞是透明的，bbox 从实心竖笔的左缘开始算，直接切会把首字母前面切掉。按列扫"是否存在非透明像素"找真正的文字起点才稳
- **补画缺失的边框**：原图里浅色色块（如 #d9d9d9 的 First Degree Science）有时只剩填充没有描边，透明底上就更像"没有框"；用 `ImageDraw.rectangle(outline=..., width=1)` 内描 2px，颜色取其它条目边框色（本例 `#7a7a7a`）
- **grid 的 `column-gutter` 在相对宽度下会被压成 0**：图例"色块 + 文字"用 `grid(columns: (0.9em, auto), column-gutter: 0.55em, ...)` 时，实测文字紧贴色块。改成三列 `(0.9em, 1em, auto)`，中间放一个空盒当间隔，才稳定
- 切块时**别把引线标注切掉**：先逐行扫 `alpha>0` 的最左/最右像素，确认每块的真正边界再定裁剪框（本例第二张饼的 `7%`/`11%` 标注从 x≈1429 开始，比饼本身靠左很多）

自动化脚本：`.charts/eng_relayout.py`（一次性，不纳入仓库），成品见 9.0 的「工程公司毕业生学历」。


lilaq 的 `fill` 接受 `color` 或 `tiling`（用 `tiling` 做斜线/点阵）。**tiling 里必须自己铺白色底层**，否则图案间隙是透明的：

```typst
#let hatch-h(gap: 3.6pt, w: 0.9pt) = tiling(size: (8pt, gap), {
  place(rect(width: 100%, height: 100%, fill: white, stroke: none))
  place(line(start: (0%, 100%), end: (100%, 100%), stroke: w + black))
})
```

注意：`tiling` 的白色底层会让整个柱子不透明。若最终要**全透明底**，去掉底层；若只要"图外透明、柱内不透明"，保留底层。

复刻原图图案时，看**图例色块**而不是柱身——柱身太窄，看不清是横线还是竖线。本会话曾把交叉网格看成竖线、把横线看成竖线，都是靠放大图例色块才纠正。

---

## 六、非图表类：纯表格截图用 ImageMagick（遗留位图做法）

**新图优先用 Typst 重绘导出 SVG**（见 §3.3）；只有确认没必要重绘、又要 100% 保真原图字形时才用本节的位置图切拼（仍是 PNG）。

```bash
# 1. 按内容带定位每块的精确裁剪框，宁可多切再 -trim
convert src.png -crop 821x40+0+0 +repage title.png
convert src.png -crop 712x240+88+80 +repage tbl.png
convert title.png -trim +repage title_t.png

# 2. 拼前把每块对齐到相同宽度（居中）
convert can_sub_t.png -background white -gravity center -extent 702x18 c1.png

# 3. 横向拼接（+append），中间插空白块控制间距
convert -size 70x18 xc:white gap.png
convert c1.png gap.png c2.png +append +repage subs_row.png

# 4. 纵向堆叠（-append），最后整体加透明 padding
convert title.png g10.png subs_row.png g10.png tbl_row.png -append +repage out.png
```

切子标题时窗口开大一点就会把相邻元素带进来，图上会出现"标题重复且上半截被切"——按内容带（逐行暗像素数）定位边界，别凭目测。

白底转透明：`convert x.png -transparent white -alpha on`。

---

## 七、验收清单

每张图交付前跑一遍：

- [ ] **用户已明确说"替换"**（探针阶段不许直接换成品文件，见 3.1）
- [ ] SVG：背景透明（无整块白底矩形），页面 `fill: none` 已生效；遗留 PNG：四角 `alpha == 0`
- [ ] 裁切后上下左右留白均匀（约 1.5–2mm，见 §1.1b）；SVG `viewBox` 随 page 高度收边
- [ ] 书里 `image(...)` 指向 `.svg` 且没有多余的 `width:`
- [ ] 标题字形无衬线、10pt（与同字号参考渲染比字形高度）
- [ ] 数据点像素回测，误差 ≤ 0.8 个数据单位
- [ ] 多面板时：各栏标题同行、主体中心对齐（差 ≤ 2px）
- [ ] 表格无「双线」——行高必须容得下 10pt 文字（约 28px），否则字母升部/降部会压到行线上
- [ ] 书中 `#figure(` 与 `)<label>` 数量一致
- [ ] 已删除探针代码块；若无 `lq.` 调用则移除 `lilaq` import

---

## 八、已知陷阱速查

| 现象 | 原因 | 对策 |
|---|---|---|
| 字体变回衬线 | 探针漏 `#set text(font: ...)` | 补上，放大标题看字形验证 |
| 柱子高度画错 | 用了 `lq.bar(label: ...)` | 删掉 `label:`，自绘图例 |
| 柱子底部被裁 | 只改 `ylim` 没改 `base` | `lq.bar(base: ymin)` |
| 表格出现双线 | 行高 < 文字行高 | 加大 `inset` 的 y 值，别改 stroke |
| 柱顶测成网格线 | 检测未排除网格灰 | `alpha>150` 且 `abs(gray-211)>12` |
| 透明区被当深色 | 只读 RGB 未读 alpha | 用 `alpha>200` 筛真像素 |
| 裁切后尺寸忽大忽小 | `getbbox()` 被噪点拉大 | 改用内容密度阈值 |
| 两栏标题错位 | 用了 `align: horizon` | 改 `align: top`，主体下沉用 `#v()` |
| 图例压住数据 | lilaq 内置 legend | 自建 `grid` / `stack` 图例 |
| 拼接图标题重复 | 裁剪窗口把相邻元素带入 | 按内容带精确切边界 |
| 表头变黑底白字 | `orly` 主题 `show table.cell.where(y: 0)` | table 里写 `fill: none`，表头 text 显式 `fill: ink` |
| 表头折行/出界 | 列宽按常规字重量算的，粗体更宽 | 按粗体重新 `measure()`（宽 6–8%） |
| 右侧一列被无声裁掉 | `page(width:)` 小于内容宽 | 加 `margin: (x: 2.5mm)`，或先 `measure()` 再定页宽 |
| 探针顶偏图号 | 探针用了默认 figure 编号 | `numbering: none` + `outlined: false` |
| 一次编译几十分钟 | 用整书 `main.typ` 验证探针 | 单独编 `probes/<图名>_对照.typ` |
| `would escape the project root` | 从子目录编译、用了 `../` 相对路径 | `--root .` + 以 `/` 开头的根相对路径 |
| 纯白柱在透明底上消失 | 没描边 | 白柱一律配 0.5pt 深灰描边 |
| 显示右侧/顶部多一套刻度 | lilaq 轴默认 `mirror: auto` | 各轴显式 `mirror: none` |
| 查不准有没有装某字体 | 用了 `fc-list` | 用 `typst fonts` |
| 独立编译和书里字形不一致 | 书里 `#show figure: set text(...)` 会接管 figure 内容 | 以书里（chapter_check）的呈现为准 |
| 轴刻度字体改不动 | lilaq 内部重设 tick 内容的字体 | **不管它**，用 `ticks:` 正常给 |
| 图例色块和文字叠在一起 | 外层 `grid` 的 auto/1fr 列把图例压扁，内容溢出 | 图例列宽度 `measure()` 算出来再用，别写死、别用 1fr |
| 图表里用 `grid` 排多列，列宽全乱 | lilaq 把 diagram 主体里的 `grid` 换成了数据区网格 | 多列排版放在 `lq.diagram` **外面** |
| 刻度显示成 `90 + "%"` | 标签写成了表达式，被当文本渲染 | 用内容块 `(v, text(size: 10pt, [#v%]))` |
| 刻度短线看不见 | （只在 `lq.place` 手绘时才会遇到） | 别手绘刻度 |
| 裁切后左/右贴边、y 轴标签像被切掉 | render 入口 `scale()` 没开 `reflow`，按未缩放尺寸居中导致溢出页面两侧 | `scale(s * 100%, origin: top + left, reflow: true, chart-block)`；或给图块加 `pad(left: ...)` 留出 y 标签伸出量 |
| `lq.plot` 的线/标记是默认蓝橙红循环色 | 只写了 `stroke`/`mark-color`，没把 `color:` 传进 `lq.plot` 调用 | `lq.plot(xs, ys, color: 灰阶, stroke: 粗细, mark: "d"/"s"/"^", mark-size: ...)`——**`color:` 才是同时管线和标记的参数**，且必须在 plot 调用里显式传；`mark` 收形状字符串（`d` 菱形、`s` 方块、`^` 上三角），不是 `lq.mark.diamond()` |

---

## 九、成品与在途

### 9.0 已替换进书的成品（参考比例）

| 图 | 尺寸 | 比例 | 备注 |
|---|---|---|---|
| 澳洲五行业就业占比 | 3552×1706 | 2.08 | 5 条折线，灰阶 + 虚线区分 |
| 澳洲四行业就业占比 | 151mm 画布 | 2.50 | 图例从底部移到右侧竖排左对齐（services 圆点、manufacturing 浅灰长划点线、agriculture 细实线、mining 黑色粗虚线）；画布 2.5:1；标题 10pt 粗体、标签 10pt；**书里已改用 SVG** `images/澳洲四行业就业占比.svg`（源码 `appendix/probes/澳洲四行业就业占比.typ` + `_渲染.typ`） |
| 海平面上升损失与人口 | 3565×1420 | 2.51 | 柱状图 + 饼图 + 共享图例 |
| 澳洲医生性别与出生地 | 4036×1827 | 2.21 | 表 + 双柱状图（上下布局保留） |
| 东亚四国游客与旅游收入 | 4046×1183 | 3.42 | 表 + 折线图，图例底部横排 |
| 英国城乡昼夜噪音影响 | 4588×1445 | 3.18 | 位图切块重拼：图例从底部移到右栏竖排左对齐（与绘图区垂直居中）；标题/坐标轴/柱体像素不变；去掉底部图例带与多余留白 |
| 历史遗址两期变迁 | 1652×1686 | 0.98 | 位图文字重排：清除旧小字后用 Arial 重绘（标题 30px、标签 22px、罗盘字母 13px，原图坐标尺度），线稿 2x 放大；2004 两处 ancient house 改为两行居中以避让间距；脚本 `.charts/hist_relayout.py` |
| 澳洲四城住房周租金 | 4151×1403 | 2.96 | 双面板分组柱，2016/2017 灰阶对照 |
| 三航司非洲航线票价 | 4106×1351 | 3.04 | 双面板三系列，y 轴截断自 200 |
| 美加国际学生人数 | 1522×345 | 4.41 | ImageMagick 切图重拼（纯表格） |
| 四国预期寿命 | 3518×1539 | 2.29 | 柱状图 + 表格左右并排，标题通栏；表与绘图区垂直居中；Korea 纯白 + 描边；151mm 画布 |
| 新西兰各年龄段休闲活动时间 | 3490×1872 | 1.86 | 两系列分组柱重绘（老图 Music 系列丢失）；Reading 深灰 / Music 浅灰 + 描边；151mm 画布 |
| 现场体育赛事观众占比 | 3530×1412 | 2.50 | 三系列分组柱；图例右移竖排；全部柱子 0.5pt 描边；2005=#d9d9d9、2010=#7f7f7f、2015=#000 |
| 澳洲各年龄段自有住房占比 | 3452×1383 | 2.50 | 重绘：y 轴自 40% 起、图例移到右侧、2.5:1；标题逐字沿用原图；四系列黑/浅灰/点阵/交叉点阵 |
| 工程公司毕业生学历 | 3019×1021 | 2.96 | 两个饼 + 右栏三组图例：每组两行、色块与文字左对齐、组间 52px；六个色块统一重绘（57×57、2px #7a7a7a 边框），修好原本缺边框的 First Degree Science；饼缩到 0.86 |
| 美国网络搜索量 | 3498×2261 | 1.55 | 表格 + 折线图纵向堆叠保持不动；折线图 2:1、图例右置竖排（左对齐、间距 14mm）、13 个日期旋转 -45°；标题只对图居中；五条线读数按 0%=y3913、1%=39.76px 量取；**书里已改用 SVG** `images/美国网络搜索量.svg`（渲染入口改成按内容自动量高、底部另留 8mm 防日期标签被裁，原固定 151×151mm 画布底部空 33mm 的问题已修）；表格也居中在与折线图同一栏（`pad(left: 6mm, block(width: 118mm, align(center, tbl)))`），标题与折线图标题同轴 |
| 英国四机场乘客出行目的 | 3492×890 | 3.92 | **书里已改用 Typst 源码直出的 SVG** `images/英国四机场乘客出行目的.svg`（`scrape/figures/t1_英国四机场乘客出行目的.typ`）：四饼一行在左、图例改到右侧竖排左对齐并按饼圆中心垂直居中；饼半径缩到 14.5mm、饼距 35mm（饼间净空 6mm），删掉标题下的大空带与底部空白；图例与饼之间留 8mm（原 3mm），画布加宽到 195mm；旧的位图切块脚本 `.charts/uk_airports_relayout.py` 已不再使用 |
| 三国房价走势 | 2325×935 | 2.49 | 三折线灰阶 + 菱形/方块/三角标记；图例右置竖排左对齐，线穿过标记中点（先画标记再画线）；画布 2.5:1；数据按网格线量取（0=y521、750=y157） |
| 各地区两性工作时间 | 2246×659 | 3.41 | 两张表（Full-time / Part-time）从上下堆叠改为左右并排，栏距 10mm；标题各自栏内两行、断点在 "for" 之后；列宽 measure 定（Country 35/Women 16.2/Men 13.4mm） |
| 四组人群家务时间 | 151mm 画布 | 2.50 | 四系列分组柱（1985/1995/2005）：Unemployed Women 7/6.5/7、Part-Time 6/6/6、Full-Time 2/1.5/2.8、Men 1/1/1.5；图例从底部移到右侧竖排左对齐（`align(left, stack(...))`，否则 stack 会让各行居中参差不齐）；y 轴标题 `Housework Hours per Day` 用 lilaq 的 `ylabel:`（竖排 -90°）；**书里已改用 SVG** `images/四组人群家务时间.svg`（探针 `appendix/probes/四组人群家务时间.typ` + `_渲染.typ` 直出） |
| 英国三地区汽车数量 | 2351×939 | 2.50 | 三折线（点划线/实线/点线）重绘；图例从底部移到右侧竖排左对齐；画布 2.5:1；y 轴 30,000,000 千分位刻度；**书里已改用 SVG 版** `images/英国三地区汽车数量.svg`（由 `appendix/probes/英国三地区汽车数量_渲染.typ` 直接 `typst compile … .svg` 导出，文字已转路径、无字体依赖） |
| 四国医疗支出 | 151mm 画布 | 2.50 | 四条线（实线/虚线/点线/点划线）重绘；图例从底部移到右侧竖排左对齐；2.5:1；**书里已改用 SVG 版** `images/四国医疗支出.svg`（由 `appendix/probes/四国医疗支出_渲染.typ` 直接导出，探针源码 `appendix/probes/四国医疗支出.typ`）；Italy 线用浅灰 `#808080` + 加宽虚线（7pt/3pt）以便区分 |
| 英格兰住房产权变化 | 151mm 画布 | 2.50 | 两系列分组柱（owned 浅灰 / rented 黑）重绘；图例移右侧竖排左对齐；**书里已改用 SVG** `images/英格兰住房产权变化.svg`（源码 `appendix/probes/英格兰住房产权变化.typ` + `_渲染.typ`） |
| 十国电力生产与消费 | 151mm 画布 | 1.50 | 横条图（生产上/消费下，黑/浅灰）重绘；图例右置，条末标数值；Rank/Country 为两个独立列（Rank 右对齐、Country 左对齐）各带表头，同一国家两条紧贴；图中文字统一 9pt；改用 Typst 原生 grid+rect 绘制以保证文字与柱逐行对齐；图例叠进柱区右侧空白处并垂直居中，画布固定 1.5:1、柱区加长，国家行距放宽到 9.2mm、条加粗到 2.6mm |
| 美国各年龄独居比例 | 151mm 画布 | 2.50 | 五系列分组柱，按原图纹样（竖线/白/斜线/横线/黑）；图例移右侧竖排；**书里已改用 SVG** `images/美国各年龄独居比例.svg` |
| 家庭每周支出构成 | 151mm 画布 | 1.53 | 横条图（1968 黑 / 2018 浅灰），y 轴类别右对齐；同一类别两条紧贴且加粗、类别中心间隔放到 2 数据单位；图例放进绘图区右侧空白处；按内容自动量高（约 1.5:1） |
| 两城建房数量变化 | 151mm 画布 | 2.22 | 两系列分组柱（Derby 黑 / Nottingham 白底描边），图例右置；按内容自适应高度 |
| 五城市咖啡茶消费习惯 | 151mm 画布 | 2.42 | 三系列分组柱（黑 / 交叉网格 / 灰），图例右侧三行（行内折两行）；按内容自适应高度 |
| 各国奥运奖牌数量 | 151mm 画布 | 2.34 | 灰阶堆积横条（金浅灰/银中灰/铜黑），图例右侧；原图 12 国顺序与国名照抄；按内容自适应高度 |
| 煤矿场地改建前后 | 151mm 画布 | 3.35 | 双地图左右并排，按 §1.2 语义重绘（不 vtracer 扫描线）：矩形/椭圆/圆角胶囊/阶梯虚线围栏/扇贝树冠/爆炸形弃渣堆；文字全部 Noto Sans、透明底，**标题 10pt 粗体、其余标签 8pt**（较长的标签折成 2–4 行，字号按 `pt × 0.3528 × 1345/151` 换算成 SVG 单位）；爆炸形白底盖住身后椭圆线；**书里已改用 SVG** `images/煤矿场地改建前后.svg`（脚本 `.charts/mine_redraw.py`） |
| 学生宿舍两期平面 | 151×80mm | 1.89 | 按 §1.2 语义重绘：从原图像素量取墙段与门洞位置、逐字抄录标签（含原拼写 `Livingroom`、`Entance`），Typst 原生 `line/rect/circle/curve` 绘制 + 门洞短垛线、灰色圆底白色图标；`images/学生宿舍两期平面.svg`（源码 `scrape/figures/t1_学生宿舍两期平面.typ`） |
| 公园今昔布局变化 | 151×60.45mm | 2.50 | 2026-12-25 重做：原图上下两期改左右并排（1920 / today），按即梦 i2i 重构图的布局与几何定位，围墙/玫瑰半圆/座椅框/玻璃房/咖啡厅/游乐区用统一线宽直线与圆弧重绘，凉亭、喷泉、剧场同心弧用无填充干净线稿；**文字逐字照抄 Noto Sans**（`Stage for musicians`、`Amphitheatre for concerts`、`Café` 带重音），10.5pt 加粗标题 + 7–9pt 标签；水景从原 PNG 局部 8× 放大后多色 vtracer 描摹（无位图嵌入），保留卵石池沿、岩层纹理、阶梯瀑布、棕榈叶扇与水面白色波纹，映射到 `#111111` / `#b3b3b3` / `#ffffff`；透明底、无水印；`images/公园今昔布局变化.svg`（书里已引用并去掉 `width`） |
| 学校场地改建规划 | 151×60mm | 2.52 | 2026-12-27 定稿：**全部几何按原 PNG 量测后重画，不再用 vtrace 描摹线稿**——从原图量出面板外框（2024 左、底边与白色带共用框线，无双线）、教学楼矩形/L 形、PATH 带、场地轮廓、道路与 CAR PARK 弯道，用直线 + Catmull-Rom 平滑曲线重建；线宽统一 7.5（约 0.8pt），只有 16 段线形路径 + 69 个自绘树 + 2 个罗盘 + 文字，共 40 KB。**树/罗盘用自绘图标**：按原图树位与尺寸换成阶梯松树 / 圆冠阔叶树两种剪影（69 棵：填充与建筑同为 30% 灰 b3b3b3，外加与建筑同宽的 0.8pt 黑描边——先画 15 宽黑描边底层、再用灰填充压掉内侧一半，视觉线宽仍为 7.5），罗盘为「圆 + 十字 + 北向箭头 + `N`」。文字 Noto Sans 逐字重排（标题 9pt 加粗，标签 7.5–8pt，竖排旋转 -90°）；只用 `#111111` / `#b3b3b3`（30% 灰），**白底与白色带全部透明**（`fill="none"`，SVG 内已无 `#ffffff`），无嵌入位图；`images/学校场地改建规划.svg`（书里已引用） |
| 医院道路通达变化 | 128.5×57.6mm | 2.23 | 2026-12-27 定稿：两期左右并排，**标题 `City Hospital` / `2007`·`2010` 居中放在每幅图上方**；全部直线 / 圆弧 / 圆角矩形，线宽统一 0.5pt，仅 `#111111`、透明底。路带 4.0mm，医院外圈 30.4mm（内框 22.4×9.5mm）；`Ring Road`、`Hospital Rd`（竖排 −90°）、`City Road` 9pt，`CITY HOSPITAL` 7.5pt，其余标签 7pt，罗盘字母 6pt 粗体。**所有路口都画通**：2007 环路底边在 Hospital Rd 口与停车场门处断开（门两侧 T 线），City Road 双边线在 Hospital Rd 两侧断开，Hospital Rd 双边线在 City Road 上下断开；2010 上环岛四口、下环岛五口（含上下环岛开向 Bus station 引道的口），直路端点与圆弧端点同点对接。**Bus station 到两个环岛的两条引道都是两条平行线**：站口斜边与交通岛斜边同方向（落点 152.1°/216.2°）；2010 Bus station 位于 20.4–30.5（文字中心 25.45），交通岛六边形 (32.0,25.1)(33.9,22.4)(34.2,23.7)(34.2,33.5)(33.9,33.9)(32.1,30.9)。2007 停车场箭头指向停车场空地区域中部（44.6, 28.7）。**图例抬高 10pt**：2007 `Bus stop` 方框 y 28.77–33.77、2010 `roundabout` 圆心 y 31.37；`Public car park` 挂环路右墙缺口（缺口两端 T 线）。画面按内容裁到 128.5×57.6mm；`images/医院道路通达变化.svg`（脚本 `ielts/雅思秘籍/.charts/hosp_vt/geo10.py`） |
| 机场改扩建布局 | 151×154mm | 0.98 | 原图已左右并排；2026-12-27 重排并重新导出：**去掉标题下大片空白**（指廊紧接 NOW / AFTER DEVELOPMENT 下方）；**全部文字 9pt**（标题与 NOW / AFTER DEVELOPMENT 同为 9pt 加粗；原来标签 6.2–7.5pt）；**出发/到达门照原图重画**：主楼底边留 12px 开口，开口两端各一扇 7×8px 斜门扇（左 `\` 右 `/`），NOW 两口、AFTER 四口；主楼顶部只留一条横隔线（去掉多出的中缝）；图例 NOW 单列 4 项、**AFTER 双列 7 项**（左列 Check-in / Bag drop / Café / ATM，右列 Sky train / Car hire / Gates）；**线宽整体加粗一档**：主轮廓 0.45→0.6pt、内线 0.4→0.55pt、细节 0.35→0.5pt、图标细线 0.3→0.45pt（图标在源码里用本图专用覆盖版 sym-* 重画）；登机口小圆牌、Y 形指廊、1–18 编号沿用；`images/机场改扩建布局.svg`（源码 `scrape/figures/t1_机场改扩建布局.typ`） |
| 港口今昔布局变化 | 151×57.3mm | 2.63 | 2026-12-28 重做（用户要求按原图 vtrace）：原 PNG 2× 上采样后分灰/黑两层 vtracer（`clean5.py` 先擦文字：阈值 150 取字块、白底修补、水上标签旧光晕按 12px 清除并清掉光晕内波纹碎片；海滩带内的 `Public beach`/`Private beach` 重迭边框、无法干净分离，两处保留描摹字形），灰层 `#b3b3b3`、黑层 `#111111`，白色建筑框/沙点纹/箭头/罗盘/船只/波纹全来自描摹，文字用 Typst 按实测基线放回 Noto Sans（标签 5pt、标题 6.3pt 粗体；水上标签白色描边光晕 2.2pt，旋转标签绕基线左端旋转——注意 `curve.close()` 默认平滑闭合会在角上生伪影，必须 `mode: "straight"`）；左右并排、透明底、无位图；`images/港口今昔布局变化.svg`（源码 `scrape/figures/t1_港口今昔布局变化.typ` + 生成数据 `t1_港口_trace.typ`/`t1_港口_labels.typ`；生成脚本 `.charts/port_vt/gen.py`，描摹数据不随 git 提交） |
| 农场今昔布局变化 | 151×65.90mm | 2.29 | 2026-12-28 重做（按用户要求用原图 vtrace，做法同港口图）：从原 PNG 取 1950/Today 两个地图框（各 2396×1758px）2× 上采样后分 ink/grey 两层 vtracer（ink 阈值<128、grey 128–215 并 1px 扩边；filter_speckle=4、length_threshold=8、精度 0；`curve.close` 用 straight 避免角上伪影）。文字先擦除（阈值 150 取字块 + 2px 白边清理；River 两处旧光晕按 8px 清除重绘；Track/Road 保留原白晕留白），再用 Typst 按实测基线放回 Noto Sans。**保持两幅左右并排**；场内标签统一 **8pt**，标题 Beechwood Farm 与 1950/Today 为 **9pt 粗体**；双行标签按 1.1em 重排行距并保持原块中心；`Holiday cottages` 因 8pt 一行会超出画布右缘，拆成 `Holiday`/`cottages` 两行放在原框内；Track/Road/River/Holiday 标签带 1.2pt 白色描边光晕；旋转标签（Track/Road 43°/62°/−53°/−4.5°、River）按文字方向投影测基线；标签允许越出所指标注框/路带边界（用户要求），只要求不越出画布且互不相叠（用 Noto 字宽做过叠检）。2026-12-28 续改：1950/Today 标题改为分别在左右两幅图上方居中；Today 面板放大四个标注框——Farm shop 菱形 1.22×、顶部 Parking 菱形 1.12×（二者向远离公路方向平移以避开路带）、右侧 Parking 框 390×160px、Barn 框 226×170px；8pt 标签在各自框内居中；放大框用 Typst 白底 + 0.45pt 描边覆盖在描摹层上（`t1_农场_shapes.typ`，由 `gen_farm.py` 生成）。灰层 `#b3b3b3`、黑层 `#111111`，透明底、无位图；`images/农场今昔布局变化.svg`（源码 `scrape/figures/t1_农场今昔布局变化.typ` + 生成数据 `t1_农场_trace.typ`/`t1_农场_labels.typ`；脚本 `.charts/farm_vt/clean_farm.py`+`gen_farm.py`） 同日再改（按用户要求）：Today 面板的 Farm shop 菱形（1.12×，中心 784,510）与相邻 Parking 平行四边形（1.12×，中心 1104,296，保留原图平行四边形倾角）各自退到道路两侧并留出明确白隙（距路带边线分别约 11px、13px，道路双边线与 Road 标签完全贯通无遮挡，与原图关系一致）；描摹前清除旧菱形/旧平行四边形外露残线（保护路带边线与大公路），新图形以白底 0.45pt 黑边覆盖后标签居中。 |

**地图章 7 张已全部改用 SVG（2026-12-24）**：统一公共助手 `scrape/figures/maplib.typ`（mm 映射画布、`pline/curvepath/smoothpath/band/lbl` 与图标组件），全部由 `typst compile --root . ielts/scrape/figures/t1_<图名>.typ ielts/雅思秘籍/images/<图名>.svg` 直接导出；文字在导出时已转为路径，SVG 内无嵌入位图，颜色只用 `#111111` / `#ffffff` / `#b3b3b3`。

注：两间厨房布局、生活垃圾发电、煤矿场地改建前后均已生成矢量版并已在书里切换到 SVG：`images/两间厨房布局.svg`（干净原图的线稿追踪）、`images/生活垃圾发电.svg`（按对象语义重绘的干净线稿，脚本 `.charts/waste_redraw.py`）、`images/煤矿场地改建前后.svg`（语义重绘，脚本 `.charts/mine_redraw.py`）。都是 Noto Sans、透明底。

**全部 lilaq / Typst 源码重绘的图已改用 SVG 入书（2026-12-15）**：不再从 PNG 转换，而是由各自 `.typ` 源码直接 `typst compile --root . <源文件> images/<图名>.svg` 导出，书里 `image("../images/<图名>.svg")`。已切换的 24 张：

| 图 | 源码 | 导出入口 |
|---|---|---|
| 新西兰各年龄段休闲活动时间 | `appendix/probes/新西兰各年龄段休闲活动时间.typ` | `_渲染.typ` |
| 四国预期寿命 | `appendix/probes/四国预期寿命.typ` | `_渲染.typ` |
| 澳洲四行业就业占比 | `appendix/probes/澳洲四行业就业占比.typ` | `_渲染.typ` |
| 四国电力来源 | `scrape/figures/t1_四国电力来源.typ` | 直接编译该文件（polygon 饼图，非 lilaq） |
| 现场体育赛事观众占比 | `appendix/probes/现场体育赛事观众占比.typ` | `_渲染.typ` |
| 澳洲各年龄段自有住房占比 | `appendix/probes/澳洲各年龄段自有住房占比.typ` | `_渲染.typ` |
| 美国网络搜索量 | `appendix/probes/美国网络搜索量.typ` | `_渲染.typ` |
| 英国四机场乘客出行目的 | `scrape/figures/t1_英国四机场乘客出行目的.typ` | 直接编译该文件（polygon 饼图，非 lilaq） |
| 三国房价走势 | `appendix/probes/三国房价走势.typ` | `_渲染.typ` |
| 公私交通使用占比 | `scrape/figures/t1_公私交通使用占比.typ` | 直接编译该文件 |
| 五国病床数与手术等候 | `scrape/figures/t1_五国病床数与手术等候.typ` | 直接编译该文件 |
| 英格兰住房产权变化 | `appendix/probes/英格兰住房产权变化.typ` | `_渲染.typ` |
| 十国电力生产与消费 | `appendix/probes/十国电力生产与消费.typ` | `_渲染.typ` |
| 美国各年龄独居比例 | `appendix/probes/美国各年龄独居比例.typ` | `_渲染.typ` |
| 家庭每周支出构成 | `appendix/probes/家庭每周支出构成.typ` | `_渲染.typ` |
| 两城建房数量变化 | `appendix/probes/两城建房数量变化.typ` | `_渲染.typ` |
| 五城市咖啡茶消费习惯 | `appendix/probes/五城市咖啡茶消费习惯.typ` | `_渲染.typ` |
| 各国奥运奖牌数量 | `appendix/probes/各国奥运奖牌数量.typ` | `_渲染.typ` |
| 全球用水与两国消耗 | `scrape/figures/t1_全球用水与两国消耗.typ` | 直接编译该文件 |
| 澳洲观影调查 | `scrape/figures/t1_澳洲观影调查.typ` | 直接编译该文件 |
| 三城市气温与日照 | `scrape/figures/t1_三城市气温与日照.typ` | 直接编译该文件 |
| 人类学毕业生去向与薪资 | `scrape/figures/t1_人类学毕业生去向与薪资.typ` | 直接编译该文件（polygon 饼图） |
| 某国出口额与类别变化 | `scrape/figures/t1_某国出口额与类别变化.typ` | 直接编译该文件 |
| 小镇图书馆使用情况 | `scrape/figures/t1_小镇图书馆使用情况.typ` | 直接编译该文件 |

（`scrape/` 目录本身被仓库根 `.gitignore` 忽略，这些 `.typ` 只在本地；`appendix/probes/` 也被忽略。已导出的 SVG 在 `images/` 下，入库。）

### 9.1 探针待确认（**挂着的就是挂着的，不要主动替换**）

| 图 | 探针模块 | 待确认点 |
|---|---|---|
| （当前没有挂起的探针） | | |

**柱状图章 7 张图**（英格兰住房产权变化、十国电力生产与消费、美国各年龄独居比例、家庭每周支出构成、两城建房数量变化、五城市咖啡茶消费习惯、各国奥运奖牌数量）已于 2026-12-16 逐张对照原图复核完毕，用户确认全部通过；各图按反馈修订后已由 `_渲染.typ` 重新导出 SVG 入书。

### 9.2 还没重绘的（按「值得重画」排序）

判据：**原图是纵向堆叠、或者字小到排进书里 <7pt** 才值得重画；地图/流程图/纯表格不在其列。

| 优先 | 图 | 现状 | 打算 |
|---|---|---|---|
| 高 | 澳洲农贸市场布局 | 4425×3742 上下两幅地图 | 左右并排（图本身保留位图） |
| 高 | 五国病床数与手术等候 | 已是 lilaq，但三图挤一行 | 复查字号 |
| 中 | 七国大城市与其余城市人口 | 分组柱，图例压数据 | 重画 |
| 中 | 四国电力来源 | 已是重绘饼图 | — |