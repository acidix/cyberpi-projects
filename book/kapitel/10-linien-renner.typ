#import "../lib/vorlage.typ": *

#let k = "10-linien-renner"

#projekt(
  nr: 10,
  titel: "Linien-Renner",
  untertitel: "Ein Auto, das allein seine Rennstrecke fährt",
  stufe: "3",
  schwer: 3,
  zeit: "2–3 Nachmittage",
  teile: ("Auto aus Projekt 9", "Quad-RGB-Sensor (mBuild)", "schwarzes Isolierband", "große weiße Pappe oder Papierbahnen"),
  bild-datei: "10-linienrenner-held.png",
  bild-text: "Lego-Roboterauto folgt einer schwarzen Klebeband-Rennstrecke auf weißer Pappe, Kurve, Stoppuhr-Gefühl",
)[
  Das Meisterstück! Ihr klebt eine *Rennstrecke* auf den Boden, und euer Auto fährt sie ganz allein ab, Kurve für Kurve. Niemand lenkt.

  Steht ein Hindernis auf der Strecke, bremst das Auto und wartet, bis der Weg frei ist. Genau so funktionieren die Roboter, die in großen Lagerhallen Pakete herumfahren!
]

== Wie folgt ein Auto einer Linie?

#kasten(art: "idee")[
  Der *Quad-RGB-Sensor* hat unten vier kleine Augen, die Hell und Dunkel unterscheiden. Wir benutzen die beiden mittleren: *L1* (links) und *R1* (rechts). Die schwarze Linie liegt genau zwischen ihnen.

  - Sieht *L1* die Linie, ist das Auto nach rechts abgedriftet: *nach links lenken*.
  - Sieht *R1* die Linie, ist es nach links abgedriftet: *nach rechts lenken*.
  - Sieht keiner die Linie, ist alles gut: *geradeaus*.
]

#let sensor-fall(linie-x, titel, farbe) = {
  // linie-x: position of the black line (0 = left, 1 = right) under the sensor bar
  let w = 4.6cm
  let h = 3cm
  let augen = (("L2", 0.1), ("L1", 0.33), ("R1", 0.67), ("R2", 0.9))
  box(width: w, height: h + 0.7cm)[
    #place(top + left, rect(width: w, height: h, fill: white, stroke: 0.6pt + farben.grau, radius: 4pt))
    #place(top + left, dx: w * linie-x - 0.3cm, rect(width: 0.6cm, height: h, fill: farben.tinte))
    #place(top + left, dx: 0.2cm, dy: 1.1cm, rect(width: w - 0.4cm, height: 0.8cm, fill: farben.himmel.lighten(60%), stroke: 0.8pt + farben.himmel, radius: 4pt))
    #for (name, x) in augen {
      let sieht = calc.abs(x - linie-x) < 0.08
      place(top + left, dx: w * x - 0.22cm, dy: 1.28cm,
        circle(radius: 0.22cm, fill: if sieht { farben.gold } else { white }, stroke: 0.8pt + farben.tinte))
      place(top + left, dx: w * x - 0.3cm, dy: 2.1cm, box(width: 0.6cm, align(center, text(size: 7pt, weight: 700, fill: if sieht { white } else { farben.grau }, name))))
    }
    #place(top + left, dy: h + 0.15cm, box(width: w, align(center, text(font: "Fredoka", weight: 700, size: 10pt, fill: farbe, titel))))
  ]
}
#align(center, grid(columns: 3, gutter: 12pt,
  sensor-fall(0.5, "geradeaus", farben.rasen),
  sensor-fall(0.33, "nach links lenken", farben.himmel),
  sensor-fall(0.67, "nach rechts lenken", farben.leipzig),
))
#align(center, text(size: 9pt, fill: farben.grau)[Gelb = dieses Auge sieht die schwarze Linie.])

So tief hängt der Sensor: nur gut einen Zentimeter über dem Boden. Näher dran sieht er die Linie besser, aber er darf nicht schleifen.

#block(fill: white, radius: 6pt, inset: 4pt, width: 100%, bild("10-sensor-seite.png", beschreibung: "Seitenansicht: Liniensensor ca. 12 mm über dem Boden", hoehe: 6.5cm, fit: "contain"))

