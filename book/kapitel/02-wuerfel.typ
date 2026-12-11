#import "../lib/vorlage.typ": *

#let k = "02-wuerfel"

#projekt(
  nr: 2,
  titel: "Glückswürfel",
  untertitel: "Schütteln, rollen, gewinnen",
  stufe: "1",
  schwer: 1,
  zeit: "1 Nachmittag",
  teile: ("CyberPi", "Pocket Shield", "ein Brettspiel, bei dem der Würfel fehlt"),
  bild-datei: "02-wuerfel-held.png",
  bild-text: "Kinderhand schüttelt den CyberPi über einem Brettspiel, Display zeigt eine große 6, Regenbogen-LEDs",
)[
  Der Würfel ist mal wieder unter dem Sofa verschwunden? Kein Problem, du baust dir einen!

  Dein *Glückswürfel* rollt, wenn du den CyberPi schüttelst. Die Zahlen rasen über das Display, es rattert, und dann steht das Ergebnis fest. Bei einer *Sechs* gibt es eine Regenbogen-Party!
]

== Wie funktioniert das?

#kasten(art: "idee")[
  Der *Bewegungssensor* im CyberPi merkt, wenn du ihn schüttelst. Dann holt sich der CyberPi eine *zufällige Zahl* zwischen 1 und 6, genau wie ein echter Würfel. Niemand kann vorhersagen, welche Zahl kommt, nicht einmal der Computer selbst.

  Damit es spannend wird, zeigt er vorher achtmal ganz schnell irgendeine Zahl: Das ist die *Animation*, wie ein rollender Würfel.
]

== Programmieren: Schritt für Schritt

#code-paar(k, "wuerfel", teil: "start", nummer: 1, titel: "Start")[
  Der CyberPi sagt, was zu tun ist.
]

#code-paar(k, "wuerfel", teil: "warten", nummer: 2, titel: "Warten aufs Schütteln")[
  „warte bis“ hält das Programm an, bis etwas passiert, hier: bis die *Schüttelstärke* größer als 50 ist. Je kräftiger du schüttelst, desto größer wird die Zahl.
]

#code-paar(k, "wuerfel", teil: "rollen", nummer: 3, titel: "Der Würfel rollt")[
  Achtmal hintereinander: eine zufällige Zahl zeigen, kurz piepen, ganz kurz warten. Weil das so schnell geht, sieht es aus, als würde der Würfel rollen.
]

#kasten(art: "profi", titel: "Python-Ecke")[
  „wiederhole 8“ heißt in Python `for i in range(8):`. Python zählt dabei mit: `i` ist erst 0, dann 1, 2 … bis 7. Das sind auch acht Durchgänge, denn Programmierer fangen bei 0 an zu zählen!

  `str(zahl)` macht aus der Zahl einen Text, damit das Display sie anzeigen kann.
]

#code-paar(k, "wuerfel", teil: "ergebnis", nummer: 4, titel: "Das Ergebnis")[
  Jetzt wird richtig gewürfelt: Die Zahl kommt in die Variable `Wurf` und bleibt auf dem Display stehen. *Falls* es eine 6 ist: Regenbogen und Jubelton!
]

#pagebreak(weak: true)
== Das ganze Programm

#code-ganz(k, "wuerfel")

#kasten(art: "achtung", titel: "Wenn es nicht klappt")[
  - *Der Würfel rollt nicht:* Schüttel kräftiger, kurz und schnell, wie einen echten Würfelbecher.
  - *Er würfelt immer wieder von allein:* Leg den CyberPi nach dem Würfeln ruhig auf den Tisch.
]

== Probier mal!

#kasten(art: "probier")[
  + *Spannung:* Lass den Würfel am Ende langsamer werden: Jede Wartezeit wird ein bisschen länger.
  + *Pech-Eins:* Bei einer 1 gibt es einen traurigen Ton und rotes Licht.
  + *Riesenwürfel:* Würfle von 1 bis 12 oder mit zwei Würfeln gleichzeitig.
  + *Augen zählen:* Zähle in einer Variable mit, wie viele Sechsen schon gewürfelt wurden.
]
