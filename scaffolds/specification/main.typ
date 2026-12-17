#import "@local/hezel-templates:0.1.0": linguify, specification, versions-table
#import "./data/metadata.typ": (
  authors, entities, experts, logos, mandants, project, report, supervisors,
  versions,
)

#show: specification.with(
  report: report,
  lang: report.lang,
  project: project,
  entities: entities,
  authors: authors,
  supervisors: supervisors,
  mandants: mandants,
  experts: experts,
  versions: versions,
  logos: logos,
)

// ---------- Revision History

= #linguify("table_versions") <table_versions>
#versions-table(versions, colored: true)

// ---------- Table of Contents

#pagebreak()
#include "section/table_contents.typ"

// ---------- Glossary

#pagebreak()
= #linguify("glossary") <glossary>
#include "bibliography/glossary.typ"

// ---------- Context

#pagebreak()
= #linguify("context") <context>
#include "section/context.typ"

// ---------- Goals

#pagebreak()
= #linguify("goals") <goals>
#include "section/goals.typ"

// ---------- Activities

#pagebreak()
= #linguify("activities") <activities>
#include "section/activities.typ"

// ---------- Planning

#pagebreak()
#include "section/planning.typ"

// ---------- References

#pagebreak()
= #linguify("table_references") <table_references>
#include "section/table_references.typ"

// ---------- Table of Figures

#pagebreak()
= #linguify("table_illustrations") <table_illustrations>
#include "section/table_illustrations.typ"
