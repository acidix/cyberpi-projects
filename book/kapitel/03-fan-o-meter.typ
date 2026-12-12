#import "../lib/vorlage.typ": *

#let k = "03-fan-o-meter"

#projekt(
  nr: 3,
  titel: "Fan-o-Meter",
  untertitel: "Wer jubelt am lautesten?",
  stufe: "1",
  schwer: 1,
  zeit: "1 Nachmittag",
  teile: ("CyberPi", "Pocket Shield", "kräftige Stimmen"),
  bild-datei: "03-fanometer-held.png",
  bild-text: "Zwei jubelnde Kinder mit Fanschals vor dem CyberPi, die fünf LEDs leuchten von grün bis rot",
)[
  Im Stadion ist es so laut, dass man sein eigenes Wort nicht versteht. Aber *wie* laut eigentlich?

  Dein *Fan-o-Meter* misst es! Die fünf LEDs leuchten wie ein Balken: grün bei leise, rot bei *richtig* laut. Und der CyberPi merkt sich den Rekord.

  Wer schafft es, die rote LED zum Leuchten zu bringen? Fans von Leipzig, Barça oder Real: Jetzt zeigt mal, was ihr drauf habt!
]

== Wie funktioniert das?

#kasten(art: "idee")[
  Das *Mikrofon* im CyberPi misst die Lautstärke als Zahl von 0 (ganz still) bis 100 (ohrenbetäubend). Je lauter, desto mehr LEDs gehen an:

  #align(center, table(
    columns: 5, inset: 6pt, stroke: 0.6pt + farben.grau, align: center,
    [*LED 1*], [*LED 2*], [*LED 3*], [*LED 4*], [*LED 5*],
    [über 10], [über 30], [über 50], [über 70], [über 90],
    [grün], [grün], [gelb], [orange], [rot],
  ))
]

== Programmieren: Schritt für Schritt

#code-paar(k, "fanometer", teil: "start", nummer: 1, titel: "Start")[
  Am Anfang ist der Rekord 0. Den kann jeder schlagen!
]

#code-paar(k, "fanometer", teil: "messen", nummer: 2, titel: "Messen und anzeigen")[
  Die gemessene Lautstärke kommt in die Variable `Laut`. Dann zeigt das Display beides an: was gerade gemessen wird und was der Rekord ist.
]

#code-paar(k, "fanometer", teil: "rekord", nummer: 3, titel: "Neuer Rekord?")[
  Ist es gerade lauter als der bisherige Rekord? Dann ist das der neue Rekord!
]

#code-paar(k, "fanometer", teil: "balken", nummer: 4, titel: "Der LED-Balken")[
  Erst alle LEDs aus. Dann wird für jede LED geprüft, ob es laut genug für sie ist. Am Ende ganz kurz warten, damit die LEDs nicht zu sehr flackern.
]

#kasten(art: "profi", titel: "Python-Ecke")[
  `cyberpi.led.on(0, 255, 0, 1)`: Die ersten drei Zahlen sind die Farbe aus *Rot, Grün und Blau*, jeweils von 0 bis 255. `0, 255, 0` ist also reines Grün. Die letzte Zahl sagt, welche LED gemeint ist.

  Gelb ist übrigens Rot plus Grün: `255, 200, 0`. Mische mal eigene Farben!
]

#pagebreak(weak: true)
== Das ganze Programm

#code-ganz(k, "fanometer")

#kasten(art: "achtung", titel: "Wenn es nicht klappt")[
  - *Die LEDs gehen nie an:* Sprich direkt zum Mikrofon (die kleinen Löcher am CyberPi).
  - *Alles leuchtet immer:* Vielleicht ist es im Raum zu laut? Mach die Grenzen höher, zum Beispiel 20, 40, 60, 80 und 95.
]

== Probier mal!

#kasten(art: "probier")[
  + *Torjubel:* Bei einem neuen Rekord spielt der CyberPi eine kleine Fanfare.
  + *Flüster-Challenge:* Wer schafft es, 10 Sekunden lang *unter* 10 zu bleiben?
  + *Fan-Duell:* #kind1 jubelt, dann #(kind2). Der CyberPi merkt sich beide Rekorde und zeigt am Ende den Sieger.
]
