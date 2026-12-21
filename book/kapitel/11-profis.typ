#import "../lib/vorlage.typ": *

#sonderkapitel(titel: "Für Profis", untertitel: "Python-Spickzettel und drei Profi-Missionen", teil: "hinten", farbe: farben.leipzig.darken(20%))

Du hast alle zehn Projekte geschafft? Dann bist du jetzt bereit für *echtes Python*. In diesem Kapitel gibt es kein Scratch mehr, nur noch Code.

== Spickzettel: Scratch → Python

#table(
  columns: (1fr, 1.3fr), inset: 7pt, stroke: 0.6pt + farben.grau.lighten(40%),
  fill: (x, y) => if y == 0 { farben.leipzig.lighten(85%) } else if calc.even(y) { farben.hell },
  [*Scratch*], [*Python*],
  [wenn CyberPi gestartet wird], [`@event.start` + `def on_start():`],
  [setze [Tore] auf (0)], [`tore = 0`],
  [ändere [Tore] um (1)], [`tore = tore + 1`],
  [wiederhole (5)], [`for i in range(5):`],
  [wiederhole fortlaufend], [`while True:`],
  [wiederhole bis \<…\>], [`while not …:`],
  [warte bis \<…\>], [`while not …:` + `pass`],
  [wenn \<…\>, dann / sonst], [`if …:` / `else:`],
  [sonst wenn], [`elif …:`],
  [\<… und …\>, \<… oder …\>, \<nicht …\>], [`and`, `or`, `not`],
  [(…) = (…)], [`==` (zwei Gleichheitszeichen!)],
  [zufällige Zahl zwischen (1) und (6)], [`random.randint(1, 6)`],
  [warte (2) Sekunde(n)], [`time.sleep(2)`],
  [verbinde [Tore: ] mit (Tore)], [`"Tore: " + str(tore)`],
  [Eigener Block (Definiere …)], [`def name(…):`],
)

#kasten(art: "achtung", titel: "Die drei häufigsten Python-Fehler")[
  + *Einrückung vergessen:* Was in eine Schleife oder ein `if` gehört, muss 4 Leerzeichen weiter rechts stehen.
  + *Doppelpunkt vergessen:* Hinter `if`, `else`, `for`, `while` und `def` steht immer ein `:`.
  + *`=` statt `==`:* Ein `=` speichert etwas. Zwei `==` vergleichen.
]

== Mission 1: Die Bestenliste

Wie schnell bist du *wirklich*? Dieses Programm misst deine Reaktionszeit in Millisekunden, fünf Runden lang. Neu ist die *Liste*: eine Variable, in die viele Werte passen. Am Ende wird sie sortiert, und du siehst deine Bestzeit und deinen Durchschnitt.

#code-python("profis", "bestenliste")

#kasten(art: "probier")[
  Schummeln ist möglich: Wer A einfach gedrückt hält, hat eine super Zeit. Kannst du das verhindern?
]

== Mission 2: Der Torjäger

Im Robo-Elfmeter musstest du das Auto genau vor den Ball stellen. Der *Torjäger* findet den Ball selbst: Er dreht sich auf der Stelle, bis der Ultraschallsensor etwas sieht, fährt hin und schießt.

#code-python("profis", "torjaeger")

#kasten(art: "idee", titel: "Neu: Funktionen mit return")[
  `abstand()` ist eine Funktion, die etwas *zurückgibt*. Statt jedes Mal `mbuild.ultrasonic2.get(1)` zu schreiben, reicht `abstand()`. Das Programm wird dadurch viel lesbarer.
]

#kasten(art: "probier")[
  Klappt es nicht beim ersten Mal? Kleine Bälle sind für Ultraschall schwer zu sehen. Nimm einen größeren Ball, und probiere, bei welchem Abstand das Auto anhalten muss (statt 12 cm vielleicht 10 oder 15).
]

== Mission 3: Der P-Regler

Der Linien-Renner aus Projekt 10 wackelt, weil er nur drei Lenkbefehle kennt: links, rechts, geradeaus. Profi-Roboter lenken *stufenlos*: ein bisschen daneben = ein bisschen lenken, weit daneben = stark lenken. Das nennt man *Proportional-Regler* oder kurz *P-Regler*.

#code-python("profis", "p-regler")

#kasten(art: "idee", titel: "So funktioniert der P-Regler")[
  Der Sensor sagt, wie weit die Linie neben der Mitte liegt. Diese *Abweichung* mal `LENKUNG` ergibt die *Korrektur*. Das eine Rad bekommt sie dazu, das andere abgezogen.

  Fährt das Auto von der Linie *weg* statt zu ihr hin? Dann mach `LENKUNG` negativ, zum Beispiel `-0.4`.
]

#kasten(art: "probier")[
  Findet den besten Wert für `LENKUNG`: zu klein, und das Auto verpasst Kurven. Zu groß, und es schlingert. Wer schafft die schnellste Runde?
]
