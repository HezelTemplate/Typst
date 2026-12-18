#import "@local/hezel-templates:0.1.0": minutes-agenda
#import "data/metadata.typ": actors, items, logos, meeting

// Agenda, sent before the meeting. Shares data/metadata.typ with minutes.typ.
#show: minutes-agenda.with(
  agenda: meeting,
  actors: actors,
  items: items,
  logos: logos,
)
