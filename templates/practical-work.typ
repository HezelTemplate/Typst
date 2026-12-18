#import "../common/base-style.typ": (
  apply-doc-base, doc-heading, page-decorations,
)
#import "../common/cover-page.typ": title-cover
#import "@preview/linguify:0.5.0": linguify

#let practical-work(
  metadata: (:),
  authors: (),
  logos: (),
  body,
) = apply-doc-base(lang: metadata.lang, {
  set list(indent: 5pt, spacing: 0.8em, body-indent: 0.4em, marker: (
    [•],
    [◦],
    [⁃],
  ))
  set enum(indent: 5pt, spacing: 0.8em, body-indent: 0.4em)

  // Cover page — identical to `report`/`specification` (common/cover-
  // page.typ), the only differences being the course name appended after
  // the entities, and the submission date + repository URL added after the
  // creation date.
  {
    title-cover(
      logos: logos,
      title: metadata.name,
      subtitle: metadata.at("type", default: none),
      authors: authors,
      entities: metadata.entities,
      course: metadata.course,
      date: [
        #linguify("date_creation") : #metadata.date_creation.display()
        #linebreak()
        #linguify("date_rendu") : #metadata.date_due.display()
        #linebreak()
        #linguify("repository_uri") : #link(metadata.git_url)[#metadata.git_url]
      ],
    )
    pagebreak()
  }

  // The cover page is not numbered: the next one is page i (or 1).
  counter(page).update(1)
  set page(numbering: "1", ..page-decorations(authors: authors))
  set heading(numbering: "1.1.")
  show heading: doc-heading

  body
})
