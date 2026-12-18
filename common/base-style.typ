// Sober, black-on-white, conventional document style used by report,
// practical-work and specification: no colored fills, numbered headings,
// justified paragraphs with first-line indent.
//
// (There used to be a second, colored "hezel" style selectable via a
// `style:` parameter — it's been retired and archived under archive/
// styles/hezel.typ. minutes-meeting/minutes-agenda still use that look,
// but inline, not through this file.)

#import "utils.typ": french-spacing
#import "@preview/linguify:0.5.0": set-database

#let apply-doc-base(lang: "en", body) = {
  set page(
    flipped: false,
    margin: (bottom: 2.5cm, top: 2.5cm, x: 2.5cm),
    paper: "a4",
  )
  set text(
    // Libertinus Serif ships with Typst: the fallback where Times New Roman
    // is not installed.
    font: ("Times New Roman", "Libertinus Serif"),
    lang: lang,
    region: "ch",
    size: 12pt,
    weight: "regular",
    fill: black,
  )
  // Paragraphs are marked by their indent only, not by extra space.
  set par(first-line-indent: 1.5em, justify: true, leading: 1em, spacing: 1em)
  show link: set text(fill: blue.darken(60%))
  show: french-spacing
  set-database(toml("lang.toml"))
  body
}

#let default-level3(it) = {
  set text(size: 12pt, weight: "bold", style: "italic", fill: black)
  it
}

#let doc-heading(it, level3: default-level3) = {
  if it.level == 1 [
    #pagebreak(weak: true)
    #v(1em)
    #set align(left)
    #set text(size: 20pt, weight: "bold", fill: black)
    #it
    #v(1em)
  ] else if it.level == 2 [
    #v(1em)
    #set text(size: 14pt, weight: "bold", fill: black)
    #it
    #v(0.4em)
  ] else if it.level == 3 {
    v(0.8em)
    level3(it)
    v(0.2em)
  }
}

// Header and footer of every page after the cover. Header: document title on
// the left, current chapter on the right, hidden on the page a chapter starts.
// Footer: authors on the left, page number on the right.
#let page-decorations(title: [], authors: ()) = (
  header: context {
    let chapters = query(heading.where(level: 1))
    if chapters.any(h => h.location().page() == here().page()) { return }
    let before = chapters.filter(h => h.location().page() < here().page())
    let chapter = if before.len() > 0 {
      let h = before.last()
      if h.numbering != none {
        numbering(h.numbering, counter(heading).at(h.location()).first())
        [ ]
      }
      h.body
    }
    set text(size: 10pt)
    grid(
      columns: (1fr, auto),
      column-gutter: 1em,
      title, chapter,
    )
    v(-0.6em)
    line(length: 100%, stroke: 0.4pt)
  },
  footer: context {
    set text(size: 10pt)
    grid(
      columns: (1fr, auto),
      authors.map(a => [#a.firstname #a.lastname]).join(", "),
      counter(page).display("1/1", both: true),
    )
  },
)
