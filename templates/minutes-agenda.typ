#import "../common/base-style.typ": apply-doc-base, doc-heading
#import "../common/logos.typ": logo-row
#import "../common/minutes.typ": agenda-table, meeting-details
#import "@preview/linguify:0.5.0": linguify

// Agenda sent before a meeting, on a single page. Same sober look as
// `report`: black text, no colored fills, a single rule under table headers.
// Optional fields (number, video link, objective, documents, roles) are only
// shown when filled in.
#let minutes-agenda(
  agenda: (:),
  actors: (),
  items: (),
  logos: (),
  body,
) = apply-doc-base(lang: agenda.lang, {
  set page(numbering: "1")
  set list(indent: 5pt, spacing: 0.8em, body-indent: 0.4em, marker: (
    [•],
    [◦],
    [⁃],
  ))
  show heading: doc-heading
  // Section titles with a thin rule under them, so they stand apart from the
  // labels of the tables.
  show heading.where(level: 2): it => block(
    above: 1.8em,
    below: 0.9em,
    width: 100%,
    inset: (bottom: 0.25em),
    stroke: (bottom: 0.5pt),
    text(size: 14pt, weight: "bold", it.body),
  )

  // ---- Content ----

  // The agenda must fit on one page: otherwise, a warning on top of it.
  // (Not an assert: the page count is only final after layout.)
  context if counter(page).final().first() > 1 {
    place(top, dy: -1.5cm, text(fill: red, weight: "bold")[
      This agenda does not fit on one page: shorten it.
    ])
  }

  if logos.len() > 0 {
    set image(height: 1.6cm, fit: "contain")
    logo-row(logos)
    v(1em)
  }

  // A plain block, not a level 1 heading: doc-heading would break the page
  // after the logos.
  block(below: 1.2em, text(size: 20pt, weight: "bold")[
    #linguify("meeting_agenda_of") #agenda.seance_date.display(
      "[day].[month].[year]",
    )
  ])

  text(size: 14pt, agenda.project_name)
  linebreak()
  emph(agenda.project_scope)

  [== #linguify("meeting_details")]

  meeting-details(agenda, actors, items)

  [== #linguify("agenda")]

  agenda-table(agenda, items)

  let documents = agenda.at("documents", default: ())
  if documents.len() > 0 {
    [== #linguify("documents_to_read")]
    list(..documents)
  }

  body
})
