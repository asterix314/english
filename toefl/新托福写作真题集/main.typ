#import "@preview/fontawesome:0.6.2": *
// ============================================================================
// main.typ —— 新托福写作练习册（2026 改革后真题合集）
// 使用 Bookly 模板：https://typst.app/universe/package/bookly
// 编译：typst compile main.typ out/新托福写作练习册.pdf
// ============================================================================

#import "@preview/bookly:5.3.2": *
#import "lib.typ": *

#show: bookly.with(
  title: "新托福写作真题集（草稿）",
  author: "张晨晖",
  theme: modern, // classic, fancy, obook, orly, pretty
  lang: "zh",
  fonts: (
    size: 10.5pt,
    body: ("Libertinus Serif", "Source Han Serif SC"),
    math: "New Computer Modern Math",
    raw: ("Fira Code", "LXGW WenKai Mono"),
  ),
  colors: (
    primary: rgb("#12305B"),
    secondary: rgb("#DCE3EC"),
  ),
  title-page: book-title-page(
    series: "TOEFL iBT Writing · 2026",
    institution: "华华留美",
    subtitle: "Write an Email · Write for an Academic Discussion",
    edition: datetime.today().display(),
    logo: image("images/huahua-logo.svg"),
    cover: image("images/book-cover.svg", width: 80%),
    show-cover-author: false,
    copyright: "仅供练习使用 · 题目来自公开考情回忆",
    version-usage: [
      本书为练习资料，不是官方出版物。题目来自公开考情回忆，版权归原作者所有。
    ],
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

#show table: set text(font: ("Fira Sans", "Source Han Sans SC"), size: 9.5pt, weight: "light")

// ---- 前置部分 ----
#show: front-matter

#include "00-使用说明.typ"

// ---- 正文 ----
#show: main-matter

#tableofcontents

#part([#fa-icon("envelope", solid: true, size: 0.8em) 邮件写作（Write an Email）])

#include "01-邮件写作/00-概览.typ"
#include "01-邮件写作/01-校园学业.typ"
#include "01-邮件写作/02-校园生活.typ"
#include "01-邮件写作/03-实习与职业.typ"
#include "01-邮件写作/04-购物与售后.typ"
#include "01-邮件写作/05-旅行与餐饮.typ"
#include "01-邮件写作/06-社区与活动.typ"
#include "01-邮件写作/07-邀请与安排.typ"

#part([#fa-icon("comments", solid: true, size: 0.8em) 学术讨论（Write for an Academic Discussion）])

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
