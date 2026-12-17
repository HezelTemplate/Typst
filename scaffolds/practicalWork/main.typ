#import "@local/hezel-templates:0.1.0": linguify, practical-work
#import "data/metadata.typ": authors, logos, metadata

#show: practical-work.with(
  metadata: metadata,
  authors: authors,
  logos: logos,
)

// ---------- Introduction

#pagebreak()
= #linguify("introduction") <introduction>
#include "section/introduction.typ"

// ---------- Implementation

#pagebreak()
= #linguify("implementation") <implementation>
#include "section/implementation.typ"

// ---------- Conclusion

#pagebreak()
= #linguify("conclusion") <conclusion>
#include "section/conclusion.typ"
