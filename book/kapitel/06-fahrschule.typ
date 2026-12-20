#import "../lib/vorlage.typ": *

#let k = "06-fahrschule"

#projekt(
  nr: 6,
  titel: "Fahrschule",
  untertitel: "Dein erstes Roboter-Auto",
  stufe: "2",
  schwer: 2,
  zeit: "2 Nachmittage",
  teile: ("CyberPi mit Pocket Shield", "2 Geekservo-Motoren", "2 Lego-Räder mit Reifen", "Lego-Technic-Teile", "ein paar Becher als Hütchen"),
  bild-datei: "06-fahrschule-held.png",
  bild-text: "Lego-Technic-Auto mit CyberPi oben drauf fährt Slalom um Plastikbecher auf einem Holzboden",
)[
  Jetzt wird es ernst: Du baust dein erstes *Roboter-Auto*!

  Zwei Motoren, zwei Räder und der CyberPi als Gehirn. Dann geht es in die Fahrschule: geradeaus fahren, abbiegen, Slalom um Hütchen und am Ende rückwärts einparken.

  Dieses Auto wirst du behalten. Es fährt auch in den Projekten 7, 9 und 10 mit, also bau es stabil!
]

== Wie fährt ein Roboter-Auto?

#kasten(art: "idee")[
  Dein Auto hat kein Lenkrad. Es lenkt wie ein *Panzer* oder ein Bagger: Jedes Rad hat seinen eigenen Motor.

  - Beide Räder gleich schnell vorwärts: *geradeaus*.
  - Linkes Rad vorwärts, rechtes rückwärts: *Drehung nach rechts* auf der Stelle.
  - Linkes Rad schneller als das rechte: *sanfte Rechtskurve*.
]

== Bauen

#bauschritt(1, "06-bau-1.png", teile: (("1×","Rahmen 11×7"),("2×","Balken, 13 lang"),("2×","Balken, 9 lang"),("8×","schwarzer Pin")), beschreibung: "Render: Rahmen mit zwei langen Balken und Querbalken")[*Der Rahmen.* Leg die zwei langen Balken links und rechts neben den großen Rahmen und halte alles von unten mit zwei Querbalken und acht schwarzen Pins zusammen.]
#bauschritt(2, "06-bau-2.png", teile: (("2×","Motor (blau)"),), beschreibung: "Render: zwei blaue Motoren unter dem Rahmen")[*Die Motoren.* Steck die beiden Motoren unter den Rahmen. Die Achslöcher zeigen nach außen zu den Rädern.]
#bauschritt(3, "06-bau-3.png", teile: (("2×","graue Achse, 5 lang"),("2×","Felge"),("2×","Reifen")), beschreibung: "Render: Räder mit Reifen auf den Motorachsen")[*Die Räder.* Schieb in jeden Motor eine graue Achse und steck ein Rad mit Reifen darauf.]
#bauschritt(4, "06-bau-4.png", teile: (("4×","türkiser Balken, 3 lang"),("5×","blauer langer Pin")), beschreibung: "Render: vier türkise Balken als Gleitkufe hinten")[*Die Gleitkufe.* Stapel vier türkise Balken unter das hintere Ende und steck sie mit den blauen Pins fest. Darauf rutscht das Auto hinten über den Boden.]
#bauschritt(5, "06-bau-5.png", teile: (("1×","CyberPi mit Pocket Shield"),), beschreibung: "Render: CyberPi oben auf dem Rahmen")[*Das Gehirn.* Drück den CyberPi mit seinen vier Pins von oben auf den Rahmen. Der Bildschirm zeigt nach oben.]
#bauschritt(6, "06-bau-6.png", beschreibung: "Studio-Render oder Foto: Kabel linker Motor an M1, rechter Motor an M2")[*Die Kabel.* Linker Motor an *M1*, rechter Motor an *M2*. Lege die Kabel so, dass sie nicht in die Räder kommen.]

== Programmieren: Schritt für Schritt

#code-paar(k, "fahrschule", teil: "motoren", nummer: 1, titel: "Dein eigener Block")[
  Weil die Motoren spiegelverkehrt eingebaut sind, muss sich der rechte Motor andersherum drehen, damit beide Räder nach vorne rollen. Damit du nicht jedes Mal daran denken musst, baust du dir einen *eigenen Block*: `motoren (links) (rechts)`. Er dreht das Vorzeichen für den rechten Motor automatisch um.

  In Scratch findest du das unter *Meine Blöcke → Block erstellen*.
]

#kasten(art: "profi", titel: "Python-Ecke")[
  Ein eigener Block heißt in Python *Funktion*. Man baut sie mit `def`. Danach kannst du `motoren(50, 50)` schreiben, so oft du willst.
]

#code-paar(k, "fahrschule", teil: "start", nummer: 2, titel: "Startknopf")[
  Das Auto soll nicht sofort losfahren, sondern erst, wenn du A drückst. Sonst fährt es dir vom Tisch!
]

#code-paar(k, "fahrschule", teil: "route", nummer: 3, titel: "Die Fahrstunde")[
  Jetzt die Route: 2 Sekunden geradeaus, 0,8 Sekunden drehen, 1 Sekunde geradeaus, anhalten. Hupen nicht vergessen!

  Die Zahlen sind die *Leistung* in Prozent: 100 ist Vollgas, 0 ist Stillstand, und eine Minuszahl heißt rückwärts.
]

#kasten(art: "achtung", titel: "Wenn es nicht klappt")[
  - *Ein Rad dreht rückwärts:* Nimm im eigenen Block das Minus weg (Python: `-rechts` wird zu `rechts`). Oder tausche die Kabel M1 und M2.
  - *Das Auto dreht sich im Kreis:* Ein Rad dreht rückwärts, siehe oben.
  - *Die Kurve ist zu weit oder zu kurz:* Ändere die 0.8 Sekunden. Probieren gehört dazu!
  - *Am nächsten Tag fährt es anders:* Ist der Akku voll? Mit leerem Akku sind die Motoren langsamer.
]

#pagebreak(weak: true)
== Das ganze Programm

#code-ganz(k, "fahrschule")

== Probier mal!

#kasten(art: "probier")[
  + *Slalom:* Stell drei Becher in eine Reihe und programmiere einen Slalom drumherum.
  + *Quadrat:* Fahre ein Quadrat und komm genau dort an, wo du gestartet bist. Tipp: „wiederhole 4“.
  + *Einparken:* Baue eine Lego-Garage. Kannst du rückwärts einparken?
  + *Tanz:* Programmiere einen Roboter-Tanz mit Musik und Licht.
]
