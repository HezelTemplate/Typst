#import "@local/hezel-templates:0.1.0": (
  appendix, chapter-header, linguify, report, versions-table,
)
#import "shared/glossary.typ": glossary, glossary-table
#import "shared/references.typ": references
#import "@preview/glossarium:0.5.6": make-glossary, register-glossary
#import "data/metadata.typ": (
  authors, experts, logos, mandants, metadata, supervisors, versions,
)

#show: report.with(
  metadata: metadata,
  authors: authors,
  supervisors: supervisors,
  experts: experts,
  mandants: mandants,
  versions: versions,
  logos: logos,
)

#show: make-glossary
#register-glossary(glossary)

// Structure of a technical report (Academic Writing and Presentation course).
// Each file of section/ recalls what its chapter should contain. Throughout:
// - facts, not opinions: no superlatives, emotional adjectives or judgement of
//   your own work; active voice, "we" rather than "I";
// - short paragraphs, sentences of 25 to 35 words, digits 0 to 9 in letters;
// - italics for foreign words and Latin abbreviations (_et al._, _e.g._);
// - every figure and table referenced at least once in the text, vectorized
//   (SVG), with a caption of 15 to 25 words that can be read on its own;
// - every borrowed idea cited (IEEE style, the default); text produced with an
//   AI tool marked as such, e.g. "..." [edited ChatGPT output].
// Suggested writing order: methodology, results, discussion, introduction,
// conclusion, then abstract, title and keywords.

// ---------- Front matter (unnumbered, not in the outline) ----------

// ---------- Revision History

#chapter-header(linguify("table_version")) <table_versions>
#versions-table(versions)

// ---------- Abstract & Keywords

#pagebreak()
#chapter-header(linguify("summary")) <abstract>
#include "section/summary.typ"

// ---------- Acknowledgements (professional contributors)

#pagebreak()
#chapter-header(linguify("acknowledgements")) <acknowledgements>
#include "section/acknowledgements.typ"

// ---------- Thanks (personal, optional: remove if unused)

#pagebreak()
#chapter-header(linguify("thanks")) <thanks>
#include "section/thanks.typ"

// ---------- Acronyms

#pagebreak()
#chapter-header(linguify("acronyms")) <acronyms>
#include "section/acronyms.typ"

// ---------- Glossary (terms in shared/glossary.typ, only those cited)

#pagebreak()
#chapter-header(linguify("glossary")) <glossary>
#glossary-table

// ---------- Table of Figures

#pagebreak()
#chapter-header(linguify("table_illustrations")) <table_illustrations>
#include "table/table_illustrations.typ"

// ---------- Table of Tables

#pagebreak()
#chapter-header(linguify("table_of_tables")) <table_of_tables>
#include "table/table_of_tables.typ"

// ---------- Table of Contents

#pagebreak()
#include "table/table_contents.typ"

// ---------- Body (numbered, in the outline) ----------

// ---------- Introduction

// Pages are numbered i, ii, iii... up to here, then from 1.
#pagebreak()
#counter(page).update(1)
= #linguify("introduction") <introduction>
#include "section/introduction.typ"

// ---------- State of the Art

#pagebreak()
= #linguify("state_of_the_art") <state_of_the_art>
#include "section/state_of_the_art.typ"

// ---------- Methodology

#pagebreak()
= #linguify("methodology") <methodology>
#include "section/methodology.typ"

// ---------- Results

#pagebreak()
= #linguify("results") <results>
#include "section/results.typ"

// ---------- Discussion

#pagebreak()
= #linguify("discussion") <discussion>
#include "section/discussion.typ"

// ---------- Conclusion & Perspectives

#pagebreak()
= #linguify("conclusion_perspectives") <conclusion>
#include "section/conclusion.typ"

// ---------- Back matter (unnumbered, in the outline) ----------

// ---------- References

#pagebreak()
#heading(numbering: none, linguify("table_references")) <table_references>
#references

// ---------- Appendices (optional: remove this section if unused)

#pagebreak()
#heading(numbering: none, linguify("annexes")) <annexes>

#show: appendix

#include "bibliography/annexes.typ"
