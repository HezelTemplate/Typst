// Glossary shared by the documents of the project. Cite a term in the
// text with `@key` (`@api`): each document only lists the terms it cites.
#import "@local/hezel-templates:0.1.0": tr
#import "@preview/glossarium:0.5.6": print-glossary

#let glossary = (
  (
    key: "api",
    short: "API",
    long: "Application Programming Interface",
    description: tr(
      en: [Interface through which programs communicate.],
      fr: [Interface par laquelle des programmes communiquent.],
    ),
  ),
)

#let glossary-table = {
  set figure(placement: none)
  show figure: set block(width: 100%)
  show figure.caption: c => align(left, c.body)
  print-glossary(glossary)
}
