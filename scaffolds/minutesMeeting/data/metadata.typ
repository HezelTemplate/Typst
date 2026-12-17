#import "@local/hezel-templates:0.1.0": gender

// Personal details come from profile.toml, at the root of the document.
#let profile = toml("../profile.toml")

// Set to the day the document was created by `script/new-project.sh`.
#let created = datetime(year: 2025, month: 1, day: 1)

// The logos listed in profile.toml, read from assets/logos/.
#let logos = profile.logos.map(f => image(
  "../assets/logos/" + f.split("/").last(),
  width: 100%,
))

// ---------- Meeting

#let minute = (
  lang: profile.lang,
  project_scope: [Project scope],
  project_name: [Project name],
  seance_date: created,
  location_name: "Location name",
  location_street: "Street 1",
  location_locality: "Locality name",
  location_npa: "3333",
  location_room: "Room 101",
  schedule: "09:30 - 10:20",
)

// ---------- Actors

#let actors = (
  (
    ..profile.author,
    isChairman: true,
    isScribe: true,
    excused: false,
  ),
  (
    firstname: "John",
    lastname: "Doe",
    gender: gender.m,
    isChairman: false,
    isScribe: false,
    excused: false,
  ),
)

#let talks = (
  (
    name: [TODO 1],
    desc: [-],
    decision: [-],
    duration: 10,
  ),
  (
    name: [TODO 2],
    desc: [-],
    decision: [-],
    duration: 10,
  ),
  (
    name: [TODO 3],
    desc: [-],
    decision: [-],
    duration: 10,
  ),
)

#let tasks = (
  (
    name: [-],
    desc: [-],
    date_due: created,
    exec: [#profile.author.firstname #profile.author.lastname],
  ),
)
