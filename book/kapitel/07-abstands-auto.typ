#import "../lib/vorlage.typ": *

#let k = "07-abstands-auto"

#projekt(
  nr: 7,
  titel: "Abstands-Auto",
  untertitel: "Stopp vor jeder Wand",
  stufe: "2",
  schwer: 2,
  zeit: "1 Nachmittag",
  teile: ("Auto aus Projekt 6", "Ultraschallsensor (mBuild)", "mBuild-Kabel", "Lego-Teile für die Halterung"),
  bild-datei: "07-abstand-held.png",
  bild-text: "Lego-Roboterauto mit Ultraschall-'Augen' vorne stoppt kurz vor einer Wand aus Bauklötzen, LEDs leuchten rot",
)[
  Echte Autos haben einen *Notbremsassistenten*: Sie bremsen von selbst, bevor es kracht. Das kann dein Auto auch!

  Du gibst ihm *Augen*: einen Ultraschallsensor. Damit misst das Auto, wie weit die nächste Wand entfernt ist. Kommt es zu nah: Vollbremsung! Und wie bei einer Einparkhilfe piept es immer schneller, je näher die Wand kommt.
]

== Wie sieht ein Auto mit Ultraschall?

#kasten(art: "idee")[
  Der Sensor macht es wie eine *Fledermaus*: Er schickt einen Ton los, der so hoch ist, dass Menschen ihn nicht hören können. Der Ton prallt an der Wand ab und kommt zurück wie ein Echo.

  Der Sensor misst, *wie lange* das Echo braucht. Je länger, desto weiter weg ist die Wand. Daraus rechnet er die Entfernung in Zentimetern aus.
]

== Bauen

#bauschritt(1, "07-bau-1-vorne.png", teile: (("2×", "schwarzer Balken, 7 lang"), ("1×", "grauer Balken, 5 lang"), ("2×", "blauer langer Pin"), ("2×", "schwarzer Pin"), ("1×", "Ultraschallsensor")), beschreibung: "Render von vorne: Ultraschallsensor auf zwei senkrechten Balken vorne am Auto")[*Die Augen.* Steck zwei lange schwarze Balken senkrecht vorne an den Rahmen, halte sie unten mit dem grauen Querbalken und zwei blauen Pins fest und drück den Sensor mit zwei schwarzen Pins vorne drauf. Seine Augen schauen genau nach vorne.]
#bauschritt(2, "07-bau-2.png", beschreibung: "Studio-Render oder Foto: Ultraschallsensor mit mBuild-Kabel am CyberPi")[*Anschließen.* Verbinde den Sensor mit dem mBuild-Kabel mit dem CyberPi (Anschluss an der Seite).]

== Programmieren: Schritt für Schritt

#code-paar(k, "abstand", teil: "motoren", nummer: 1, titel: "Dein Motor-Block")[
  Den Block `motoren` kennst du schon aus der Fahrschule.
]

#code-paar(k, "abstand", teil: "start", nummer: 2, titel: "Startknopf")[
  Wieder gilt: Erst losfahren, wenn A gedrückt wird.
]

#code-paar(k, "abstand", teil: "messen", nummer: 3, titel: "Messen")[
  Der Sensor misst den Abstand. Die Zahl kommt in die Variable `Abstand` und wird angezeigt.
]

#code-paar(k, "abstand", teil: "fahren", nummer: 4, titel: "Bremsen oder fahren?")[
  Unter 15 Zentimetern: anhalten und rot leuchten. Sonst: weiterfahren mit grünem Licht.
]

#code-paar(k, "abstand", teil: "piepen", nummer: 5, titel: "Die Einparkhilfe")[
  Unter 40 Zentimetern piept das Auto. Der Trick: Nach jedem Piep wartet es `Abstand / 100` Sekunden. Bei 40 cm sind das 0,4 Sekunden, bei 20 cm nur noch 0,2. Je näher, desto schneller piept es!
]

#kasten(art: "profi", titel: "Python-Ecke")[
  `round(abstand)` rundet die Zahl, damit auf dem Display „23 cm“ steht und nicht „23.4871 cm“.
]

#pagebreak(weak: true)
== Das ganze Programm

#code-ganz(k, "abstand")

#kasten(art: "achtung", titel: "Wenn es nicht klappt")[
  - *Das Auto bremst nicht:* Schaut der Sensor gerade nach vorne? Zeigt er schräg nach unten, sieht er nur den Boden.
  - *Es fährt gegen Stuhlbeine:* Dünne Dinge reflektieren den Schall schlecht. Weiche Sachen wie Kissen oder Vorhänge schlucken ihn. Teste mit einer Wand oder einem Karton.
  - *Der Abstand ist immer 0 oder sehr groß:* Steckt das mBuild-Kabel richtig?
]

== Probier mal!

#kasten(art: "probier")[
  + *Ausweichen:* Statt anzuhalten, setzt das Auto ein Stück zurück, dreht sich und fährt weiter.
  + *Staubsauger-Roboter:* Mit Ausweichen fährt dein Auto von allein durch das ganze Zimmer.
  + *Langsam ranfahren:* Je näher die Wand, desto langsamer fährt das Auto.
]
