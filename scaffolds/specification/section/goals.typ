#import "@local/hezel-templates:0.1.0": ruled-table, tr

// ---------- Goals

== #tr(en: [Project Goal], fr: [Objectif du projet])

TODO

== #tr(en: [Specific Objectives], fr: [Objectifs spécifiques])

// TODO: make each objective SMART: Specific, Measurable, Achievable,
// Relevant and Time-bound. Write "the API answers in under 200 ms for 95 % of
// the requests" rather than "the API is fast".
// TODO: rank them with MoSCoW: Must (mandatory), Should (desirable), Could
// (optional), Won't (left out this time). The project is assessed against
// the mandatory ones.

#let must = tr(en: [Must], fr: [Obligatoire])
#let should = tr(en: [Should], fr: [Souhaitable])
#let could = tr(en: [Could], fr: [Optionnel])

#ruled-table(
  (auto, 1fr, auto),
  (right, left, left),
  (
    [No.],
    tr(en: [Objective], fr: [Objectif]),
    tr(en: [Priority], fr: [Priorité]),
  ),
  [1],
  [TODO],
  must,
  [2],
  [TODO],
  should,
  [3],
  [TODO],
  could,
)

== #tr(en: [Suggestions of the Client], fr: [Suggestions du mandant])

TODO
