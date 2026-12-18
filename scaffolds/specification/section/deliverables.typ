#import "@local/hezel-templates:0.1.0": deliverables-table, tr, week-date
#import "../data/metadata.typ": project
#import "../data/deliverables.typ": deliverables

// ---------- Deliverables

#let date(d) = d.display("[day].[month].[year]")

#tr(
  en: [The project lasts #project.duration weeks, from #date(project.date_start) to #date(week-date(project.date_start, project.duration)). The source code is kept in #link(project.git_url). The following deliverables are expected:],
  fr: [Le projet dure #project.duration semaines, du #date(project.date_start) au #date(week-date(project.date_start, project.duration)). Le code source est versionné sur #link(project.git_url). Les livrables suivants sont attendus :],
)

#deliverables-table(project.date_start, deliverables)
