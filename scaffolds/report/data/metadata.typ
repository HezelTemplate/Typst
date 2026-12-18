#import "@local/hezel-templates:0.1.0": gender, tr

// Personal details come from profile.toml, at the root of the document.
#let profile = toml("../profile.toml")

// Set to the day the document was created by `script/new-project.sh`.
#let created = datetime(year: 2025, month: 1, day: 1)

// The entities this document names, from profile.toml: remove those it
// doesn't concern, e.g. `profile.entities.slice(0, 1)`.
#let entities = profile.entities

// Their logos, read from assets/logos/, in the same order.
#let logos = (
  entities
    .filter(e => e.at("logo", default: "") != "")
    .map(e => image("../assets/logos/" + e.logo.split("/").last(), width: 100%))
)

// ---------- Metadata

#let metadata = (
  lang: profile.lang,
  // Shown under the title, e.g. [Master thesis (M.Sc.)], [Bachelor thesis
  // (B.Sc.)], [Technical report]. `none` to leave it out.
  type: tr(en: [Technical report], fr: [Rapport technique]),
  scope: "Scope",
  name: "Project's name",
  git_url: "https://gitlab-url.com",
  date_creation: created,
  date_due: created,
  entities: entities,
  year: "Year",
)

// ---------- Persons

#let authors = (profile.author,)

#let supervisors = (
  (firstname: "John", lastname: "Doe", gender: gender.m),
  (firstname: "Jane", lastname: "Doe", gender: gender.f),
)

#let experts = (
  (firstname: "John", lastname: "Doe", gender: gender.m),
  (firstname: "Jane", lastname: "Doe", gender: gender.f),
)

// Company/organization that mandated the project, if any — leave empty
// () if there is none, the cover page skips the section entirely.
#let mandants = ()

// ---------- Document versions (oldest to newest)

#let versions = (
  (
    version: "0.0",
    date: created,
    changes: [Document creation],
  ),
)
