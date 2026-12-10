#import "lib/vorlage.typ": *

#show: buch.with(titel: "Die Erfinder-Werkstatt: 10 CyberPi-Projekte")

// ---------- Title page ----------
#page(fill: farben.rasen, margin: 20mm, footer: none)[
  #set text(fill: white)
  #v(3cm)
  #text(font: "Fredoka", weight: 600, size: 30pt)[Die]
  #v(-1.1cm)
  #text(font: "Fredoka", weight: 700, size: 46pt)[Erfinder-Werkstatt]
  #v(-0.5cm)
  #text(font: "Fredoka", weight: 600, size: 24pt)[10 CyberPi-Projekte]
  #v(0.8cm)
  #text(size: 16pt, weight: 700)[Bauen, programmieren, ausprobieren: mit Scratch, Python und Lego]
  #v(1cm)
  #bild("titel.png", beschreibung: "Erfinder-Werkbank: CyberPi, Lego-Auto, Kabel, Sensoren, ein kleiner Ball", hoehe: 11cm)
  #v(1fr)
  #text(font: "Fredoka", weight: 600, size: 18pt)[für Kind 1 und Kind 2]
]

// ---------- Dedication ----------
#page(footer: none)[
  #v(1fr)
  #align(center)[
    #text(font: "Fredoka", weight: 600, size: 16pt)[Für Kind 1 und Kind 2]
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

#include "kapitel/05-elfmeterschiessen.typ"
