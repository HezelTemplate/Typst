// ---------- Imports

#import "@local/hezel-templates:0.1.0": tr
#import "./metadata.typ": project

// ---------- Tasks

#let hours_per_weeks = calc.floor(
  project.credits * project.hours_per_credit / project.duration,
)

#let tasks = (
  (
    name: tr(en: [Task 1], fr: [Tâche 1]),
    desc: [#lorem(50)],
    date_start: datetime(year: 2024, month: 09, day: 16),
    date_end: datetime(year: 2024, month: 09, day: 16),
    from: 0,
    to: 9,
    estimated_time: calc.floor((9 - 0) * hours_per_weeks),
    related_group: 1,
  ),
  (
    name: tr(en: [Task 2], fr: [Tâche 2]),
    desc: [#lorem(50)],
    date_start: datetime(year: 2024, month: 09, day: 16),
    date_end: datetime(year: 2024, month: 09, day: 18),
    from: 9,
    to: 19,
    estimated_time: calc.floor((19 - 9) * hours_per_weeks),
    related_group: 2,
  ),
)
