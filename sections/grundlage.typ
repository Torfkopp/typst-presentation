#import "../util/colours.typ": *
= Grundlagen

== Was?
// Ein kurzer Überblick darüber, was Typst ist
- Markup-basierte Dokumentenerstellungssprache
- Entwickelt, um genauso mächtig wie LaTeX, aber einfacher und moderner zu sein
- Klar strukturierte, gut lesbare Syntax (ähnlich zu Markdown)
- Seit 2019 in Entwicklung, seit 2023 eingetragene Firma
- Aus Berlin
- Open-Source, Rust 🦀
- Plattformübergreifend

- In Entwicklung #sym.arrow.r Aktuellste Version 0.14.2 (Stand Dezember 2025)
  - Out-of-the-box accessible PDFs
== Wofür?
// Eine Auflistung, wofür man Typst verwenden kann

#columns(2)[
    - .typ exportierbar zu PDF, PNG, SVG, HTML (in Arbeit), TeX

    - Aufsätze, Artikel, wissenschaftliche Arbeiten, Bücher, Berichte, Hausaufgaben uvm.

    - Präsentationen und Slides (wie diese)

    - Flyer, Poster

    - Automatisiertes Erstellen von PDFs

    - Graphiken, Diagramme, Plots
  #colbreak()
  #image("../images/ameri.png", width: 200pt)
]

== Warum?
// Warum man Typst anstatt von LaTeX, Word oder anderen Tools verwenden sollte

/*- Modernere und lesbarere Syntax als klassisches LaTeX
- Schnelleres Feedback und einfachere Iteration beim Layout
- Geringerer Konfigurationsaufwand; schöne Typografie standardmäßig
- Mehr Kontrolle als WYSIWYG-Tools wie Word bei weniger Aufwand
- Gut geeignet für Versionierung und Zusammenarbeit (Textdateien)*/
#[
  #show table.cell: set text(9pt)
  #table(
    columns: 4,
    table.header([], [Typst], [LaTeX], [Word]),
    [Lernkurve], [Gering bis mittel; einfach und intuitiv], [Steil; viele Befehle und Pakete], [Sehr gering, vertraute GUI],
    [Syntax], [Sauber, modern, konsistent], [Ausführlich, alt, komplex], [Keine Syntax  (visuelle Bearbeitung)],
    [Kompilieren], [Quasi sofort (blazingly fast)], [Langsamer], [Sofort],
    [Mathe], [Ausgezeichnet, integriert und prägnant], [Ausgezeichnet, Industriestandard], [Gut, aber schwächer als Typst/LaTeX],
    [Qualität], [Professionel, modern], [Hoch, klassiches Aussehen], [Gut, aber inkonsistent],
    [Erweiterbarkeit], [Wachsendes Ökosystem], [Großes Ökosystem], [Limitierte Makros (VBA)],
    [Versionskontrolle], [Exzellent (Text)], [Exzellent (Text)], [Schlecht (binary .docx)],
    [Querverweise], [Nativ, simpel], [Mächtig, aber komplex], [Manuell, semi-automatisch],
    [Quellenverzeichnis], [Nativer Support, simpel], [BibTeX], [Grundlagen],
    [Kosten], [Open-Source, kostenlos], [Open-Source, kostenlos], [Kostenpflichtig (Microsoft 365)],
  )
]

== Wie und Wo?
// Kurze Erklärung, wie man Typst benutzen kann
#columns(2)[
#v(1em)

- Online
  - Typst Web Editor (https://typst.app)
  - €7,99 für Pro Version

#v(2em)

- Lokal
  - VS Code Extension
    - Tinymist
  - Typst CLI
    - Jeder Editor somit möglich
    - Live Ausgabe-Anzeige im Browser
  - Typst Desktop Apps
 #colbreak
 #image("../images/wololo-age-of-empires.gif", width: 190pt) 
] 
