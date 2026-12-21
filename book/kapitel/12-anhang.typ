#import "../lib/vorlage.typ": *

#sonderkapitel(titel: "Werkstatt-Hilfe", untertitel: "Fehlersuche, Teileliste und Tipps für Mama und Papa", teil: "hinten", farbe: farben.grau)

== Detektiv-Regeln für die Fehlersuche

#block(breakable: false)[
Wenn etwas nicht klappt, gehen Profis so vor:

+ *Ruhig bleiben.* Jeder Fehler hat einen Grund, und den finden wir.
+ *Was genau passiert?* Und was *sollte* passieren? Sagt es laut.
+ *Klein anfangen.* Baue ein Mini-Programm, das nur *eine* Sache testet: Dreht der Motor? Misst der Sensor?
+ *Anzeigen lassen.* Lass Werte auf dem Display anzeigen. Dann siehst du, was der CyberPi „denkt“.
+ *Eine Sache ändern, dann testen.* Nie fünf Dinge auf einmal ändern!
]

== Die häufigsten Probleme

#table(
  columns: (1fr, 1.4fr), inset: 7pt, stroke: 0.6pt + farben.grau.lighten(40%),
  fill: (x, y) => if y == 0 { farben.hell },
  [*Problem*], [*Lösung*],
  [Nichts passiert nach dem Hochladen], [Pocket Shield eingeschaltet? mBlock im Modus *Hochladen*?],
  [mBlock findet den CyberPi nicht], [USB-Kabel neu einstecken, anderes Kabel probieren, mBlock neu starten.],
  [Motoren drehen nicht], [Akku leer? Kabel an M1/M2 richtig herum?],
  [Ein Rad dreht falsch herum], [Im Block `motoren` das Minus entfernen oder Kabel tauschen.],
  [Sensor zeigt immer dieselbe Zahl], [mBuild-Kabel fest einstecken.],
  [Servo zittert], [Arm leichter bauen, Akku laden.],
)

#block(breakable: false)[
== Alle Teile

#table(
  columns: (1fr, auto, 1fr), inset: 7pt, stroke: 0.6pt + farben.grau.lighten(40%),
  fill: (x, y) => if y == 0 { farben.hell },
  [*Teil*], [*Anzahl*], [*Projekte*],
  [CyberPi mit Pocket Shield], [1], [alle],
  [Geekservo-Motor (Lego-kompatibel)], [2], [6, 7, 9, 10],
  [Geekservo-Servo (Lego-kompatibel)], [1], [8, 9],
  [mBuild-Ultraschallsensor 2], [1], [7, 8, 9, 10],
  [mBuild-Quad-RGB-Sensor], [1], [10],
  [mBuild-Kabel], [2], [7–10],
  [Lego Technic (z. B. Set 42227)], [], [6–10],
  [Softball (5–7 cm)], [1], [8, 9],
  [Schwarzes Isolierband, weiße Pappe], [], [10],
)
]

== Für Mama und Papa

#kasten(art: "eltern")[
  - *Installation:* mBlock 5 gibt es für Windows und macOS (mblock.makeblock.com) und als Web-Version. Für die Web-Version braucht der Computer einen kleinen Hilfsdienst (mLink).
  - *Erste Verbindung:* Beim ersten Anschließen kann mBlock ein Firmware-Update für den CyberPi anbieten. Das ist normal und dauert ein paar Minuten.
  - *Python:* Im mBlock-Editor oben rechts von „Blöcke“ auf „Python“ umschalten. Die Python-Programme in diesem Buch laufen im Upload-Modus.
  - *Tempo:* Ein Projekt pro Nachmittag ist genug. Lieber aufhören, solange es Spaß macht.
  - *Stufe 2 und 3:* Bei den Lego-Projekten hilft es, wenn ein Erwachsener beim ersten Anschließen der Motoren und Sensoren dabei ist.
]
