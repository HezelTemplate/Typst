// Building blocks of a `specification`: phases, deliverables, risks and
// signatures. Same sober look as the other documents: no fills, thin grey
// rules.

#import "components.typ": ruled-table
#import "utils.typ": tr

#let date(d) = d.display("[day].[month].[year]")

// Date of week `n` of the project, counted from 0 at `start`.
#let week-date(start, n) = start + duration(weeks: n)

// Title of a phase, kept with the start of its text.
#let item-title(name) = block(
  sticky: true,
  below: 0.8em,
  text(weight: "bold", name),
)

// One block per phase: name, description and deliverable.
#let phases(groups) = for g in groups {
  block(above: 1.5em, below: 1.5em)[
    #set par(first-line-indent: 0pt)
    #item-title(g.name)
    #g.desc

    #emph(tr(en: [Deliverable], fr: [Livrable])): #g.deliverable
  ]
}

// Deliverables with their due week and its date, from the project start.
#let deliverables-table(start, deliverables) = ruled-table(
  (1fr, auto, auto),
  (left, right, left),
  (
    tr(en: [Deliverable], fr: [Livrable]),
    tr(en: [Week], fr: [Semaine]),
    tr(en: [Due date], fr: [Échéance]),
  ),
  ..for d in deliverables {
    (d.name, str(d.at), date(week-date(start, d.at)))
  },
)

// Risks with their probability, impact and planned mitigation.
#let risks-table(risks) = ruled-table(
  (1fr, auto, auto, 1fr),
  (left, left, left, left),
  (
    tr(en: [Risk], fr: [Risque]),
    tr(en: [Probability], fr: [Probabilité]),
    [Impact],
    tr(en: [Mitigation], fr: [Mesure]),
  ),
  ..for r in risks { (r.risk, r.probability, r.impact, r.mitigation) },
)

// One signature block per person, two per row. `groups` pairs a role with
// its people: `((role, persons), ...)`. Empty groups are skipped.
#let signatures(groups) = {
  let field(label) = [
    #label #box(
      width: 1fr,
      stroke: (bottom: 0.4pt + gray),
      outset: (
        bottom: 2pt,
      ),
    )
  ]
  let cells = ()
  for (role, persons) in groups {
    for p in persons {
      let society = p.at("society", default: "")
      cells.push(block(breakable: false, width: 100%)[
        #set par(first-line-indent: 0pt, justify: false)
        #emph(role) \
        #p.firstname #p.lastname#if society != "" [ (#society)]
        #v(1.5em)
        #field(tr(en: [Place and date:], fr: [Lieu et date:]))
        #v(1.5em)
        #field([Signature:])
      ])
    }
  }
  grid(columns: (1fr, 1fr), column-gutter: 2.5em, row-gutter: 3em, ..cells)
}
