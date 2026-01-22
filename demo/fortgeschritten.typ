#import "@preview/catppuccin:1.0.1": catppuccin, flavors
#show: catppuccin.with(flavors.mocha)

= Fortgeschrittene Konzepte

== Layoutgeschiebe

#stack(
  spacing: 1fr,
  dir: ltr,
  [Links],
  [Mitte],
  [Rechts],
)


#[
  #set text(fill: black)
  #grid(
    fill: (x, y) =>
      if calc.even(x + y) { gray }
        else { white },
    align: center + horizon,
    columns: 4,
    inset: 2pt,
    // gutter: 2pt,
    [X], [O], [X], [O],
    [O], [X], [O], [X],
    [X], [O], [X], [O],
    [O], [X], [O], [X],
  )
]

== Programming

\# für Funktionen/ Ausdrücke
#emph[Hello] \
#sym.lambda \
#"hello".len()

{} Code block \
[] Content block

#{
  let a = [from]
  let b = [*world*]
  [hello ]
  a + [ the ] + b
}

#let my-add(x, y) = x + y
Sum is #my-add(2, 3).

#for c in "ABC" [
  #c is a letter.
]

#show link: underline
#link("https://typst.app/docs/reference/scripting/")[Siehe hier für mehr Informationen zu Programmierung in typst.]

== Set / Show

Set und Show für dokumentweite (bzw. scope-weite) Einstellungen.

Set setzt Standardwert.

Show passt angesprochenes Element an; z. B. durch set, regex oder replace.

#[
  blablabla\
  #set text(fill: green)
  gregregre
]

#[
#show "Project": smallcaps
#show "badly": "great"

We started Project in 2019
and are still working on it.
Project is progressing badly.
]

#link("https://typst.app/docs/reference/styling/")[Mehr zu Set und Show hier.]
#pagebreak()
== Templates

```sh
  typst init @preview/soviet-matrix
```

Templates werden grundsätzlich mit
```typst
#show: template-name.with(optionen...)
``` 
benutzt.

Zum Erstellen, nutzt man eine Funktion:
```typst
#let slides(
  content,
  title: none,
  subtitle: none,
  ...
) = {
    // Set und Show stuff
    #set ...
    #show ...
    // Erstellung z. B. der Titelseite
    content // Vom User erstellter Inhalt
  }
```

#[
  #import "../util/lib.typ": *
  #import "../util/util.typ": * 

  #show: slides.with(
    title: "typst Präsentation",
    subtitle: "Was typst ist und warum du es benutzen solltest",
    date: datetime.today().display(),
    authors: ("Mario"),
    university: none,
    footer-title: "Typst",
    footer-subtitle: "Super",
    logo: "/presentation/images/typst_t.svg",
    // Optional Styling
    ratio: 16/9,
    layout: "medium",
    toc: true,
    img-sources: false,
    footer: true,
    count: "number",
    theme: "normal",
  )

  = Eine Präsi
  == In einer Präsi
  WOW
]
