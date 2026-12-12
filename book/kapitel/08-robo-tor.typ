#import "../lib/vorlage.typ": *

#let k = "08-robo-tor"

#projekt(
  nr: 8,
  titel: "Robo-Tor",
  untertitel: "Ein Tor, das Tore zählt, mit Torwart!",
  stufe: "2",
  schwer: 2,
  zeit: "2 Nachmittage",
  teile: ("CyberPi mit Pocket Shield", "Ultraschallsensor", "Geekservo-Servo", "Lego-Technic-Teile", "kleiner Softball (5–7 cm)"),
  bild-datei: "08-robotor-held.png",
  bild-text: "Lego-Tor mit Netz-Tasche hinten, kleiner Lego-Torwart an einem Servo, ein Softball rollt hinein, CyberPi zeigt TOOOR!",
)[
  Jetzt baust du dir dein eigenes Stadion! Dein *Robo-Tor* merkt, wenn ein Ball reingeht, zählt die Tore und feiert jeden Treffer mit Licht und Torhymne.

  Und damit es nicht zu leicht wird, steht ein *Robo-Torwart* drin. Er springt wild hin und her. Wer trifft trotzdem?
]

== Wie funktioniert das?

#kasten(art: "idee")[
  Hinten im Tor ist eine *Tasche*: Der Ball rollt hinein und bleibt liegen. Genau darüber hängt der Ultraschallsensor und schaut nach unten.

  - Ist die Tasche leer, misst der Sensor den Boden der Tasche: weit weg.
  - Liegt der Ball drin, ist etwas viel näher: *Tor!*

  Der Torwart hängt an einem *Servo*. Ein Servo ist ein Motor, der sich nicht dauernd dreht, sondern genau auf einen Winkel fährt, zum Beispiel 45° oder 135°.
]

== Bauen

#bauschritt(1, "08-bau-1.png", beschreibung: "Studio-Render: Torrahmen mit zwei Pfosten und Latte")[*Der Torrahmen.* Zwei Pfosten und eine Latte. Das Tor muss etwa doppelt so breit sein wie der Ball.]
#bauschritt(2, "08-bau-2.png", beschreibung: "Studio-Render: schräge Rampe hinter der Torlinie, die in eine Tasche führt")[*Die Tasche.* Hinter der Torlinie führt eine kleine Rampe nach unten in eine Tasche. Dort bleibt der Ball liegen.]
#bauschritt(3, "08-bau-3.png", beschreibung: "Studio-Render: Ultraschallsensor über der Tasche, nach unten gerichtet")[*Das Auge.* Befestige den Ultraschallsensor über der Tasche, sodass er nach unten schaut.]
#bauschritt(4, "08-bau-4.png", beschreibung: "Studio-Render: Torwart-Arm aus Lochbalken am Servo, Servo mittig unter der Latte")[*Der Torwart.* Baue aus einem Lochbalken einen Torwart-Arm und stecke ihn auf den Servo. Der Servo sitzt mittig über dem Tor.]
#bauschritt(5, "08-bau-5.png", beschreibung: "Studio-Render oder Foto: CyberPi seitlich am Tor, Servo an S1, Sensor am mBuild-Anschluss")[*Anschließen.* CyberPi seitlich ans Tor. Servo an *S1*, Sensor an den mBuild-Anschluss.]

#kasten(art: "achtung", titel: "Erst messen!")[
  Wie weit ist der Boden der Tasche weg, wie nah der Ball? Das ist bei jedem Tor anders. Baue dir ein kleines Testprogramm, das in einer Schleife den *Abstand zu einem Objekt* anzeigt. Miss einmal ohne und einmal mit Ball. Die Grenze im Programm (8 cm) muss *zwischen* den beiden Zahlen liegen.
]

== Programmieren: Schritt für Schritt

#code-paar(k, "robotor", teil: "start", nummer: 1, titel: "Anpfiff")[
  Noch keine Tore. Die Stoppuhr startet: Mit ihr entscheiden wir, wann der Torwart springt.
]

#code-paar(k, "robotor", teil: "ball", nummer: 2, titel: "Tooor!")[
  Liegt der Ball in der Tasche? Dann: Tor zählen, groß anzeigen, Regenbogen, Torhymne. Danach wartet der CyberPi, bis du den Ball herausnimmst. Sonst würde er dasselbe Tor immer wieder zählen!
]

#code-paar(k, "robotor", teil: "torwart", nummer: 3, titel: "Der Torwart springt")[
  Alle 0,8 Sekunden springt der Torwart auf einen zufälligen Winkel zwischen 45° und 135°. Dann wird die Stoppuhr zurückgesetzt, und es geht von vorne los.
]

#kasten(art: "idee", titel: "Zwei Dinge gleichzeitig")[
  Der CyberPi muss gleichzeitig auf den Ball achten *und* den Torwart bewegen. Der Trick: In jeder Runde der Schleife schaut er *kurz* nach dem Ball und *kurz* nach der Stoppuhr. Weil die Schleife so schnell läuft, sieht es aus, als passiere beides gleichzeitig.
]

#pagebreak(weak: true)
== Das ganze Programm

#code-ganz(k, "robotor")

#kasten(art: "achtung", titel: "Wenn es nicht klappt")[
  - *Es zählt Tore ohne Ball:* Die Grenze ist zu groß. Miss noch einmal (siehe „Erst messen!“).
  - *Der Torwart zittert nur:* Ist der Arm zu schwer? Baue ihn leichter.
  - *Der Torwart bewegt sich gar nicht:* Steckt der Servo an S1? Richtig herum (braunes oder schwarzes Kabel = Minus)?
]

== Probier mal!

#kasten(art: "probier")[
  + *Torwart per Joystick:* Einer schießt, der andere steuert den Torwart mit dem Joystick. Links = 135°, rechts = 45°.
  + *Elfmeterschießen:* Nach 5 Schüssen ist Schluss, und das Display zeigt das Ergebnis.
  + *Schwierigkeitsstufen:* Mit Taste A wird der Torwart schneller, mit B langsamer.
]
