// ---------- Imports

#import "@local/hezel-templates:0.1.0": tr, week-date
#import "@preview/timeliney:0.4.0"

#import "../data/metadata.typ": project
#import "../data/tasks_group.typ": tasksgroups
#import "../data/milestones.typ": milestones

// One column per week. The years of the header come from the start date.
#let start = project.date_start
#let weeks = range(project.duration)
#let years = weeks.map(n => week-date(start, n).year())

// ---------- Planning

// Landscape orientation
#set page(flipped: true)

// Special margin for the planning (x : for both left and right), without
// header and footer, which would not fit.
#set page(
  margin: (top: 0.6cm, bottom: 0.6cm, x: 0.5cm),
  header: none,
  footer: none,
)

= Planning

// Gantt diagram
#timeliney.timeline(
  spacing: 2.5pt,
  grid-style: (
    stroke: (
      dash: "dashed",
      thickness: 0.4pt,
      paint: gray,
    ),
  ),
  show-grid: true,
  {
    import timeliney: *

    headerline(..years
      .dedup()
      .map(y => group(([*#y*], years.filter(x => x == y).len()))))
    headerline(group(..weeks.map(n => strong[#tr(en: [W], fr: [S])#(n + 1)])))

    // One bar per phase
    for tg in tasksgroups {
      task(strong(tg.name), (tg.from, tg.to), style: (stroke: 2pt + gray))
    }

    // Display milestone
    for m in milestones {
      milestone(
        at: m.at,
        style: (stroke: (dash: "dashed")),
        align(center, [
          #m.name \
          #week-date(start, m.at).display("[day].[month].[year]")
        ]),
      )
    }
  },
)
