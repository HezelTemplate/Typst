#import "@local/hezel-templates:0.1.0": tr

// ---------- Deliverables

// `at` is the due week, counted from 0 at `project.date_start`: the due date
// is computed from it.
#let deliverables = (
  (name: tr(en: [Specification], fr: [Cahier des charges]), at: 2),
  (
    name: tr(en: [Intermediate presentation], fr: [Présentation intermédiaire]),
    at: 9,
  ),
  (
    name: tr(en: [Report and source code], fr: [Rapport et code source]),
    at: 18,
  ),
  (
    name: tr(en: [Final presentation and demo], fr: [Défense et démonstration]),
    at: 18,
  ),
)
