// What the project is and who takes part in it, for every document.
#import "@local/hezel-templates:0.1.0": gender
#import "common.typ": profile

// ---------- Project

#let project = (
  name: "Project's name",
  scope: "Scope",
  git_url: "https://example.com/",
)

// ---------- Persons

#let authors = (profile.author,)

#let supervisors = (
  (firstname: "Jack", lastname: "Smith", gender: gender.m),
)

#let experts = (
  (firstname: "Jane", lastname: "Doe", gender: gender.f),
)

// Who mandated the project, if anyone. Left empty, the cover page skips it:
// (firstname: "", lastname: "", gender: gender.m, society: "", url: ""),
#let mandants = ()
