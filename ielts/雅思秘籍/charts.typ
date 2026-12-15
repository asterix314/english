// ===========================================================================
// charts.typ — 大作文真题分布图表
//
// 用 lilaq 原生绘制：矢量输出，字体与正文一致，不需要额外图片文件。
// ===========================================================================
#import "@preview/lilaq:0.6.0" as lq

#let palette = (
  blue: rgb("#1d90d0"),
  orange: rgb("#f08c2e"),
  green: rgb("#4aa54e"),
  purple: rgb("#8d6cb0"),
  red: rgb("#d9534f"),
  gray: rgb("#b0b4b8"),
  ink: luma(90),
  // 淡色系：柱子用浅色填充，柱内的深色数字才有足够的对比度
  pastel-blue: rgb("#a8d2ec"),
  pastel-orange: rgb("#f6c79c"),
  pastel-green: rgb("#a9d7ad"),
  pastel-purple: rgb("#cbb8de"),
  pastel-red: rgb("#efb0ae"),
  pastel-gray: rgb("#d3d6d9"),
)

/// 单系列柱状图：百分比数字置于柱内，柱子用淡色填充。
#let bar-chart(
  labels,
  values,
  width: 11cm,
  height: 5.2cm,
  color: palette.pastel-blue,
  ylabel: none,
  value-suffix: "%",
  label-size: 9.5pt,
  /// 数字在柱内的纵向位置：0 = 柱底，1 = 柱顶
  label-position: 0.42,
) = {
  let m = calc.max(..values)
  // 数字落在柱内，所以纵轴上限留一点余量即可
  lq.diagram(
    width: width,
    height: height,
    ylim: (0, m * 1.12),
    xaxis: (
      lim: (-0.5, labels.len() - 0.5),
      ticks: labels.enumerate().map(((i, l)) => (i, [#l])),
    ),
    lq.bar(
      range(labels.len()).map(i => i + 0.12),
      values,
      width: 0.55,
      fill: color,
    ),
    // 百分比数字：落在柱身内部，深色字压在浅色柱面上
    ..values.enumerate().map(((i, v)) => lq.place(
      i + 0.12,
      v * label-position,
      align(center)[#text(size: label-size, weight: "bold", fill: luma(25))[
        #v#value-suffix
      ]],
    )),
    ylabel: ylabel,
  )
}

/// 多系列分组柱状图。series 为 (名称, 颜色, 数值数组) 的序列。
/// 数字同样落在柱内，柱子用淡色填充。
#let grouped-bar-chart(
  groups,
  series,
  width: 11cm,
  height: 5.6cm,
  ylabel: none,
  value-suffix: "",
  label-size: 7.5pt,
  /// 数字在柱内的纵向位置：0 = 柱底，1 = 柱顶
  label-position: 0.45,
) = {
  let all = series.map(s => s.at(2)).flatten()
  let m = calc.max(..all)
  let ng = groups.len()
  let ns = series.len()
  // 每个组占 1 个数据单位；组内各系列各占 0.72/ns，组与组之间留出空隙
  let bw = 0.72 / ns
  // 第 si 个系列相对组中心的偏移（整体再左移半个组宽，使最后一组不出界）
  let shift(si) = (si - (ns - 1) / 2) * bw + bw / 2 - 0.1

  lq.diagram(
    width: width,
    height: height,
    ylim: (0, m * 1.12),
    xaxis: (
      lim: (-0.5, ng - 0.5),
      ticks: groups.enumerate().map(((i, g)) => (i, [#g])),
    ),
    ..series.enumerate().map(((si, s)) => lq.bar(
      range(ng).map(i => i + shift(si)),
      s.at(2),
      width: bw,
      fill: s.at(1),
    )),
    // 每根柱子里的数字
    ..{
      let marks = ()
      for (si, s) in series.enumerate() {
        for (gi, v) in s.at(2).enumerate() {
          marks.push(lq.place(
            gi + shift(si),
            v * label-position,
            align(center)[#text(size: label-size, weight: "bold", fill: luma(25))[
              #v#value-suffix
            ]],
          ))
        }
      }
      marks
    },
    ylabel: ylabel,
  )
}

/// 图例：条目为 (颜色, 文字)。
#let legend(entries, size: 9pt) = {
  set text(size: size)
  hstack(
    spacing: 1.1em,
    ..entries.map(e => hstack(
      spacing: 0.4em,
      box(width: 0.8em, height: 0.8em, fill: e.at(0), radius: 1pt),
      e.at(1),
    )),
  )
}
