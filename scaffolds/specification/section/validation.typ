#import "@local/hezel-templates:0.1.0": signatures, tr
#import "../data/metadata.typ": authors, mandants, supervisors

// ---------- Approval

#tr(
  en: [By signing, the following people approve this specification.],
  fr: [Par leur signature, les personnes suivantes approuvent le présent cahier des charges.],
)

#v(2em)

#signatures((
  (tr(en: [Student], fr: [Étudiant·e]), authors),
  (tr(en: [Supervisor], fr: [Superviseur·e]), supervisors),
  (tr(en: [Client], fr: [Mandant]), mandants),
))
