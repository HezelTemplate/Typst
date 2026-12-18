#import "@local/hezel-templates:0.1.0": gender, tr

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
  // Number of the meeting in the project, `none` to leave it out.
  number: 1,
  project_scope: [Project scope],
  project_name: [Project name],
  // What the meeting should achieve, e.g. [Validate the architecture].
  // `none` to leave it out.
  objective: [TODO],
  seance_date: created,
  start: datetime(hour: 9, minute: 30, second: 0),
  end: datetime(hour: 10, minute: 20, second: 0),
  location_name: "Location name",
  location_street: "Street 1",
  location_locality: "Locality name",
  location_npa: "3333",
  location_room: "Room 101",
  // Link of the video call, `none` to leave it out.
  video_link: "https://example.com/TODO",
)

// ---------- Participants
//
// `role` (e.g. [Supervisor], [Client], [Expert]) is optional.

#let author = profile.author.firstname + " " + profile.author.lastname

#let actors = (
  (
    ..profile.author,
    role: tr(en: [Student], fr: [Étudiant·e]),
    isChairman: true,
    isScribe: true,
    excused: false,
  ),
  (
    firstname: "John",
    lastname: "Doe",
    gender: gender.m,
    role: tr(en: [Supervisor], fr: [Superviseur]),
    isChairman: false,
    isScribe: false,
    excused: false,
  ),
  (
    firstname: "Jane",
    lastname: "Smith",
    gender: gender.f,
    role: tr(en: [Expert], fr: [Experte]),
    isChairman: false,
    isScribe: false,
    excused: true,
  ),
)

// ---------- Agenda items and discussions
//
// The same items as in the agenda, with what was said (`desc`) and, when
// something was decided, the `decision`. Numbered in this order; their start
// time is computed from `start` and the durations, which must fit between
// `start` and `end`.

#let talks = (
  (
    name: tr(
      en: [Approval of the previous minutes],
      fr: [Approbation du PV de la séance précédente],
    ),
    responsible: author,
    duration: 5,
    desc: [-],
  ),
  (
    name: tr(
      en: [Follow-up of the open tasks],
      fr: [Suivi des tâches ouvertes],
    ),
    responsible: author,
    duration: 10,
    desc: [-],
  ),
  (
    name: [TODO],
    responsible: author,
    duration: 20,
    desc: [-],
    decision: [TODO],
  ),
  (
    name: tr(en: [Miscellaneous], fr: [Divers]),
    duration: 5,
    desc: [-],
  ),
  (
    name: tr(en: [Date of the next meeting], fr: [Date de la prochaine séance]),
    duration: 5,
    desc: [-],
  ),
)

// ---------- Actions
//
// `item` (number of the agenda item), `desc`, `date_due` and `status` are
// optional.

#let tasks = (
  (
    item: 3,
    name: [TODO],
    exec: author,
    date_due: none,
    status: tr(en: [Open], fr: [Ouverte]),
  ),
)
