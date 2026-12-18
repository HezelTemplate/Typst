#import "../common/base-style.typ": (
  apply-doc-base, doc-heading, page-decorations,
)
#import "../common/cover-page.typ": title-cover
#import "@preview/linguify:0.5.0": linguify

// Same visual treatment as a level-1 heading (see doc-heading in
// common/base-style.typ), for manually-inserted chapter titles that are
// excluded from the numbered heading/TOC flow (Revision History,
// Executive Summary, Glossary, Annexes...).
#let chapter-header(title) = {
  v(1em)
  set align(left)
  text(size: 20pt, weight: "bold", fill: black, title)
  v(1em)
}

#let report(
  metadata: (:),
  authors: (),
  supervisors: (),
  experts: (),
  mandants: (),
  versions: (),
  logos: (),
  body,
) = apply-doc-base(lang: metadata.lang, {
  set list(indent: 5pt, spacing: 0.8em, body-indent: 0.4em, marker: (
    [•],
    [◦],
    [⁃],
  ))
  set enum(indent: 5pt, spacing: 0.8em, body-indent: 0.4em)

  // Cover page — shared with `specification` via common/cover-page.typ, so
  // the two stay identical.
  {
    title-cover(
      logos: logos,
      title: metadata.name,
      subtitle: metadata.at("type", default: none),
      authors: authors,
      supervisors: supervisors,
      mandants: mandants,
      entities: metadata.entities,
      date: metadata.date_creation.display(),
    )
    pagebreak()
  }

  set page(
    numbering: "1/1",
    ..page-decorations(title: metadata.name, authors: authors),
  )
  set heading(numbering: "1.1.")
  show heading: doc-heading

  body
})
