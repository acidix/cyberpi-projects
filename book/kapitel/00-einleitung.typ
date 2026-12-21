#import "../lib/vorlage.typ": *

#sonderkapitel(titel: "Hallo, Erfinder!", untertitel: "Bevor es losgeht: dein CyberPi, mBlock und wie dieses Buch funktioniert", farbe: farben.gold.darken(15%))

Willkommen in der Erfinder-Werkstatt! In diesem Buch baust du zehn Projekte, vom Glückswürfel bis zum Rennauto, das selbst einer Linie folgt. Dabei lernst du, wie echte Programmierer denken: Probleme in kleine Schritte zerlegen, ausprobieren, Fehler finden und es noch mal versuchen.

Das Wichtigste vorweg: *Fehler gehören dazu.* Kein Programm auf der Welt funktioniert beim ersten Mal. Wenn etwas nicht klappt, bist du nicht schlecht, sondern mitten im Erfinden.

== Das ist dein CyberPi

#bild("00-cyberpi-tour.png", beschreibung: "Foto: CyberPi von oben mit Pocket Shield, Beschriftungspfeile zu Display, Joystick, Tasten A/B, LEDs, Mikrofon, Lautsprecher, USB-C", hoehe: 7cm)

#block(breakable: false)[
Der CyberPi ist ein kleiner Computer, kaum größer als eine Tafel Schokolade. Und er steckt voller Sensoren:

#grid(columns: (1fr, 1fr), gutter: 14pt,
  [
    - *Farbdisplay:* zeigt Text, Zahlen und Gesichter
    - *Joystick:* hoch, runter, links, rechts und drücken
    - *Tasten A und B:* für Spiele und Starts
    - *5 LEDs:* leuchten in jeder Farbe
  ],
  [
    - *Lautsprecher:* spielt Töne und Melodien
    - *Mikrofon:* misst, wie laut es ist
    - *Bewegungssensor:* merkt Kippen und Schütteln
    - *Pocket Shield:* Akku plus Anschlüsse für Motoren und Servo
  ],
)
]

#kasten(art: "achtung", titel: "Akku laden")[
  Der Akku steckt im Pocket Shield. Lade ihn über das USB-Kabel, bevor du losbaust. Mit dem Schalter am Pocket Shield schaltest du den CyberPi ein und aus.
]

== So programmierst du: mBlock

#block(breakable: false)[
Programmiert wird mit *mBlock*, einem Programm für den Computer, das wie Scratch aussieht. So geht's:

+ mBlock 5 öffnen und den CyberPi mit dem USB-Kabel anschließen.
+ Links unten bei *Geräte* den CyberPi auswählen und auf *Verbinden* klicken.
+ Oben auf *Hochladen* stellen (Upload-Modus). Dann läuft dein Programm auch ohne Kabel.
+ Blöcke zusammenstecken, auf *Hochladen* klicken, fertig!
]

#bild("00-mblock.png", beschreibung: "Screenshot: mBlock mit verbundenem CyberPi, Upload-Modus eingeschaltet, Block-Palette sichtbar", hoehe: 6.5cm)

#kasten(art: "profi", titel: "Und Python?")[
  In mBlock kannst du oben rechts von Blöcken zu *Python* umschalten. Python ist eine echte Programmiersprache, die auch Profis bei Google oder der NASA benutzen. In diesem Buch steht neben jedem Scratch-Programm dasselbe Programm in Python. Fang mit Scratch an. Wenn du dich traust, tippst du später die Python-Version ab und vergleichst.
]

== So funktioniert dieses Buch

#block(breakable: false)[
Die Projekte werden von vorne nach hinten schwieriger. Es gibt drei Stufen:

#for (key, s) in stufen {
  block(inset: (y: 3pt), grid(columns: (auto, 1fr), gutter: 10pt, align: horizon,
    block(fill: s.farbe, radius: 6pt, inset: (x: 10pt, y: 5pt), text(fill: white, font: "Fredoka", weight: 700, "Stufe " + key + " · " + s.name)),
    (
      "1": [Nur der CyberPi: Spiele, Lichter und Töne. Hier lernst du die wichtigsten Blöcke.],
      "2": [Jetzt wird gebaut: ein Lego-Auto mit Motoren und ein Tor mit Sensor.],
      "3": [Für echte Erfinder: Das Auto schießt Elfmeter und fährt allein eine Rennstrecke.],
    ).at(key),
  ))
}
]

#block(breakable: false)[
In jedem Projekt findest du diese Kästen:

#grid(columns: (1fr, 1fr), gutter: 10pt,
  kasten(art: "idee")[Erklärt, was im Inneren passiert.],
  kasten(art: "probier")[Ideen, wie du dein Projekt noch besser machst.],
  kasten(art: "profi", titel: "Python-Ecke")[Was in Python anders ist als in Scratch.],
  kasten(art: "achtung", titel: "Wenn es nicht klappt")[Die häufigsten Fehler und wie du sie findest.],
)
]

== Zu zweit programmieren

#kinder, ihr seid ein Team! Profis arbeiten oft zu zweit an einem Computer, und das hat einen Namen: *Pair Programming*. Einer ist der *Pilot* und hat die Maus. Der andere ist der *Navigator*, liest im Buch vor und passt auf, dass nichts vergessen wird. Nach jedem Schritt wird getauscht!

#kasten(art: "achtung", titel: "Keine Umlaute auf dem Display")[
  Der CyberPi kann vielleicht keine Umlaute anzeigen. Darum schreiben wir auf dem Display *ue* statt *ü*, also „Schuettel mich!“. Probiert ruhig aus, ob „ü“ trotzdem klappt!
]
