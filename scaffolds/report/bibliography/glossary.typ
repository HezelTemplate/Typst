// ---------- Imports

#import "@preview/glossarium:0.5.6": (
  make-glossary, print-glossary, register-glossary,
)

// ---------- Terms of the glossary

#let glossary = (
  (
    key: "a",
    short: [],
    long: [],
    description: [],
    plural: [],
    longplural: [],
    group: [],
  ),
)

// ---------- Glossary table

#show: make-glossary
#register-glossary(glossary)

#set figure(placement: none)
#show figure: set block(width: 100%)
#show figure.caption: c => [
  #align(left, [#c.body])
]

#print-glossary(glossary)
