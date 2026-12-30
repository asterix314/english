// ============================================================================
// main.typ —— 新托福写作练习册（2026 改革后真题合集，含造句、邮件、学术讨论）
// 使用 Bookly 模板：https://typst.app/universe/package/bookly
// 编译：typst compile main.typ out/新托福写作练习册.pdf
// ============================================================================

#import "@preview/bookly:5.3.2": *
#import "@preview/fontawesome:0.6.2": *
#import "lib.typ": *

#show: bookly.with(
  title: "新托福写作真题集（草稿）",
  author: "张晨晖",
  theme: modern, // classic, fancy, obook, orly, pretty
  lang: "zh",
  fonts: (
    size: 10.5pt,
    body: ("Noto Serif", "Source Han Serif SC"),
    math: "Fira Math",
    raw: ("Fira Code", "LXGW WenKai Mono"),
  ),
  colors: (
    primary: rgb("#12305B"),
    secondary: rgb("#DCE3EC"),
  ),
  title-page: book-title-page(
    series: "TOEFL iBT Writing · 2026",
    institution: "华华留美",
    subtitle: "Build a Sentence · Email · Academic Discussion",
    edition: datetime.today().display(),
    logo: image("images/huahua-logo.svg"),
    cover: image("images/book-cover.svg", width: 75%),
    show-cover-author: false,
    copyright: "仅供练习使用 · 题目来自公开考情回忆",
    version-usage: [],
  ),
  config-options: (
    open-right: false,
    par-indent: false,
    paper-size: "a4",
    part-numbering: none,
  ),
)

// 封面与标题页（bookly 在前置内容之前生成）不加水印，从正文样式起生效
#set page(foreground: place(center + horizon, rotate(-30deg, {
  text(fill: red.transparentize(80%), weight: "bold", size: 72pt)[CONFIDENTIAL]
})))

#show table: set text(font: ("Noto Sans", "Source Han Sans SC"), size: 9.5pt, weight: "light")


// ---- 前置部分 ----
#show: front-matter

#include "00-使用说明.typ"

// ---- 正文 ----
#show: main-matter

#tableofcontents

#part[#fa-icon("puzzle-piece", solid: true) 造句题（Build a Sentence）]

#include "00-造句题/00-概览.typ"
#include "00-造句题/01-宾语从句与间接疑问.typ"
#include "00-造句题/02-定语从句.typ"
#include "00-造句题/03-直接疑问句与助动词前置.typ"
#include "00-造句题/04-时态、完成时与被动语态.typ"
#include "00-造句题/05-主谓一致与代词一致.typ"
#include "00-造句题/06-非谓语与固定搭配.typ"
#include "00-造句题/07-状语、修饰语与比较结构.typ"

#part([#fa-icon("envelope", solid: true) 邮件写作（Write an Email）])

#include "01-邮件写作/00-概览.typ"
#include "01-邮件写作/01-校园学业.typ"
#include "01-邮件写作/02-校园生活.typ"
#include "01-邮件写作/03-实习与职业.typ"
#include "01-邮件写作/04-购物与售后.typ"
#include "01-邮件写作/05-旅行与餐饮.typ"
#include "01-邮件写作/06-社区与活动.typ"
#include "01-邮件写作/07-邀请与安排.typ"

#part([#fa-icon("comments", solid: true) 学术讨论（Write for an Academic Discussion）])

#include "02-学术讨论/00-概览.typ"
#include "02-学术讨论/01-教育.typ"
#include "02-学术讨论/02-科技与媒体.typ"
#include "02-学术讨论/03-商业与经济.typ"
#include "02-学术讨论/04-工作与领导力.typ"
#include "02-学术讨论/05-社会与文化.typ"
#include "02-学术讨论/06-环境.typ"
#include "02-学术讨论/07-艺术与传播.typ"

// ---- 附录 ----
#show: appendix

#include "90-来源.typ"
// #include "91-重复与变体.typ"
// #include "92-新东方在线核对.typ"
