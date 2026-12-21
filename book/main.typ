#import "lib/vorlage.typ": *

#show: buch.with(titel: "Die Erfinder-Werkstatt: 10 CyberPi-Projekte")

// ---------- Title page ----------
// Scratch-style blocks: coloured box with the little connector tab underneath.
#let sblock(farbe, hut: false, body) = box(inset: (bottom: 7pt))[
  #if hut { place(top + left, dx: 0pt, dy: -13pt, ellipse(width: 90pt, height: 32pt, fill: farbe)) }
  #box(fill: farbe, radius: 6pt, inset: (x: 16pt, y: 11pt), stroke: 1.5pt + farbe.darken(15%), body)
  #place(bottom + left, dx: 18pt, dy: 7pt, rect(width: 26pt, height: 8pt, fill: farbe, radius: (bottom: 4pt)))
]
#let pille(farbe, t) = box(fill: farbe, radius: 20pt, inset: (x: 11pt, y: 6pt),
  text(font: "Fredoka", weight: 700, size: 11pt, fill: white, t))

#page(margin: 0pt, footer: none,
  fill: tiling(size: (14pt, 14pt))[#place(rect(width: 14pt, height: 14pt, fill: farben.tinte)) #place(dx: 6pt, dy: 6pt, circle(radius: 0.9pt, fill: white.transparentize(82%)))],
)[
  #set text(fill: white)
  // Colour stripes at the top, one per level
  #grid(columns: (1fr, 1fr, 1fr), rect(width: 100%, height: 7mm, fill: farben.rasen), rect(width: 100%, height: 7mm, fill: farben.himmel), rect(width: 100%, height: 7mm, fill: farben.leipzig))
  #pad(x: 18mm, top: 16mm)[
    #pille(farben.gold.darken(10%))[SCRATCH · PYTHON · LEGO]
    #v(16mm)
    #stack(spacing: -7pt,
      sblock(rgb("#FFBF00"), hut: true, text(font: "Fredoka", weight: 600, size: 16pt, fill: farben.tinte)[Bauen. Programmieren. Erfinden.]),
      sblock(rgb("#FF8C1A"), text(font: "Fredoka", weight: 700, size: 56pt)[Die Erfinder-]),
      box(inset: (left: 22pt), sblock(rgb("#9966FF"), text(font: "Fredoka", weight: 700, size: 56pt)[Werkstatt!])),
      box(inset: (left: 22pt), sblock(rgb("#59C059"), text(font: "Fredoka", weight: 700, size: 20pt)[10 CyberPi-Projekte von leicht bis schwer])),
    )
  ]
  #v(1fr)
  #align(center, rotate(-3deg, reflow: true,
    box(fill: white, inset: 8pt, radius: 4pt, width: 90%,
      bild("titel.png", beschreibung: "Erfinder-Werkbank", hoehe: 8.4cm))))
  #v(1fr)
  #pad(x: 18mm, bottom: 16mm)[
    #grid(columns: (1fr, auto), align: (left + bottom, right + bottom),
      [#text(font: "Fredoka", weight: 600, size: 13pt, fill: white.transparentize(30%))[für] \
       #text(font: "Fredoka", weight: 700, size: 24pt)[#kinder]],
      stack(dir: ltr, spacing: 6pt, pille(farben.rasen)[Einsteiger], pille(farben.himmel)[Tüftler], pille(farben.leipzig)[Erfinder]),
    )
  ]
]

// ---------- Dedication ----------
#page(footer: none)[
  #v(1fr)
  #align(center)[
    #text(font: "Fredoka", weight: 600, size: 16pt)[Für #kinder]
    #v(0.4cm)
    #text(size: 12pt, style: "italic")[Frohe Weihnachten! \ Viel Spaß beim Bauen, Tüfteln und Ausprobieren. \ Mama und Papa]
  ]
  #v(1fr)
]

// ---------- Contents ----------
#page[
  #text(font: "Fredoka", weight: 700, size: 26pt)[Projekte]
  #v(0.3cm)
  #inhalt()
]

#include "kapitel/00-einleitung.typ"
#include "kapitel/01-stimmung.typ"
#include "kapitel/02-wuerfel.typ"
#include "kapitel/03-fan-o-meter.typ"
#include "kapitel/04-reaktion.typ"
#include "kapitel/05-elfmeterschiessen.typ"
#include "kapitel/06-fahrschule.typ"
#include "kapitel/07-abstands-auto.typ"
#include "kapitel/08-robo-tor.typ"
#include "kapitel/09-robo-elfmeter.typ"
#include "kapitel/10-linien-renner.typ"
#include "kapitel/11-profis.typ"
#include "kapitel/12-anhang.typ"
