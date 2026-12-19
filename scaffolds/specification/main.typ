#import "@local/hezel-templates:0.1.0": linguify, specification, versions-table
#import "@preview/glossarium:0.5.6": make-glossary, register-glossary
#import "./data/metadata.typ": (
  authors, entities, experts, logos, mandants, project, report, supervisors,
  versions,
)
#import "shared/glossary.typ": glossary, glossary-table
#import "shared/references.typ": references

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

#show: make-glossary
#register-glossary(glossary)

// ---------- Revision History

= #linguify("table_versions") <table_versions>
#versions-table(versions)

// ---------- Table of Contents

#pagebreak()
#include "section/table_contents.typ"

// ---------- Context

#pagebreak()
= #linguify("context") <context>
#include "section/context.typ"

// ---------- Goals

#pagebreak()
= #linguify("goals") <goals>
#include "section/goals.typ"

// ---------- Scope

#pagebreak()
= #linguify("scope") <scope>
#include "section/scope.typ"

// ---------- Constraints

#pagebreak()
= #linguify("constraints") <constraints>
#include "section/constraints.typ"

// ---------- Deliverables

#pagebreak()
= #linguify("deliverables") <deliverables>
#include "section/deliverables.typ"

// ---------- Activities

#pagebreak()
= #linguify("activities") <activities>
#include "section/activities.typ"

// ---------- Planning

#pagebreak()
#include "section/planning.typ"

// ---------- Risks

#pagebreak()
= #linguify("risks") <risks>
#include "section/risks.typ"

// ---------- Approval

#pagebreak()
= #linguify("approval") <approval>
#include "section/validation.typ"

// ---------- Glossary (terms in shared/glossary.typ, only those cited)

#if glossary.len() > 0 {
  pagebreak()
  [= #linguify("glossary") <glossary>]
  glossary-table
}

// ---------- References, title left out when nothing is cited

#context if query(cite).len() > 0 {
  pagebreak()
  [= #linguify("table_references") <table_references>]
}
#references
