#import "../shared/common.typ": entities, logos, profile, tr
#import "../shared/project.typ": (
  authors, experts, mandants, project, supervisors,
)

// Set to the day the document was created by `script/new-project.sh`.
#let created = datetime(year: 2025, month: 1, day: 1)

// ---------- Metadata

#let metadata = (
  lang: profile.lang,
  // Shown under the title, e.g. [Master thesis (M.Sc.)], [Bachelor thesis
  // (B.Sc.)], [Technical report]. `none` to leave it out.
  type: tr(en: [Technical report], fr: [Rapport technique]),
  ..project,
  date_creation: created,
  date_due: created,
  entities: entities,
  year: "Year",
)

// ---------- Document versions (oldest to newest)

#let versions = (
  (
    version: "0.0",
    date: created,
    changes: [Document creation],
  ),
)
