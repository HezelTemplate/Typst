// Activities of a `specification`: phases (task groups), time and tasks.

#import "colors.typ": colors
#import "utils.typ": tr

#let name-cell(name, ..args) = grid.cell(
  y: 0,
  fill: colors.c3,
  inset: 7pt,
  ..args,
  text(size: 14pt, weight: "medium", fill: white, name),
)

// One block per phase: name, description and deliverable.
#let phases(groups) = for g in groups {
  block(
    breakable: false,
    grid(
      columns: 100%,
      name-cell(g.name),
      grid.cell(y: 1, inset: 7pt, g.desc),
      grid.cell(
        y: 2,
        inset: 7pt,
        [*#tr(en: [Deliverable], fr: [Délivrable])* : #g.deliverable],
      ),
    ),
  )
}

// Workload of the project, then the hours allocated to each phase.
#let time-allocation(project, groups, tasks) = {
  let hours-per-week = calc.floor(
    project.credits * project.hours_per_credit / project.duration,
  )
  tr(
    en: [This #lower(project.scope) is worth #project.credits credits (1 credit equals #project.hours_per_credit hours of work) spread over #project.duration weeks. In addition to the weekly meeting of about 30 minutes between the people involved, the average time allocated to the project is #hours-per-week hours per week. The following time allocation is proposed:],
    fr: [Ce #lower(project.scope) possède un poids de #project.credits crédits (1 crédit équivaut à #project.hours_per_credit heures de travail) étalé sur #project.duration semaines. En plus de la réunion hebdomadaire d'environ 30 minutes entre les différents acteurs du projet, le temps moyen par semaine alloué au projet est de #hours-per-week heures. La répartition suivante du temps est proposée :],
  )

  let hours = groups.map(g => tasks
    .filter(t => t.related_group == g.key)
    .map(t => t.estimated_time)
    .sum(default: 0))
  let last = groups.len() + 1

  show table.cell.where(y: 0): set text(
    weight: "medium",
    size: 13pt,
    fill: white,
  )
  table(
    columns: (70%, 30%),
    inset: 8pt,
    fill: (_, y) => if y == 0 { colors.c3 } else if y == last { colors.c4 },
    stroke: (x, y) => (
      left: if x == 0 { 0pt } else { 1pt },
      right: if x == 0 { 1pt } else { 0pt },
      top: if y == 0 or y == 1 { 2pt },
      bottom: if y == 0 { 2pt } else if y == last { 0pt } else { 1pt },
    ),
    align: (x, y) => if x == 1 { horizon + center } else if y == last {
      right
    } else { horizon },
    table.header([Phases], tr(en: [Allocated hours], fr: [Heures allouées])),
    ..groups.zip(hours).map(((g, h)) => (g.name, str(h))).flatten(),
    [*Total*], [*#str(hours.sum(default: 0))*],
  )
}

// One block per task: name, description, dates, estimated time and phase.
#let task-list(groups, tasks) = for t in tasks {
  block(
    breakable: false,
    grid(
      columns: (16%, 16%, 20%, 48%),
      stroke: (x, y) => (
        left: if calc.odd(x) { 1pt },
        right: if x == 1 { 1pt },
        top: if y == 3 { 1pt },
        bottom: if y == 2 { 1pt },
      ),
      align: (x, y) => if y >= 2 and x != 3 { center } else { left },
      name-cell(t.name, colspan: 4),
      grid.cell(y: 1, colspan: 4, inset: 7pt, t.desc),
      ..(
        tr(en: [*Start date*], fr: [*Date de début*]),
        tr(en: [*End date*], fr: [*Date de fin*]),
        tr(en: [*Estimated time [h]*], fr: [*Temps estimé [h]*]),
        tr(en: [*Related phase*], fr: [*Phase associée*]),
      ).map(grid.cell.with(y: 2, inset: 7pt)),
      ..(
        [#t.date_start.display()],
        [#t.date_end.display()],
        [#t.estimated_time],
        [#groups.filter(g => g.key == t.related_group).map(g => g.name).join()],
      ).map(grid.cell.with(y: 3, inset: 7pt)),
    ),
  )
}
