#import "../lib/vorlage.typ": *

#let k = "05-elfmeterschiessen"

#projekt(
  nr: 5,
  titel: "Elfmeterschießen",
  untertitel: "Du gegen den Robo-Torwart",
  stufe: "1",
  schwer: 2,
  zeit: "1–2 Nachmittage",
  teile: ("CyberPi", "Pocket Shield (für den Akku)", "ruhige Hände und Nerven aus Stahl"),
  bild-datei: "05-elfmeter-held.png",
  bild-text: "CyberPi in Kinderhänden, auf dem Display „TOOOR!“, LEDs leuchten im Regenbogen, im Hintergrund ein Stadion-Poster",
)[
  Champions-League-Finale. Nachspielzeit vorbei. Es steht unentschieden. Jetzt entscheidet das *Elfmeterschießen*!

  Du legst dir den Ball zurecht. Gegenüber steht der Robo-Torwart, und er hat keine Nerven. Wohin springt er? Links? Rechts? Bleibt er stehen?

  Du *kippst* deinen CyberPi, um zu zielen, und drückst *A* zum Schießen. Fünf Schüsse. Wie viele Tore schaffst du?
]

== Wie funktioniert das Spiel?

#kasten(art: "idee")[
  Der CyberPi merkt, wie du ihn hältst. Dafür hat er einen *Bewegungssensor* eingebaut, wie ein Handy, das sich dreht, wenn du es kippst.

  - Kippst du ihn nach *links*, schießt du nach links.
  - Kippst du ihn nach *rechts*, schießt du nach rechts.
  - Hältst du ihn *gerade*, schießt du in die Mitte.

  Der Robo-Torwart wählt per *Zufall* eine Ecke. Springt er in deine Ecke: gehalten. Sonst: *TOOOR!*
]

#block(breakable: false)[
Damit sich der Computer Ecken merken kann, geben wir ihnen Nummern:

#align(center, table(
  columns: 3, inset: 8pt, stroke: 0.8pt + farben.grau, align: center,
  fill: (x, y) => if y == 0 { farben.rasen.lighten(80%) },
  [*1*], [*2*], [*3*],
  [links], [Mitte], [rechts],
))
]

Eine Zahl, die sich der Computer merkt, heißt *Variable*. Stell sie dir vor wie eine Schachtel mit einem Namen drauf. In unserem Spiel gibt es drei Schachteln: `Tore`, `Ziel` und `Torwart`.

== Programmieren: Schritt für Schritt

Links siehst du immer das Scratch-Programm, rechts dasselbe in *Python*. Baue zuerst die Scratch-Version. Wenn du magst, vergleiche danach: Was ist gleich? Was ist anders?

#code-paar(k, "elfmeter", teil: "anstoss", nummer: 1, titel: "Anstoß")[
  Am Anfang hat noch niemand ein Tor geschossen. Also legen wir die Variable `Tore` an und setzen sie auf 0.
]

#kasten(art: "profi", titel: "Python-Ecke")[
  In Python müssen wir am Anfang sagen, welche Werkzeugkisten wir brauchen: `import cyberpi` für den CyberPi, `random` für den Zufall und `time` für die Uhr.
]

#code-paar(k, "elfmeter", teil: "zielen", nummer: 2, titel: "Zielen und schießen")[
  Der CyberPi zeigt an, was zu tun ist, und *wartet*, bis du A drückst. In genau diesem Moment schaut er nach: Wie wird er gerade gehalten? Danach kommt die Nummer der Ecke in die Schachtel `Ziel`.
]

#kasten(art: "profi", titel: "Python-Ecke")[
  Scratch sagt *„wenn … dann … sonst“*, Python sagt `if` … `else`. Und das verschachtelte „sonst wenn“ heißt in Python einfach `elif`. Das ist kürzer!

  Wichtig in Python: Alles, was *eingerückt* ist (also weiter rechts steht), gehört zu der Zeile darüber, genau wie die Blöcke in der Scratch-Klammer.
]

#code-paar(k, "elfmeter", teil: "torwart", nummer: 3, titel: "Der Robo-Torwart springt")[
  Jetzt würfelt der Torwart: eine zufällige Zahl zwischen 1 und 3. Niemand weiß vorher, wohin er springt, nicht mal der CyberPi selbst!
]

#code-paar(k, "elfmeter", teil: "entscheidung", nummer: 4, titel: "Tor oder gehalten?")[
  Haben `Ziel` und `Torwart` dieselbe Nummer? Dann hat der Torwart den Ball. Wenn nicht: Tor! Wir zählen `Tore` um 1 hoch, lassen die LEDs im Regenbogen leuchten und spielen eine kleine Tor-Melodie.
]

#code-paar(k, "elfmeter", teil: "abpfiff", nummer: 5, titel: "Abpfiff")[
  Nach fünf Schüssen zeigt der CyberPi an, wie viele Tore du geschafft hast.
]

== Das ganze Programm

#code-ganz(k, "elfmeter", intro: [Die Schritte 2 bis 4 stehen in einer *Schleife*: „wiederhole 5“ (in Python: `for schuss in range(5)`). So bekommst du fünf Schüsse, ohne alles fünfmal hinzuschreiben.])

#kasten(art: "achtung", titel: "Wenn es nicht klappt")[
  - *Der CyberPi reagiert nicht:* Hast du das Programm *hochgeladen* (Upload-Modus) und ist der Pocket Shield eingeschaltet?
  - *Immer nur Mitte:* Kippe den CyberPi deutlicher, und zwar *während* du A drückst.
]

== Probier mal!

#kasten(art: "probier")[
  + *Torwart verrät sich:* Zeige nach jedem Schuss an, wohin der Torwart gesprungen ist.
  + *Zwei Spieler:* #kind1 gegen #(kind2)! Wer schießt mehr Tore? Ihr braucht dafür zwei Variablen, #raw("Tore " + kind1) und #raw("Tore " + kind2).
  + *Stadion-Sound:* Erfinde deine eigene Tor-Melodie. Wie klingt die Torhymne von RB Leipzig, Barça oder Real?
  + *Profi-Torwart:* Mach den Torwart schlauer: Er springt öfter in die Ecke, in die du beim letzten Mal geschossen hast.
]
