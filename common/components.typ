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

// Revision history, from an array of (version, date, changes) dictionaries.
// Sober by default (one thin rule under the header); `colored: true` gives
// the filled header used by `specification`.
#let versions-table(versions, colored: false) = {
  let frame = (x, y) => (
    left: if x == 1 { 1pt },
    right: if x == 1 { 1pt },
    top: if y == 0 or y == 1 { 2pt },
    bottom: if y == 0 { 2pt } else if y == versions.len() { 0pt } else { 1pt },
  )
  show table.cell.where(y: 0): set text(
    ..if colored { (weight: "medium", size: 13pt, fill: white) } else {
      (weight: "bold")
    },
  )
  table(
    columns: (15%, 15%, 70%),
    align: (x, _) => if x == 2 { horizon } else { center + horizon },
    inset: 8pt,
    fill: if colored { (_, y) => if y == 0 { colors.c3 } },
    stroke: if colored { frame },
    table.header(
      linguify("version"),
      linguify("date"),
      tr(en: [Changes], fr: [Modifications]),
    ),
    ..if not colored { (table.hline(stroke: 0.6pt + black),) },
    ..for v in versions { (v.version, v.date.display(), v.changes) },
  )
}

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
