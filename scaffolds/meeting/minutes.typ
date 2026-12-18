#import "@local/hezel-templates:0.1.0": minutes-meeting
#import "data/metadata.typ": actors, items, logos, meeting, tasks

// Minutes, written after the meeting. Shares data/metadata.typ with
// agenda.typ.
#show: minutes-meeting.with(
  minute: meeting,
  actors: actors,
  talks: items,
  tasks: tasks,
  logos: logos,
)
