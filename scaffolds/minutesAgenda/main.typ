#import "@local/hezel-templates:0.1.0": minutes-agenda
#import "data/metadata.typ": actors, agenda, items, logos

#show: minutes-agenda.with(
  agenda: agenda,
  actors: actors,
  items: items,
  logos: logos,
)
