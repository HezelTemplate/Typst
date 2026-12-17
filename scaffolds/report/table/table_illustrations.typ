// ---------- Table of Illustrations

// Primary Heading format in the table
#show outline.entry.where(level: 1): it => {
  v(10pt, weak: true)
  text(
    size: 13pt,
    weight: "semibold",
    it,
  )
}

#outline(
  title: none,
  target: figure.where(kind: image),
)
