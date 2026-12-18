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

// ---------- Report

#let report = (
  name: tr(en: [Specification], fr: [Cahier des charges]),
  lang: profile.lang,
  date_creation: created,
  date_due: created,
)

// ---------- Project

#let project = (
  scope: tr(
    en: [Semester/bachelor project / Other],
    fr: [Projet de semestre/bachelor / Autre],
  ),
  name: tr(en: [Project title], fr: [Titre du projet]),
  git_url: "https://example.com/",
  duration: 18, // weeks
  credits: 4,
  hours_per_credit: 30,
)

// ---------- Persons

#let authors = (profile.author,)

#let supervisors = (
  (firstname: "John", lastname: "Doe", gender: gender.m),
)

#let experts = (
  (firstname: "Jane", lastname: "Doe", gender: gender.f),
)

// Who mandated the project, if anyone. Left empty, the cover page skips it:
// (firstname: "", lastname: "", gender: gender.m, society: "", url: ""),
#let mandants = ()

// ---------- Document versions (oldest to newest)

#let versions = (
  (
    version: "0.0",
    date: created,
    changes: tr(en: [Document creation], fr: [Création du document]),
  ),
)
