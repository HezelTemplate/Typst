// ---------- Phases

// `from` and `to` are week numbers, counted from 0 at `project.date_start`,
// up to `project.duration`. They place the phase on the Gantt chart.
#let tasksgroups = (
  (
    key: 1,
    name: [Phase 1],
    desc: [TODO],
    deliverable: [TODO],
    from: 0,
    to: 9,
  ),
  (
    key: 2,
    name: [Phase 2],
    desc: [TODO],
    deliverable: [TODO],
    from: 9,
    to: 18,
  ),
)
