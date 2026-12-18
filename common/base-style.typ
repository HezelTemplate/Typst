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

// Header and footer, following the academic convention (LaTeX report and
// book classes). Pages before the first numbered chapter (abstract,
// acknowledgements, table of contents...) are numbered i, ii, iii...; the
// document resets the page counter to 1 before its first numbered chapter.
// Header: current chapter on the left, current section on the right, none
// on the page a chapter starts. Footer: page number, centered. With
// `authors`, as for a student's work: authors on the left, "3 / 12" on the
// right, so that each printed page can be traced back to its author.
#let page-decorations(authors: none) = {
  let number(h) = if h.numbering != none {
    numbering(h.numbering, ..counter(heading).at(h.location()))
    [ ]
  }
  (
    header: context {
      let page = here().page()
      let chapters = query(heading.where(level: 1))
      if chapters.any(h => h.location().page() == page) { return }
      let before = chapters.filter(h => h.location().page() < page)
      if before.len() == 0 { return }
      let chapter = before.last()
      // The first section starting on this page, else the last one before.
      let sections = query(heading.where(level: 2)).filter(h => (
        h.location().page() >= chapter.location().page()
          and h.location().page() <= page
      ))
      let on-page = sections.filter(h => h.location().page() == page)
      let section = if on-page.len() > 0 { on-page.first() } else {
        sections.at(-1, default: none)
      }
      set text(size: 10pt)
      grid(
        columns: (1fr, auto),
        column-gutter: 1em,
        [#number(chapter)#chapter.body],
        if section != none [#number(section)#section.body],
      )
      v(-0.6em)
      line(length: 100%, stroke: 0.4pt)
    },
    footer: context {
      let main = query(heading.where(level: 1)).filter(h => h.numbering != none)
      let roman = (
        main.len() > 0 and here().page() < main.first().location().page()
      )
      set text(size: 10pt)
      if authors == none {
        align(center, counter(page).display(if roman { "i" } else { "1" }))
      } else {
        grid(
          columns: (1fr, auto),
          authors.map(a => [#a.firstname #a.lastname]).join(", "),
          counter(page).display("1 / 1", both: true),
        )
      }
    },
  )
}
