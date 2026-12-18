// ---------- Imports

#import "@local/hezel-templates:0.1.0": tr
#import "@preview/glossarium:0.5.6": print-glossary

// ---------- Terms of the glossary

// Every term below is listed in the glossary; cite one in the text with
// `@key` (`@api`). Leave the list empty, `()`, to drop the glossary.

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

// ---------- Glossary table

#set figure(placement: none)
#show figure: set block(width: 100%)
#show figure.caption: c => [
  #align(left, [#c.body])
]

#print-glossary(glossary, show-all: true)