== Bauen

#bauschritt(1, "10-bau-1.png", teile: (("2×", "türkiser Balken, 3 lang"), ("4×", "schwarzer Pin"), ("1×", "Liniensensor")), beschreibung: "Render von unten: Liniensensor vorne unter dem Auto")[*Der Sensor.* Steck zwei türkise Balken mit schwarzen Pins unter die Nase des Autos, sodass sie nach vorne zeigen, und drück den Liniensensor von unten daran. Seine Augen schauen auf den Boden.]
#bauschritt(2, "10-bau-2.png", beschreibung: "Foto: mBuild-Kette CyberPi → Ultraschallsensor → Quad-RGB-Sensor")[*Anschließen.* mBuild-Sensoren kann man hintereinander stecken: CyberPi → Ultraschallsensor → Quad-RGB-Sensor.]
#bauschritt(3, "10-strecke.png", beschreibung: "Foto von oben: Rennstrecke aus schwarzem Isolierband auf weißer Pappe, sanfte Kurven, Start-Ziel-Linie")[*Die Rennstrecke.* Klebt eine Strecke aus schwarzem Isolierband auf weiße Pappe. Die Kurven dürfen nicht zu eng sein: Nehmt einen Teller als Vorlage.]

#kasten(art: "achtung", titel: "Sensor anlernen")[
  Der Sensor muss erst lernen, was bei euch *hell* und *dunkel* ist. Das nennt man *Kalibrieren*. Dafür drückt man zweimal schnell auf den Knopf am Sensor und bewegt ihn dabei über Untergrund und Linie. Mama oder Papa helfen euch beim ersten Mal.
]

== Programmieren: Schritt für Schritt

#code-paar(k, "linienrenner", teil: "motoren", nummer: 1, titel: "Dein Motor-Block")[
  Ohne den geht nichts mehr!
]

#code-paar(k, "linienrenner", teil: "start", nummer: 2, titel: "Startaufstellung")[
  Stell das Auto auf die Linie und drücke A.
]

#code-paar(k, "linienrenner", teil: "linie", nummer: 3, titel: "Lenken")[
  Das ist das Herz des Programms: drei Fälle, drei Lenkbefehle. Beim Lenken dreht ein Rad langsam (10) und das andere schnell (50). Darum fährt das Auto eine Kurve.
]

#code-paar(k, "linienrenner", teil: "hindernis", nummer: 4, titel: "Hindernis!")[
  Steht etwas näher als 15 cm vor dem Auto: anhalten, rot leuchten und warten, bis der Weg frei ist. Dann geht es weiter.
]

#kasten(art: "profi", titel: "Python-Ecke")[
  Das verschachtelte „wenn … sonst wenn …“ schreibt sich in Python mit `elif` viel kürzer. Und alles hinter einem `#` ist ein *Kommentar*: Der CyberPi ignoriert es, aber Menschen verstehen das Programm dadurch besser.
]

#pagebreak(weak: true)
== Das ganze Programm

#code-ganz(k, "linienrenner")

#kasten(art: "achtung", titel: "Wenn es nicht klappt")[
  - *Das Auto fährt von der Linie weg:* Es lenkt in die falsche Richtung. Tausche die Zahlen beim Lenken (10 und 50).
  - *Es schafft die Kurven nicht:* Fahre langsamer, zum Beispiel 30 statt 40, oder mach die Kurven weiter.
  - *Es zittert hin und her:* Das ist normal! Echte Linienfolger wackeln auch. Die Profi-Lösung (P-Regler) fährt viel ruhiger.
]

== Probier mal!

#kasten(art: "probier")[
  + *Rundenzeit:* Starte die Stoppuhr beim Losfahren und zeige sie an. Wer baut die schnellste Strecke?
  + *Ziellinie:* Eine dicke Querlinie, bei der *alle vier* Augen Schwarz sehen. Dort hält das Auto an und jubelt.
  + *Turbo:* Auf geraden Stücken fährt das Auto schneller.
]
