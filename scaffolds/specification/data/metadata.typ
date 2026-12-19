#import "../shared/common.typ": entities, logos, profile, tr
#import "../shared/project.typ": (
  authors, experts, mandants, project, supervisors,
)

// Set to the day the document was created by `script/new-project.sh`.
#let created = datetime(year: 2025, month: 1, day: 1)

// ---------- Report

#let report = (
  name: tr(en: [Specification], fr: [Cahier des charges]),
  lang: profile.lang,
  date_creation: created,
)

// ---------- Project

#let project = (
  ..project,
  // Monday of the first week: the planning and the due dates start here.
  date_start: datetime(year: 2025, month: 9, day: 15),
  duration: 18, // weeks
)

// ---------- Document versions (oldest to newest)

#let versions = (
  (
    version: "0.0",
    date: created,
    changes: tr(en: [Document creation], fr: [Création du document]),
  ),
)
