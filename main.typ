#import "@preview/catppuccin:1.0.1": catppuccin, flavors

#import "util/lib.typ": *
#import "util/util.typ": *

//#show "typst": set text(fill: rgb("#2290A3"))

#show: slides.with(
  title: "typst Präsentation",
  subtitle: "Was typst ist und warum Du es benutzen solltest",
  date: datetime.today().display(),
  authors: ("Mario"),
  university: none,
  footer-title: "Typst",
  footer-subtitle: "Predigt",
  logo: "/images/typst_t.svg",
  // Optional Styling
  ratio: 16/9,
  layout: "medium",
  toc: true,
  img-sources: false,
  footer: true,
  count: "number",
  theme: "normal",
)

#show: catppuccin.with(flavors.mocha)
#include "sections/grundlage.typ"
#include "sections/basiswissen.typ"
#include "sections/hilfe.typ"

== Bibliography
#bibliography("refs.bib")