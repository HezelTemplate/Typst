#import "@preview/linguify:0.5.0": linguify

// Shared by `minutes-agenda` and `minutes-meeting`: the meeting details and
// the agenda table, so both documents show the same information.

#let time(t) = t.display("[hour]:[minute]")

// "Firstname Lastname (role)", the role only when given.
#let person(a) = {
  [#a.firstname #a.lastname]
  if a.at("role", default: none) != none [ (#a.role)]
}

#let names(people) = people.map(person).join(", ", default: "–")

// Total duration of the items, which must fit between `meeting.start` and
// `meeting.end`.
#let items-total(meeting, items) = {
  let slot = (meeting.end - meeting.start).minutes()
  let total = items.map(i => i.duration).sum(default: 0)
  assert(
    total <= slot,
    message: "agenda items last "
      + str(total)
      + " min, more than the "
      + str(slot)
      + " min of the meeting",
  )
  total
}

// Label on the left, value on the right, no rules. Optional fields (number,
// objective, video link) are left out when `none`.
#let meeting-details(meeting, actors, items) = {
  let total = items-total(meeting, items)
  let number = meeting.at("number", default: none)
  let link-url = meeting.at("video_link", default: none)
  let rows = (
    (linguify("meeting_number"), if number != none { str(number) }),
    (linguify("meeting_objective"), meeting.at("objective", default: none)),
    (
      linguify("schedule"),
      [#time(meeting.start) – #time(meeting.end) (#total min)],
    ),
    (
      linguify("location"),
      [#meeting.location_name, #meeting.location_street, #meeting.location_npa #meeting.location_locality],
    ),
    (linguify("room"), meeting.location_room),
    (linguify("video_link"), if link-url != none { link(link-url) }),
    (linguify("meeting_chair"), names(actors.filter(a => a.isChairman))),
    (linguify("minute_taker"), names(actors.filter(a => a.isScribe))),
    (
      linguify("expected_participants"),
      names(actors.filter(a => not a.excused)),
    ),
    (linguify("excused"), names(actors.filter(a => a.excused))),
  )
  table(
    columns: (auto, 1fr),
    column-gutter: 1.5em,
    inset: (x: 0pt, y: 0.35em),
    stroke: none,
    ..rows.filter(((_, value)) => value != none).flatten(),
  )
}

// Numbered items with their responsible, start time (computed from
// `meeting.start`) and duration.
#let agenda-table(meeting, items) = {
  let starts = items.fold((), (acc, i) => {
    let previous = if acc.len() == 0 { meeting.start } else {
      acc.last().at(0) + duration(minutes: acc.last().at(1))
    }
    acc + ((previous, i.duration),)
  })
  table(
    columns: (auto, 1fr, auto, auto, auto),
    column-gutter: 1.2em,
    inset: (x: 0pt, y: 0.35em),
    stroke: none,
    align: (right, left, left, left, right),
    table.header(
      emph(linguify("item_number")),
      emph(linguify("item")),
      emph(linguify("responsible")),
      emph(linguify("time")),
      emph(linguify("duration_min")),
    ),
    table.hline(stroke: 0.4pt + gray),
    ..items
      .zip(starts)
      .enumerate(start: 1)
      .map(((n, (item, (start, _)))) => (
        [#n.],
        item.title,
        item.at("responsible", default: []),
        time(start),
        str(item.duration),
      ))
      .flatten(),
  )
}
