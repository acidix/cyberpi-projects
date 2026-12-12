#import "../lib/vorlage.typ": *

#let k = "04-reaktion"

#projekt(
  nr: 4,
  titel: "Reaktions-Duell",
  untertitel: "Wer ist schneller: " + kind1 + " oder " + kind2 + "?",
  stufe: "1",
  schwer: 2,
  zeit: "1–2 Nachmittage",
  teile: ("CyberPi", "Pocket Shield", "zwei Spieler mit flinken Fingern"),
  bild-datei: "04-reaktion-held.png",
  bild-text: "Zwei Kinderhände links und rechts am CyberPi, Finger über den Tasten A und B, LEDs leuchten grün, Display zeigt JETZT!",
)[
  Torhüter brauchen blitzschnelle Reflexe. Rennfahrer auch. Und du?

  Beim *Reaktions-Duell* hält jeder von euch einen Finger über seine Taste: Spieler A über Taste A, Spieler B über Taste B. Die LEDs leuchten rot … und rot … und plötzlich *grün*! Wer zuerst drückt, bekommt den Punkt.

  Aber Vorsicht: Wer zu früh drückt, macht ein *Foul*, und der Punkt geht an den anderen. Wer zuerst 5 Punkte hat, gewinnt!
]

== Wie funktioniert das?

#kasten(art: "idee")[
  Der CyberPi wartet eine *zufällige Zeit* zwischen 2 und 5 Sekunden. So kann niemand vorher wissen, wann es grün wird.

  Mit der *Stoppuhr* misst er, wie lange schon gewartet wurde. Drückt jemand, *bevor* die Wartezeit um ist, war es ein Foul.
]

== Programmieren: Schritt für Schritt

#code-paar(k, "reaktion", teil: "start", nummer: 1, titel: "Anpfiff")[
  Beide Spieler fangen mit 0 Punkten an.
]

#code-paar(k, "reaktion", teil: "achtung", nummer: 2, titel: "Achtung …")[
  Rotes Licht! Der CyberPi denkt sich eine Wartezeit aus und startet die Stoppuhr. Dann wartet er, bis *entweder* die Zeit um ist *oder* jemand drückt.
]

#kasten(art: "idee", titel: "„oder“")[
  `<A oder B>` ist wahr, wenn *mindestens eins* davon stimmt. Es reicht also, wenn die Zeit um ist *oder* Taste A *oder* Taste B gedrückt wurde.
]

#code-paar(k, "reaktion", teil: "auswertung", nummer: 3, titel: "Foul oder fair?")[
  Ist die Stoppuhr noch *unter* der Wartezeit? Dann hat jemand zu früh gedrückt: Foul! Der andere bekommt den Punkt.

  Sonst wird es grün, „JETZT!“, und der CyberPi wartet, wer zuerst drückt.
]

#code-paar(k, "reaktion", teil: "sieger", nummer: 4, titel: "Abpfiff")[
  Die große Schleife läuft so lange, bis einer 5 Punkte hat. Danach wird der Sieger gefeiert.
]

#kasten(art: "profi", titel: "Python-Ecke")[
  „wiederhole bis …“ gibt es in Python nicht. Stattdessen schreibt man `while not …`, also „solange *nicht* …“. Das bedeutet dasselbe.

  Eine lange Bedingung darf in Python über mehrere Zeilen gehen, wenn sie in Klammern steht.
]

#pagebreak(weak: true)
== Das ganze Programm

#code-ganz(k, "reaktion")

#kasten(art: "achtung", titel: "Wenn es nicht klappt")[
  - *Es zählt immer der Falsche:* Wer ist Spieler A, wer B? Klebt euch kleine Zettel an die Tasten.
  - *Es wird nie grün:* Lass die Tasten los, während die LEDs rot sind!
]

== Probier mal!

#kasten(art: "probier")[
  + *Millisekunden:* Zeige an, wie schnell der Sieger war. Die Stoppuhr mal 1000 ergibt Millisekunden.
  + *Fies:* Manchmal wird es nicht grün, sondern *blau*. Wer dann drückt, macht ein Foul!
  + *Solo-Modus:* Nur ein Spieler. Wie schnell bist du im Schnitt? (Tipp: Im Kapitel „Für Profis“ gibt es eine Bestenliste.)
]
