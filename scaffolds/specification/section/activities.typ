#import "@local/hezel-templates:0.1.0": phases, task-list, time-allocation, tr
#import "../data/metadata.typ": project
#import "../data/tasks.typ": tasks
#import "../data/tasks_group.typ": tasksgroups

// ---------- Activities

== #tr(en: [Project Phases], fr: [Phases du projet])

#tr(
  en: [In line with the goal and the suggestions of the client, the following phases (groups of tasks) are defined.],
  fr: [En accord avec l'objectif et les suggestions du mandant, les phases (groupements de tâches) suivantes sont posées.],
)

#phases(tasksgroups)

== #tr(en: [Time Allocation], fr: [Répartition du temps])

#time-allocation(project, tasksgroups, tasks)

== #tr(en: [Tasks], fr: [Tâches])

#task-list(tasksgroups, tasks)
