#import "logos.typ": logo-row
#import "@preview/linguify:0.5.0": linguify

// Shared, sober, conventional title page used identically by `report` and
// `specification` (not style-dependent — same look regardless of `style:`).
// `entities` are (name, section, ...) dictionaries, see profile.toml.
// `subtitle` is for a document-type label under the title (e.g.
// "Cahier des charges" for specification); pass none to omit it.
#let title-cover(
  logos: (),
  title: [],
  subtitle: none,
  authors: (),
  supervisors: (),
  experts: (),
  mandants: (),
  entities: (),
  course: none,
  date: none,
) = {
  set align(center)
  set par(justify: false)
  set text(fill: black)
  show link: set text(fill: blue.darken(60%))

  logo-row(logos)
  v(2em)

  text(size: 30pt, weight: "bold")[#title]
  if subtitle != none {
    v(0.4em)
    text(size: 14pt, style: "italic")[#subtitle]
  }

  v(3em)
  text(size: 12pt)[#linguify("by")]
  linebreak()
  text(size: 13pt)[#for a in authors {
    a.firstname + " " + a.lastname
    if a != authors.last() { ", " }
  }]
  if supervisors.len() > 0 {
    linebreak()
    text(size: 12pt)[#linguify("supervised_by")]
    linebreak()
    text(size: 13pt)[#for s in supervisors {
      s.firstname + " " + s.lastname
      if s != supervisors.last() { ", " }
    }]
  }
  if experts.len() > 0 {
    linebreak()
    text(size: 12pt)[#linguify("assessed_by")]
    linebreak()
    text(size: 13pt)[#for e in experts {
      e.firstname + " " + e.lastname
      if e != experts.last() { ", " }
    }]
  }
  if mandants.len() > 0 {
    linebreak()
    text(size: 12pt)[#linguify("mandated_by")]
    linebreak()
    text(size: 13pt)[#for m in mandants {
      m.firstname + " " + m.lastname + " (" + m.society + ")"
      if m != mandants.last() { ", " }
    }]
  }

  set text(size: 12pt)
  if entities.len() > 0 {
    v(2.5em)
    linguify("submitted_to")
    // One column per entity, like the logos.
    grid(
      columns: (1fr,) * entities.len(),
      column-gutter: 1cm,
      ..entities.map(e => {
        e.name
        if e.section != "" {
          linebreak()
          linguify("faculty_of")
          linebreak()
          e.section
        }
        if e.specialization != "" {
          linebreak()
          e.specialization
        }
      }),
    )
  }
  if course != none { course }

  if date != none {
    v(2em)
    text(size: 12pt)[#date]
  }
}
