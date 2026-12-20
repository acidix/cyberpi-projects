#import "../lib/vorlage.typ": *

#let k = "09-robo-elfmeter"

#projekt(
  nr: 9,
  titel: "Robo-Elfmeter",
  untertitel: "Dein Auto schießt aufs Tor",
  stufe: "3",
  schwer: 3,
  zeit: "2 Nachmittage",
  teile: ("Auto aus Projekt 6 (mit Ultraschallsensor)", "Geekservo-Servo", "Tor aus Projekt 8 (ohne CyberPi)", "Softball"),
  bild-datei: "09-roboelfmeter-held.png",
  bild-text: "Lego-Roboterauto mit Schussarm vorne kickt einen Softball Richtung Lego-Tor, Bewegungsunschärfe am Ball",
)[
  Das große Finale: Mensch gegen Maschine war gestern. Jetzt spielt *Maschine gegen Tor*!

  Dein Auto bekommt einen *Schussarm*. Du stellst es vor den Ball, drückst A, und es fährt los, bremst und *schießt*!

  Aber trifft es auch? Das hängt davon ab, wie gut ihr das Auto einstellt. Wer von euch braucht die wenigsten Versuche bis zum Tor?
]

== Wie funktioniert das?

#kasten(art: "idee")[
  Das Auto fährt eine bestimmte *Fahrzeit* nach vorne, hält an, und der Servo schlägt den Schussarm nach vorne.

  Die Fahrzeit stellst du mit dem Joystick ein, ohne neu zu programmieren: hoch = länger fahren, runter = kürzer. So könnt ihr auf dem Spielfeld so lange tüfteln, bis jeder Schuss sitzt. Genau so arbeiten echte Ingenieure: *ausprobieren, messen, verbessern*.
]

#block(fill: white, radius: 6pt, inset: 4pt, width: 100%, bild("09-kick-seite.png", beschreibung: "Seitenansicht: Bein in Ruhe (25°) und beim Schuss (90°), mit Ball", hoehe: 7cm, fit: "contain"))
#align(center, text(size: 9pt, fill: farben.grau)[Links: Ruhestellung, Servo auf 25°. Rechts: Schuss, Servo auf 90°. Das Bein schwingt nie höher als waagerecht.])

== Bauen

#bauschritt(1, "09-bau-1.png", teile: (("–", "keine neuen Teile: nur die 2 schwarzen Pins umstecken"),), beschreibung: "Render: Ultraschallsensor zwei Löcher höher")[*Platz machen.* Zieh die zwei schwarzen Pins aus dem Sensor, schieb ihn zwei Löcher höher und steck ihn dort wieder fest. Jetzt passt der Kick-Motor darunter.]
#bauschritt(2, "09-bau-2.png", teile: (("1×", "Servo (grau)"), ("2×", "schwarzer Pin"), ("1×", "rote Achse, 2 lang"), ("1×", "dünner grauer Balken, 5 lang")), beschreibung: "Render: Servo vorne am grauen Querbalken, Bein schräg nach unten")[*Der Schussarm.* Steck den grauen Servo mit zwei schwarzen Pins vorne an den grauen Querbalken, schieb die rote Achse in den Servo und steck das Bein darauf. Es hängt schräg nach vorne unten.]
#bauschritt(3, "09-bau-3.png", beschreibung: "Foto: Servo-Kabel an S1")[*Anschließen.* Servo an *S1*. Die Motoren bleiben an M1 und M2.]

== Programmieren: Schritt für Schritt

#code-paar(k, "roboelfmeter", teil: "motoren", nummer: 1, titel: "Dein Motor-Block")[
  Wieder dabei: dein eigener Block `motoren`.
]

#code-paar(k, "roboelfmeter", teil: "start", nummer: 2, titel: "Aufstellen")[
  Die Fahrzeit ist in *Zehntelsekunden* gespeichert: 10 bedeutet 1 Sekunde. Der Schussarm geht in die Ausgangsposition (25°).
]

#code-paar(k, "roboelfmeter", teil: "einstellen", nummer: 3, titel: "Einstellen mit dem Joystick")[
  Das Display zeigt die Fahrzeit. Joystick hoch: plus 1. Joystick runter: minus 1.
]

#code-paar(k, "roboelfmeter", teil: "schuss", nummer: 4, titel: "Schuss!")[
  Taste A: Losfahren, die eingestellte Zeit warten, anhalten. Dann schnell das Bein auf 90° (waagerecht nach vorne) und wieder zurück auf 25°. Zack!
]

#kasten(art: "profi", titel: "Python-Ecke")[
  Warum Zehntel? Computer rechnen mit Kommazahlen manchmal komisch: 0.1 + 0.2 ergibt in Python `0.30000000000000004`! Mit ganzen Zahlen passiert das nicht. Erst ganz am Ende teilen wir durch 10.
]

#pagebreak(weak: true)
== Das ganze Programm

#code-ganz(k, "roboelfmeter")

#kasten(art: "achtung", titel: "Wenn es nicht klappt")[
  - *Der Schuss ist zu schwach:* Ein längeres Bein schießt härter. Den Winkel aber nicht über 90° stellen, sonst fliegt der Ball nach oben oder das Bein stößt an den Sensor-Halter.
  - *Der Arm trifft den Ball nicht:* Hält das Auto zu früh oder zu spät an? Stelle die Fahrzeit nach.
  - *Das Bein schwingt nach hinten statt nach vorne:* Dann ist der Servo andersherum eingebaut. Nimm 155° für die Ruhe und 90° für den Schuss.
  - *Das Auto fährt schief:* Ein Motor ist etwas schneller. Probiere `motoren (60) (57)`.
]

== Probier mal!

#kasten(art: "probier")[
  + *Ecke wählen:* Mit Joystick links und rechts dreht sich das Auto vor dem Schuss ein Stück in die Ecke.
  + *Turnier:* Jeder hat 5 Versuche. Wer trifft am öftesten?
  + *Torjäger (für Profis):* Das Auto sucht den Ball selbst! Die Lösung findest du im Kapitel „Für Profis“.
]
