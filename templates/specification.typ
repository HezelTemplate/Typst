#import "../common/base-style.typ": (
  apply-doc-base, doc-heading, page-decorations,
)
#import "../common/cover-page.typ": title-cover
#import "@preview/linguify:0.5.0": linguify

#let specification(
  report: (:),
  project: (:),
  entities: (),
  authors: (),
  supervisors: (),
  mandants: (),
  experts: (),
  versions: (),
  lang: "fr",
  logos: (),
  body,
) = apply-doc-base(lang: lang, {
  set list(indent: 5pt, spacing: 0.8em, body-indent: 0.4em, marker: (
    [•],
    [◦],
    [⁃],
  ))
  set enum(indent: 5pt, spacing: 0.8em, body-indent: 0.4em)

  // Cover page — shared with `report` via common/cover-page.typ, so the
  // two stay identical. `subtitle` carries the "Cahier des charges"
  // document-type label that's specific to specification.
  {
    title-cover(
      logos: logos,
      title: project.name,
      subtitle: report.name,
      authors: authors,
      supervisors: supervisors,
      experts: experts,
      mandants: mandants,
      entities: entities,
      date: report.date_creation.display("[day].[month].[year]"),
    )
    pagebreak()
  }

  // The cover page is not numbered: the next one is page i (or 1).
  counter(page).update(1)
  set page(numbering: "1", ..page-decorations())
  set list(indent: 2em, tight: true)
  set heading(numbering: "1.1.")
  show heading: doc-heading

  body
})
