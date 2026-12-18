#import "../common/base-style.typ": apply-doc-base, doc-heading
#import "../common/logos.typ": logo-row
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

  let time(t) = t.display("[hour]:[minute]")
  let person(a) = {
    [#a.firstname #a.lastname]
    if a.at("role", default: none) != none [ (#a.role)]
  }
  let names(people) = people.map(person).join(", ", default: "–")
  let slot = (agenda.end - agenda.start).minutes()
  let total = items.map(i => i.duration).sum(default: 0)

  assert(
    total <= slot,
    message: "agenda items last "
      + str(total)
      + " min, more than the "
      + str(slot)
      + " min of the meeting",
  )

  // Label on the left, value on the right, no rules. Rows whose
  // value is `none` are left out.
  let details(..rows) = table(
    columns: (auto, 1fr),
    column-gutter: 1.5em,
    inset: (x: 0pt, y: 0.35em),
    stroke: none,
    ..rows.pos().filter(((_, value)) => value != none).flatten(),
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

  let number = agenda.at("number", default: none)
  let link-url = agenda.at("video_link", default: none)
  details(
    (linguify("meeting_number"), if number != none { str(number) }),
    (linguify("meeting_objective"), agenda.at("objective", default: none)),
    (
      linguify("schedule"),
      [#time(agenda.start) – #time(agenda.end) (#total min)],
    ),
    (
      linguify("location"),
      [#agenda.location_name, #agenda.location_street, #agenda.location_npa #agenda.location_locality],
    ),
    (linguify("room"), agenda.location_room),
    (linguify("video_link"), if link-url != none { link(link-url) }),
    (linguify("meeting_chair"), names(actors.filter(a => a.isChairman))),
    (linguify("minute_taker"), names(actors.filter(a => a.isScribe))),
    (
      linguify("expected_participants"),
      names(actors.filter(a => not a.excused)),
    ),
    (linguify("excused"), names(actors.filter(a => a.excused))),
  )

  [== #linguify("agenda")]

  // Start time of each item, from the start of the meeting.
  let starts = items.fold((), (acc, i) => {
    let previous = if acc.len() == 0 { agenda.start } else {
      acc.last().at(0) + duration(minutes: acc.last().at(1))
    }
    acc + ((previous, i.duration),)
  })
  table(
    columns: (auto, 1fr, auto, auto, auto),
    column-gutter: 1.2em,
    inset: (x: 0pt, y: 0.35em),
    stroke: none,
    align: (right, left, left, left, right),
    table.header(
      [*#linguify("item_number")*],
      [*#linguify("item")*],
      [*#linguify("responsible")*],
      [*#linguify("time")*],
      [*#linguify("duration_min")*],
    ),
    table.hline(stroke: 0.6pt),
    ..items
      .zip(starts)
      .enumerate(start: 1)
      .map(((n, (item, (start, _)))) => (
        [#n.],
        item.title,
        item.at("responsible", default: []),
        time(start),
        str(item.duration),
      ))
      .flatten(),
  )

  let documents = agenda.at("documents", default: ())
  if documents.len() > 0 {
    [== #linguify("documents_to_read")]
    list(..documents)
  }

  body
})
