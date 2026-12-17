#import "@local/hezel-templates:0.1.0": tr

// Personal details come from profile.toml, at the root of the document.
#let profile = toml("../profile.toml")

// Set to the day the document was created by `script/new-project.sh`.
#let created = datetime(year: 2025, month: 1, day: 1)

// The logos listed in profile.toml, read from assets/logos/.
#let logos = profile.logos.map(f => image(
  "../assets/logos/" + f.split("/").last(),
  width: 100%,
))

// ---------- Metadata

#let metadata = (
  lang: profile.lang,
  // Shown under the title, e.g. [Master thesis (M.Sc.)], [Bachelor thesis
  // (B.Sc.)], [Technical report]. `none` to leave it out.
  type: tr(en: [Practical work], fr: [Travail pratique]),
  scope: "Scope",
  name: "Practical Work Name",
  course: "Course Name",
  git_url: "https://gitlab-url.com",
  date_creation: created,
  date_due: created,
  entities: profile.entities,
)

// ---------- Persons

#let authors = (profile.author,)
