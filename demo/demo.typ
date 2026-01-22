#import "@preview/catppuccin:1.0.1": catppuccin, flavors
#show: catppuccin.with(flavors.mocha)

#set document(title: "Typst Demo")
#title()
= Demo

Dies ist eine Demo. \
Überschriften mit =. \
Pro = eine Ebene

== Basis
#set text(lang: "de")

// + Numerierte Liste
//   + Unterpunkt 1
//   + Unterpunkt 2

// - Unnummerierte Liste
//   - Punkt A
//   - Punkt B

// #set terms(separator: [: ])
// / Term: Dies ist ein Term
// / Term2: Dies ist ein  zweiter Term
// / Term3: Langer Term | #lorem(20)

// Gedankenstrich -- \
// längerer Strich --- \
// Punkt-Punkt-Punkt... \
// Geschütztes Leerzeichen 3~m²

// *bold* #text(weight: "bold")[bold2]\
// _italic_ #text(style: "italic")[italic2] #text(style: "oblique")[oblique]\
// `monospace`
// #strike[strikethrough]
// ```typst
//   #let x = 2 // Dies ist ein Codeblock
// ```
// #text(fill: gradient.linear(..color.map.rainbow))[#lorem(20)]

// #quote[’Tis but a quote.]\
// #quote(attribution: "Monk", block: true)[
//   "First shalt thou take out the Holy Pin. Then shalt thou count to three, no more no less. Three shalt be the number thou shalt count, and the number of the counting shalt be three. Four shalt thou not count, neither count thou two, excepting that thou then proceed to three. Five is right out. Once the number three, being the third number, be reached, then lobbest thou thy Holy Hand Grenade of Antioch towards thou foe, who being naughty in my sight, shall snuff it."
// ]

// #repeat("_")

// #align(center)[Zentrierter Text]


#pagebreak()

== Import
```typst
  #include("pfad") -> Gibt den Inhalt der Datei an dieser Stelle ein
  
  #import("pfad") -> Importiert Funktionen/Variablen aus der Datei
  #import("pfad") as alias
  #import "pfad": item1, item2
```
=== Pakete
#include("pakete.typ")
// #comment()
#import("pakete.typ") as pakete
// #pakete.comment()

// #import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge
// #import fletcher.shapes: diamond
// #set text(font: "Comic Neue", weight: 600) // testing: omit

// #diagram(
// 	node-stroke: 1pt,
// 	node((0,0), [Start], corner-radius: 2pt, extrude: (0, 3)),
// 	edge("-|>"),
// 	node((0,1), align(center)[
// 		Hey, wait,\ this flowchart\ is a trap!
// 	], shape: diamond),
// 	edge("d,r,u,l", "-|>", [Yes], label-pos: 0.1)
// )

#pagebreak()

#[
  #page(
    paper: "a6",
    flipped: true,
    fill: gradient.linear(green, green.darken(90%)),
    numbering: "1 / I",
    header: "HIER IST EIN HEADER",
  )[
    == Seitenaufbau
    Dies ist eine Beispielseite im A6-Format mit einem Header und Footer. \
  ]
]

== Inhaltsverzeichnis
// #set text(lang: "de")
// #outline()

#pagebreak()
== Abbildungen
// #include "abbildungen.typ"
#pagebreak()

== Mathe
$ A = pi r^2 $
#[
#set math.equation(numbering: "I")
$ "area" = pi dot "radius"^2 $
$ cal(A) :=
    { x in RR | x "is natural" } $
#let x = 5
$ #x < 17 $
]
#v(3em)

$ (3x + y) / 7 &= 9 && "given" \
  3x + y &= 63 & "multiply by 7" \
  3x &= 63 - y && "subtract y" \
  x &= 21 - y/3 & "divide by 3" $
#v(3em)
$ x < y => x gt.eq.not y $
#v(3em)
$x=y$

#pagebreak()

== Zitation
#figure(
  image("../images/rick.png", width: 5cm),
  caption: "Never gonna give you up"
) <Rick>

Wie in Abbildung @Rick zu sehen ist, \
he is never gonna let you down @astley1987.

#bibliography("../refs.bib")

#v(3em)

#set heading(numbering: "1.")
=== Verweise <Verweise>
Fußnote #footnote("Dies ist eine Fußnote.")

Wir befinden uns in @Verweise.

Mit Funktion: #cite(<astley1987>) \
Mit Ergänzung: @astley1987[1:35 ff] \
Volle Zitation: #cite(form: "full", <astley1987>) \
Anderer Stil: #cite(style: "apa", <astley1987>) \
Dokumentenweit: #set cite(style: "alphanumeric")
@astley1987

== Accessibility

#image("../images/accessibility.png", alt: "Accessibility Funktion in der Typst Web App")

#image("../images/chart-good.png")

#let pat = tiling(size: (30pt, 30pt))[
  #place(line(start: (0%, 0%), end: (100%, 100%), stroke: white))
  #place(line(start: (0%, 100%), end: (100%, 0%), stroke: white))
]

#let pat2 = tiling(size: (3pt, 3pt))[
  #place(line(start: (0%, 10%), end: (100%, 10%), stroke: white + 2pt))
]

#block(fill: green)[
  #rect(fill: pat, width: 100%, height: 60pt, stroke: 1pt)
]
#block(fill: red)[
  #rect(fill: pat2, width: 100%, height: 60pt, stroke: 0pt)
]
