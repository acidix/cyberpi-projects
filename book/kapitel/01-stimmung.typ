#import "../lib/vorlage.typ": *

#let k = "01-stimmung"

#projekt(
  nr: 1,
  titel: "Stimmungs-Anzeige",
  untertitel: "Dein CyberPi zeigt, wie du dich fühlst",
  stufe: "1",
  schwer: 1,
  zeit: "1 Nachmittag",
  teile: ("CyberPi", "Pocket Shield"),
  bild-datei: "01-stimmung-held.png",
  bild-text: "CyberPi auf einem Schreibtisch, Display zeigt ein großes :-), LEDs leuchten grün, Kinderzimmer im Hintergrund",
)[
  Manchmal ist man super drauf. Manchmal müde. Und manchmal so richtig wütend!

  In deinem ersten Projekt wird der CyberPi zu deiner *Stimmungs-Anzeige*. Drückst du den Joystick in eine Richtung, zeigt er ein Gesicht, leuchtet in einer passenden Farbe und spielt einen Ton dazu.

  Hängt ihn an die Zimmertür, dann weiß jeder sofort, wie die Laune ist!
]

== Wie funktioniert das?

#kasten(art: "idee")[
  Der CyberPi schaut immer wieder nach: *Wird der Joystick gerade gedrückt? Und wohin?* Das macht er so schnell, viele Male pro Sekunde, dass es sich anfühlt, als würde er sofort reagieren.

  Dafür gibt es die *Schleife* „wiederhole fortlaufend“. Alles darin wird immer und immer wieder ausgeführt, bis du den CyberPi ausschaltest.
]

#align(center, table(
  columns: 4, inset: 8pt, stroke: 0.8pt + farben.grau, align: center,
  fill: (x, y) => if y == 0 { farben.rasen.lighten(80%) },
  [*Joystick*], [*Gesicht*], [*Farbe*], [*Stimmung*],
  [hoch], [`:-)`], [grün], [super!],
  [runter], [`:-(`], [blau], [traurig],
  [links], [`>:-(`], [rot], [wütend],
  [rechts], [`-_- Zzz`], [lila], [müde],
))

== Programmieren: Schritt für Schritt

#code-paar(k, "stimmung", teil: "start", nummer: 1, titel: "Start")[
  Wenn der CyberPi startet, löscht er den Bildschirm und fragt freundlich nach.
]

#kasten(art: "profi", titel: "Python-Ecke")[
  Der gelbe Startblock „wenn CyberPi gestartet wird“ heißt in Python `@event.start` mit `def on_start():` darunter. Alles, was darunter *eingerückt* steht (also 4 Leerzeichen weiter rechts), läuft los, sobald der CyberPi startet. Genau so schreibt es auch mBlock: Klick in mBlock rechts auf den orangen Reiter „</>“, dann siehst du den Python-Code zu deinen Blöcken.
]

#code-paar(k, "stimmung", teil: "froh", nummer: 2, titel: "Gute Laune")[
  *Wenn* der Joystick nach oben gedrückt wird, zeigt der CyberPi ein lachendes Gesicht, schaltet die LEDs grün und spielt drei Töne, die nach oben klettern. Das klingt fröhlich!
]

#kasten(art: "idee", titel: "Töne und Hertz")[
  Ein Ton ist eine Schwingung. *Hertz (Hz)* sagt, wie oft pro Sekunde die Luft schwingt. 523 Hz ist das C, 659 Hz das E und 784 Hz das G. Hohe Zahl = hoher Ton.
]

#code-paar(k, "stimmung", teil: "traurig", nummer: 3, titel: "Traurig")[
  Joystick nach unten: ein trauriges Gesicht, blaues Licht und zwei Töne, die nach *unten* gehen.
]

#code-paar(k, "stimmung", teil: "wuetend", nummer: 4, titel: "Wütend")[
  Links heißt: Grrr! Ein sehr tiefer, langer Ton klingt wie ein Knurren.
]

#code-paar(k, "stimmung", teil: "muede", nummer: 5, titel: "Müde")[
  Rechts: Gähn. Lila Licht und ein langer, ruhiger Ton.
]

#kasten(art: "profi", titel: "Python-Ecke")[
  „wiederhole fortlaufend“ heißt in Python `while True:`. Das bedeutet „solange *wahr* ist“, und wahr ist immer wahr, also läuft die Schleife für immer. Die Joystick-Richtungen heißen auf Englisch: `"up"`, `"down"`, `"left"`, `"right"`.
]

#pagebreak(weak: true)
== Das ganze Programm

#code-ganz(k, "stimmung")

#kasten(art: "achtung", titel: "Wenn es nicht klappt")[
  - *Nichts passiert:* Steht mBlock auf *Hochladen*? Ist der Pocket Shield eingeschaltet?
  - *Die Gesichter flackern nicht, aber der Ton kommt nicht:* Ist die Lautstärke ganz leise gestellt?
]

== Probier mal!

#kasten(art: "probier")[
  + *Mehr Gefühle:* Der Joystick kann auch *gedrückt* werden („Mitte“). Welche Stimmung fehlt noch? Überrascht? Verliebt?
  + *Eigene Gesichter:* Erfinde neue Gesichter aus Zeichen, zum Beispiel `^_^` oder `o_O`.
  + *Taste B = Party:* Bei Taste B leuchten die LEDs im Regenbogen.
]
