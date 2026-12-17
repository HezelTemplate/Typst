#let lang = (en: "en", fr: "fr")
#let gender = (m: "male", f: "female")
#let title = (eng: "Engineer", doc: "Doctor", prf: "Professor")

// Picks the text matching the document language, English by default:
// `#tr(en: [Goals], fr: [Objectifs])`. For short labels reused by several
// templates, prefer an entry in common/lang.toml.
#let tr(en: [], fr: []) = context if text.lang == "fr" { fr } else { en }
