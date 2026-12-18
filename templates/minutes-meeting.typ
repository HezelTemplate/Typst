#import "../common/base-style.typ": apply-doc-base, doc-heading
#import "../common/logos.typ": logo-row
#import "../common/minutes.typ": agenda-table, meeting-details
#import "@preview/linguify:0.5.0": linguify

// Minutes written after a meeting. Same sober look as `minutes-agenda`: black
// text, no colored fills, a single rule under table headers.
#let minutes-meeting(
  minute: (:),
  actors: (),
  talks: (),
  tasks: (),
  logos: (),
  body,
) = apply-doc-base(lang: minute.lang, {
  // `set ... if`, not a set rule inside an `if` block: that one would only
  // apply within the block. The height keeps the logos inside the margin.
  set page(header: {
    set image(height: 1.6cm, fit: "contain")
    logo-row(logos)
  }) if logos.len() > 0
  set page(numbering: "1 / 1")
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

  let date(d) = d.display("[day].[month].[year]")

  // A table with a single rule under its header, its cells not justified.
  let ruled(columns, align, header, ..cells) = {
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

  // The agenda items. `title` is shared with the agenda; `name` is the
  // former field, still accepted.
  let items = talks.map(t => (
    ..t,
    title: t.at("title", default: t.at("name", default: [])),
  ))

  // ---- Content ----

  // A plain block, not a level 1 heading: doc-heading would break the page.
  block(below: 1.2em, text(size: 20pt, weight: "bold")[
    #linguify("meeting_minutes_of") #date(minute.seance_date)
  ])

  text(size: 14pt, minute.project_name)
  linebreak()
  emph(minute.project_scope)

  [== #linguify("meeting_details")]

  meeting-details(minute, actors, items)

  [== #linguify("agenda")]

  agenda-table(minute, items)

  [== #linguify("discussions")]

  // The title stays with the start of its text; a long text can run over
  // the page. The decision is only shown when filled in.
  for (n, talk) in items.enumerate(start: 1) {
    let decision = talk.at("decision", default: none)
    block(below: 1.5em)[
      #set par(first-line-indent: 0pt)
      #block(sticky: true, below: 0.8em, text(weight: "bold")[#n. #talk.title])
      #talk.at("desc", default: none)
      #if decision != none [

        #emph(linguify("decision")): #decision
      ]
    ]
  }

  // Only the items where something was decided; no section if none was.
  let decisions = items
    .enumerate(start: 1)
    .filter(((_, talk)) => talk.at("decision", default: none) != none)
  if decisions.len() > 0 {
    [== #linguify("decisions")]
    ruled(
      (auto, 1fr),
      (right, left),
      (linguify("item_number"), linguify("decision")),
      ..decisions.map(((n, talk)) => ([#n.], talk.decision)).flatten(),
    )
  }

  // `item` is the number of the agenda item the action comes from, `desc`
  // details it, `status` follows it up at the next meeting: all optional.
  if tasks.len() > 0 {
    [== #linguify("actions")]
    ruled(
      (auto, 1fr, auto, auto, auto),
      (right, left, left, left, left),
      (
        linguify("item_number"),
        linguify("action"),
        linguify("responsible"),
        linguify("due_date"),
        linguify("status"),
      ),
      ..tasks
        .map(task => {
          let item = task.at("item", default: none)
          let desc = task.at("desc", default: none)
          let due = task.at("date_due", default: none)
          (
            if item != none [#item.] else [–],
            if desc != none [#task.name \ #text(size: 0.9em, desc)] else {
              task.name
            },
            task.exec,
            if due != none { date(due) } else [–],
            task.at("status", default: []),
          )
        })
        .flatten(),
    )
  }

  body
})
