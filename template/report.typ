// template/report.typ (Pandoc 3.x + Typst 0.12+)
#let lang = "$if(lang)$$lang$$else$zh$endif$"

#set page(
  paper: "a4",
  margin: (x: 2.3cm, y: 2.4cm),
  numbering: "1",
  number-align: center,
)

#set text(
  font: ("New Computer Modern", "Noto Serif CJK SC", "Songti SC", "SimSun"),
  size: 10.5pt,
  lang: lang,
)

#set par(justify: true, leading: 0.72em, spacing: 1.1em)
#set heading(numbering: "1.1")
#show heading: set block(above: 1.5em, below: 0.8em)
#show heading.where(level: 1): set text(size: 13pt, weight: "bold")
#show heading.where(level: 2): set text(size: 11.5pt, weight: "bold")

// 兼容 Pandoc 内置元素
#let horizontalrule = line(length: 100%, stroke: 0.5pt + luma(180))
#let blockquote(body) = block(
  inset: (left: 1em, y: 0.3em),
  stroke: (left: 2pt + luma(180)),
  body,
)

// 表格：三线表 + 紧凑字号 + 允许跨页不断裂表头
#set table(stroke: none, inset: (x: 5pt, y: 4.5pt), align: left + horizon)
#show table: it => {
  set text(size: 8.5pt)
  block(breakable: true, it)
}

// 图片与图注：居中、限宽、防跨页分离
#show figure: set block(breakable: false, above: 1.2em, below: 1.2em)
#show figure.caption: set text(size: 9pt, fill: luma(60))

// 自动编号定理环境
#let thm-counter = counter("theorem")
#let conj-counter = counter("conjecture")

#let make-env(label-zh, label-en, cnt, title: "", body) = {
  let prefix = if lang == "en" { label-en } else { label-zh }
  let open-p = if lang == "en" { " (" } else { "（" }
  let close-p = if lang == "en" { ")" } else { "）" }
  block(width: 100%, above: 1em, below: 1em, breakable: true)[
    #if cnt != none { cnt.step() }
    *#prefix#if cnt != none { [ #context cnt.display()] }#if title != "" { [#open-p#title#close-p] }.* #body
  ]
}

#let theorem(title: "", body) = make-env("定理", "Theorem", thm-counter, title: title, body)
#let corollary(title: "", body) = make-env("推论", "Corollary", thm-counter, title: title, body)
#let lemma(title: "", body) = make-env("引理", "Lemma", thm-counter, title: title, body)
#let conjecture(title: "", body) = make-env("开放猜想", "Open Conjecture", conj-counter, title: title, body)
#let remark(title: "", body) = make-env("注", "Remark", none, title: title, body)

#let proof(title: "", body) = {
  let label = if lang == "en" { "Proof" } else { "证明" }
  let open-p = if lang == "en" { " (" } else { "（" }
  let close-p = if lang == "en" { ")" } else { "）" }
  block(width: 100%, above: 0.6em, below: 1.1em, breakable: true)[
    _#label#if title != "" { [#open-p#title#close-p] }._ #body #h(1fr) #box(stroke: 0.6pt, width: 0.55em, height: 0.55em)
  ]
}

#let disclosure(title: "", body) = block(
  width: 100%,
  fill: luma(247),
  stroke: (left: 2.5pt + luma(140)),
  inset: 10pt,
  radius: 2pt,
  above: 1em,
  below: 1.2em,
)[
  #set text(size: 9pt)
  #if title != "" { [*#title* \ ] }
  #body
]

// 标题区
#align(center)[
  #text(size: 16pt, weight: "bold")[$title$] \
  #v(0.5em)
  $if(author)$#text(size: 11pt)[$for(author)$$author$$sep$, $endfor$] \ $endif$
  $if(subtitle)$#text(size: 9.5pt, fill: luma(80))[$subtitle$] \ $endif$
  $if(repo)$#text(size: 8.5pt, fill: rgb("#0366d6"))[#link("$repo$")[$repo$]] \ $endif$
  $if(date)$#text(size: 9pt, fill: luma(90))[$date$$if(version)$ · $version$$endif$] $endif$
]
#v(0.8em)

$if(abstract)$
#block(inset: (x: 1.2em, y: 0.6em))[
  #set text(size: 9.5pt)
  #align(center)[*#if lang == "en" { "Abstract" } else { "摘要" }*]
  #v(0.3em)
  $abstract$
]
#v(0.6em)
$endif$

$body$
