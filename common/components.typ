// Building blocks used by the body of the documents.

#import "colors.typ": colors
#import "utils.typ": tr
#import "@preview/linguify:0.5.0": linguify

// Highlighted box, e.g. for the question being answered.
#let question-box(body) = rect(
  fill: colors.c4,
  radius: 6pt,
  inset: 8pt,
  stroke: none,
  width: 100%,
  body,
)

// The sober table of every document: italic header over a thin grey rule,
// no other rules nor fills, cells not justified.
#let ruled-table(columns, align, header, ..cells) = {
  set par(justify: false)
  table(
    columns: columns,
    column-gutter: 1.2em,
    inset: (x: 0pt, y: 0.35em),
    stroke: none,
    align: align,
    table.header(..header.map(emph)),
    table.hline(stroke: 0.4pt + gray),
    ..cells,
  )
}

// Revision history, from an array of (version, date, changes) dictionaries.
#let versions-table(versions) = ruled-table(
  (auto, auto, 1fr),
  left,
  (
    linguify("version"),
    linguify("date"),
    tr(en: [Changes], fr: [Modifications]),
  ),
  ..for v in versions {
    (v.version, v.date.display("[day].[month].[year]"), v.changes)
  },
)

// Two-column list of acronyms, from an array of (acronym, meaning) pairs.
#let acronyms-table(acronyms) = {
  show table.cell.where(x: 0): strong
  table(
    columns: (20%, 80%),
    stroke: none,
    inset: 6pt,
    align: left,
    ..acronyms.flatten(),
  )
}

// Appendices, written as level-2 headings under the unnumbered "Appendices"
// heading and numbered A., B.... (A.1. for level 3), whatever came before.
#let appendix(body) = {
  counter(heading).update(0)
  set heading(
    supplement: linguify("appendice"),
    numbering: (..n) => {
      let n = n.pos()
      if n.len() == 1 { numbering("1.", ..n) } else {
        numbering("A.1.", ..n.slice(1))
      }
    },
  )
  body
}
