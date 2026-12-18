#import "../common/base-style.typ": (
  apply-doc-base, doc-heading, page-decorations,
)
#import "../common/cover-page.typ": title-cover
#import "@preview/linguify:0.5.0": linguify

// Unnumbered chapter, left out of the table of contents, for the front
// matter (Revision History, Abstract, Glossary...). Styled like the other
// chapters, and shown in the running header of its pages.
#let chapter-header(title) = heading(
  level: 1,
  numbering: none,
  outlined: false,
  title,
)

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
      experts: experts,
      mandants: mandants,
      entities: metadata.entities,
      date: metadata.date_creation.display(),
    )
    pagebreak()
  }

  // The cover page is not numbered: the next one is page i (or 1).
  counter(page).update(1)
  set page(numbering: "1", ..page-decorations())
  set heading(numbering: "1.1.")
  show heading: doc-heading

  body
})
