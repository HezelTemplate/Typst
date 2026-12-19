#import "../shared/common.typ": logos, profile, tr
#import "../shared/project.typ": authors, experts, project, supervisors

// Set to the day the document was created by `script/new-project.sh`.
#let created = datetime(year: 2025, month: 1, day: 1)

// ---------- Meeting

#let meeting = (
  lang: profile.lang,
  // Number of the meeting in the project, `none` to leave it out.
  number: 1,
  project_scope: project.scope,
  project_name: project.name,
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
  // Documents to read before the meeting, `()` for none.
  documents: ([TODO],),
)

// ---------- Participants
//
// The persons of shared/project.typ. For someone else, add to `actors` e.g.
// `attendee((firstname: "", lastname: "", gender: "female"), [Client])`.

#let full-name(person) = person.firstname + " " + person.lastname
#let author = full-name(authors.first())

// By full name, as in shared/project.typ.
#let chairman = author
#let scribe = author
#let excused = () // e.g. ("Jane Doe",)

#let attendee(person, role) = (
  ..person,
  role: role,
  isChairman: full-name(person) == chairman,
  isScribe: full-name(person) == scribe,
  excused: full-name(person) in excused,
)

#let actors = (
  ..authors.map(p => attendee(p, tr(en: [Student], fr: [Étudiant·e]))),
  ..supervisors.map(p => attendee(
    p,
    tr(en: [Supervisor], fr: [Superviseur·e]),
  )),
  ..experts.map(p => attendee(p, tr(en: [Expert], fr: [Expert·e]))),
)

#for name in (chairman, scribe, ..excused) {
  assert(
    name in actors.map(full-name),
    message: name + " is not one of the participants",
  )
}

// ---------- Agenda items
//
// Numbered in this order; their start time is computed from `start` and the
// durations, which must fit between `start` and `end`. The recurring items
// can be removed.
//
// After the meeting, for the minutes: what was said (`desc`) and, when
// something was decided, the `decision`. The agenda ignores both.

#let items = (
  (
    title: tr(
      en: [Approval of the previous minutes],
      fr: [Approbation du PV de la séance précédente],
    ),
    responsible: author,
    duration: 5,
  ),
  (
    title: tr(
      en: [Follow-up of the open tasks],
      fr: [Suivi des tâches ouvertes],
    ),
    responsible: author,
    duration: 10,
  ),
  (
    title: [TODO],
    responsible: author,
    duration: 20,
    desc: [TODO],
    decision: [TODO],
  ),
  (title: tr(en: [Miscellaneous], fr: [Divers]), duration: 5),
  (
    title: tr(
      en: [Date of the next meeting],
      fr: [Date de la prochaine séance],
    ),
    duration: 5,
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
