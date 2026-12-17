#let lang = (en: "en", fr: "fr")
#let gender = (m: "male", f: "female")
#let title = (eng: "Engineer", doc: "Doctor", prf: "Professor")

// Picks the text matching the document language, English by default:
// `#tr(en: [Goals], fr: [Objectifs])`. For short labels reused by several
// templates, prefer an entry in common/lang.toml.
#let tr(en: [], fr: []) = context if text.lang == "fr" { fr } else { en }

// French typography: a non-breaking space before `:` and a narrow one before
// `;`, `!` and `?`, in French text only (`text.lang`). Code is left alone, as
// are times and URLs (`09:30`, `https://`), since the punctuation must be
// followed by a space or end the text.
#let french-spacing(body) = {
  show raw: set text(lang: "und")
  show regex("\s*[:;!?]+(\s|$)"): it => context if text.lang != "fr" {
    it
  } else {
    let t = it.text
    let punct = t.trim().trim(regex("[^:;!?]"))
    let space = if punct.starts-with(":") { sym.space.nobreak } else {
      sym.space.nobreak.narrow
    }
    space + punct + t.slice(t.trim(at: end).len())
  }
  body
}
