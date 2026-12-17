#import "@local/hezel-templates:0.1.0": minutes-meeting
#import "data/metadata.typ": actors, logos, minute, talks, tasks

#show: minutes-meeting.with(
  minute: minute,
  actors: actors,
  talks: talks,
  tasks: tasks,
  logos: logos,
)
