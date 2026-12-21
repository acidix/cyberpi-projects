#import "../lib/vorlage.typ": *

#let k = "08-robo-tor"

#projekt(
  nr: 8,
  titel: "Robo-Tor",
  untertitel: "Ein Tor, das Tore zählt, mit Torwart!",
  stufe: "2",
  schwer: 2,
  zeit: "2 Nachmittage",
  teile: ("CyberPi mit Pocket Shield", "Ultraschallsensor", "Geekservo-Servo", "Lego-Technic-Teile", "kleiner Softball (5–7 cm)", "ein Spültuch oder Stück Filz"),
  bild-datei: "08-robotor-held.png",
  bild-text: "Lego-Tor mit Netz-Tasche hinten, kleiner Lego-Torwart an einem Servo, ein Softball rollt hinein, CyberPi zeigt TOOOR!",
)[
  Jetzt baust du dir dein eigenes Stadion! Dein *Robo-Tor* merkt, wenn ein Ball reingeht, zählt die Tore und feiert jeden Treffer mit Licht und Torhymne.

  Und damit es nicht zu leicht wird, steht ein *Robo-Torwart* drin. Er springt wild hin und her. Wer trifft trotzdem?
]

== Wie funktioniert das?

#kasten(art: "idee")[
  Hinten im Tor ist eine *Tasche*: Der Ball rollt über eine flache Schwelle, prallt an die Rückwand und bleibt auf dem Tuch liegen. Genau darüber hängt der Ultraschallsensor und schaut nach unten.

  - Ist die Tasche leer, misst der Sensor den Boden der Tasche: weit weg.
  - Liegt der Ball drin, ist etwas viel näher: *Tor!*

  Der Torwart hängt an einem *Servo*. Ein Servo ist ein Motor, der sich nicht dauernd dreht, sondern genau auf einen Winkel fährt, zum Beispiel 45° oder 135°.
]

#block(fill: white, radius: 6pt, inset: 4pt, width: 100%, bild("08-tor-seite.png", beschreibung: "Seitenansicht: Sensor über der Tasche, Abstände zu Ball und Boden", hoehe: 6.5cm, fit: "contain"))
#align(center, text(size: 9pt, fill: farben.grau)[Leere Tasche: etwa 10 cm bis zum Boden. Mit Ball: nur noch 3 bis 6 cm. Die Grenze im Programm liegt dazwischen, bei 8 cm.])

== Bauen

#bauschritt(1, "08-bau-1.png", teile: (("2×", "grauer Balken, 11 lang"), ("1×", "schwarzer Balken, 13 lang"), ("1×", "schwarzer Balken, 11 lang"), ("1×", "blauer langer Pin"), ("3×", "schwarzer Pin")), beschreibung: "Render: Torrahmen")[*Der Torrahmen.* Steck zwei lange graue Pfosten mit zwei schwarzen Balken oben zu einem großen Tor zusammen.]
#bauschritt(2, "08-bau-2a.png", teile: (("2×", "schwarzer Balken, 11 lang"), ("2×", "türkiser Balken, 11 lang"), ("4×", "schwarzer Pin")), beschreibung: "Render: Seitenwände")[*Die Seitenwände.* Steck an jeden Pfosten zwei Balken, die nach hinten zeigen. So bekommt das Tor Seitenwände.]
#bauschritt(3, "08-bau-2b.png", teile: (("2×", "dunkelgrauer Balken, 7 lang"), ("4×", "schwarzer Pin"), ("1×", "schwarze Platte 1×12"), ("1×", "türkise Platte 1×6"), ("1×", "schwarze Platte 1×2"), ("1×", "Spültuch oder Filz"), ("1×", "Streifen Klebeband")), beschreibung: "Render: hintere Pfosten, Schwelle und Tuch")[*Schwelle und Tasche.* Steck hinten zwei kurze Pfosten an, leg die flache Schwelle vors Tor und das Tuch in die Tasche. Mit einem Streifen Klebeband bleibt die Schwelle liegen.]
#bauschritt(4, "08-bau-2c.png", teile: (("3×", "türkiser Balken, 9 lang"), ("4×", "schwarzer Pin")), beschreibung: "Render: Rückwand")[*Die Rückwand.* Steck drei türkise Balken quer an die hinteren Pfosten. Das ist die Wand, an der der Ball stoppt.]
#bauschritt(5, "08-bau-3.png", teile: (("4×", "dunkelgrauer Balken, 7 lang"), ("6×", "schwarzer Pin"), ("1×", "Ultraschallsensor")), beschreibung: "Render: Sensor-Galgen über der Tasche")[*Das Auge.* Baue oben in der Mitte einen Galgen und häng den Ultraschallsensor so, dass seine Augen nach unten in die Tasche schauen.]
#bauschritt(6, "08-bau-4a.png", teile: (("2×", "grüner Balken, 3 lang"), ("4×", "schwarzer Pin"), ("1×", "Servo")), beschreibung: "Render: Servo-Halter an der Latte")[*Der Servo.* Steck zwei grüne Halter vorne an den oberen Balken und befestige den Servo daran.]
#bauschritt(7, "08-bau-4b.png", teile: (("1×", "rote Achse, 2 lang"), ("1×", "dünner grauer Balken, 5 lang"), ("1×", "türkiser Balken, 7 lang"), ("1×", "dunkelgrauer Balken, 7 lang"), ("4×", "schwarzer Pin"), ("1×", "CyberPi")), beschreibung: "Render: Torwart-Arm und CyberPi-Konsole")[*Torwart und Gehirn.* Steck den Torwart-Arm auf den Servo und den CyberPi auf die Konsole rechts außen. Wichtig: Stell den Servo vorher auf 90°, dann hängt der Arm genau senkrecht.]
#bauschritt(8, "08-bau-5.png", beschreibung: "Foto: Kabel am Tor")[*Anschließen.* Servo an *S1*, den Sensor mit dem mBuild-Kabel an den CyberPi.]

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
  - *Ein großer Ball wird nicht gezählt:* Ist er sehr nah am Sensor (unter 3 cm), misst der Sensor Quatsch. Nimm einen kleineren Ball oder häng den Sensor ein Loch höher.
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
