// ---------- Table of Contents

// Primary Heading format in the table
#show outline.entry.where(level: 1): it => {
  v(16pt, weak: true)
  strong(it)
}

// Format the Table of Contents
#outline(
  depth: 2,
  indent: 2em,
)
