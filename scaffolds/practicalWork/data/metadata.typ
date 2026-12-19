#import "../shared/common.typ": entities, logos, profile, tr
#import "../shared/project.typ": authors, project

// Set to the day the document was created by `script/new-project.sh`.
#let created = datetime(year: 2025, month: 1, day: 1)

// ---------- Metadata

#let metadata = (
  lang: profile.lang,
  // Shown under the title, e.g. [Master thesis (M.Sc.)], [Bachelor thesis
  // (B.Sc.)], [Technical report]. `none` to leave it out.
  type: tr(en: [Practical work], fr: [Travail pratique]),
  ..project,
  course: "Course Name",
  date_creation: created,
  date_due: created,
  entities: entities,
)
