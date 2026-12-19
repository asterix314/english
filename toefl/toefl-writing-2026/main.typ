// ============================================================================
// main.typ —— 入口文件
// 编译：typst compile main.typ
// ============================================================================

#import "globals.typ": *

#show: simple-theme.with(
  aspect-ratio: "16-9",
  header: header-left,
  header-right: header-right,
  footer: footer-left,
  subslide-preamble: title-preamble,
  config-common(new-section-slide-fn: none, enable-pdfpc: true),
  config-colors(primary: navy, neutral-darkest: ink),
  config-page(margin: (x: 34pt, y: 26pt)),
)

// ---- 全局排版 ----
#set text(font: zh-font, size: 14pt, fill: ink, lang: "zh")
#set par(leading: 0.6em)
#set list(indent: 1.1em, body-indent: 0.5em, spacing: 4pt)
#set enum(indent: 1.1em, body-indent: 0.5em, spacing: 4pt)
#show link: set text(fill: blue)

// ---- 正文 ----
#include "sections/00-intro.typ"
#include "sections/01-overview.typ"
#include "sections/02-build-a-sentence.typ"
#include "sections/03-write-an-email.typ"
#include "sections/04-academic-discussion.typ"
#include "sections/05-practice.typ"
#include "sections/06-closing.typ"
