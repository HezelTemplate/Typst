// Data shared by every document of the project: profile, entities and logos.
#import "@local/hezel-templates:0.1.0": gender, tr

#let profile = toml("profile.toml")

// Logos of the given entities, read from assets/logos/, in the same order.
#let logos-of(entities) = (
  entities
    .filter(e => e.at("logo", default: "") != "")
    .map(e => image("assets/logos/" + e.logo.split("/").last(), width: 100%))
)

// The entities the documents name, from profile.toml, and their logos. For a
// document that concerns only some of them, import `logos-of` instead of
// `entities` and `logos` in its data/metadata.typ and add, for example:
//   #let entities = profile.entities.slice(0, 1)
//   #let logos = logos-of(entities)
#let entities = profile.entities
#let logos = logos-of(entities)
