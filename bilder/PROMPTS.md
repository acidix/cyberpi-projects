# Bilder fürs Buch

Bilder in `bilder/` ablegen, Dateiname genau wie in der Tabelle. Danach `make` laufen lassen:
fehlende Bilder bleiben als grauer Platzhalter sichtbar, vorhandene werden automatisch eingesetzt.

Es gibt vier Arten von Bildern:

| Art | Wer macht es | Wofür |
|---|---|---|
| **KI** | Bildgenerator (Gemini, ChatGPT …) | Titelbild und die großen Bilder auf der ersten Seite jedes Projekts |
| **Studio** | BrickLink Studio (Render) | Bauschritte der Lego-Projekte (6–10) |
| **Foto** | Handy, Tageslicht | CyberPi-Rundgang, Kabel, Rennstrecke |

## Technik

- **Auflösung:** Für den Druck mindestens 300 dpi. Projektbilder sind im Buch 17 × 7,5 cm groß, also mindestens **2000 × 900 px** (Querformat, etwa 21:9 oder 16:9; der Rand wird automatisch beschnitten). Titelbild 17 × 11 cm, also mindestens **2000 × 1300 px** (3:2).
- **Format:** PNG oder JPG.
- **Der CyberPi im Bild:** KI-Generatoren kennen den CyberPi nicht. Die Prompts beschreiben ihn deshalb: *„a palm-sized handheld microcontroller in a translucent blue case, with a small square color screen in the middle, a white joystick on one side and two small white buttons on the other“*. Wenn ein Generator ein Referenzbild annimmt (Gemini, ChatGPT), gib ihm zusätzlich ein Foto eures echten CyberPi mit. Das Ergebnis wird dadurch viel ähnlicher.
- **Kinder im Bild:** Die Prompts zeigen nur Hände oder Kinder von hinten, keine erkennbaren Gesichter.

## Gemeinsamer Stil (an jeden KI-Prompt anhängen)

```
Style: bright, warm, photorealistic product photography, shallow depth of field, soft natural daylight, vivid but natural colors, clean composition with space around the main object, child-friendly mood. No text, no letters, no logos, no brand names, no watermarks. Wide landscape format 21:9.
```

## KI-Bilder

### `titel.png` – Titelseite (3:2)
```
An inventor's workbench seen from slightly above: in the center a small robot car built from LEGO Technic beams with two wheels, carrying a palm-sized handheld microcontroller in a translucent blue case with a small glowing color screen and a white joystick. Around it: colorful cables, a small ultrasonic sensor with two round "eyes", loose Technic pins and gears, a small foam ball, a roll of black tape. Warm afternoon light from a window, cozy kids' room workshop atmosphere.
```

### `01-stimmung-held.png` – Stimmungs-Anzeige
```
A palm-sized handheld microcontroller in a translucent blue case standing upright on a child's desk, its small square color screen shows a big simple smiley face made of characters, five small LEDs under the screen glow green. Background softly blurred: a kids' room door with a hook, colorful drawings on the wall.
```

### `02-wuerfel-held.png` – Glückswürfel
```
A child's hand shaking a palm-sized handheld microcontroller in a translucent blue case above a colorful board game, slight motion blur on the hand, the small screen clearly shows a big number 6, small LEDs glow in rainbow colors. Board game pieces and a family table in the soft background.
```

### `03-fanometer-held.png` – Fan-o-Meter
```
Two children seen from behind, cheering loudly with raised arms and football scarves in red-white and blue-red colors, in front of a palm-sized handheld microcontroller in a translucent blue case on a table. Its five small LEDs light up like a level meter from green over yellow to red. Living room, energetic stadium mood.
```

### `04-reaktion-held.png` – Reaktions-Duell
```
Close-up from above: two pairs of children's hands on a table, one index finger hovering over a small button on the left side of a palm-sized handheld microcontroller in a translucent blue case, another finger hovering over a button on the right side. The device's LEDs glow bright green. Tension, focus, shallow depth of field.
```

### `05-elfmeter-held.png` – Elfmeterschießen
```
A child's hands holding a palm-sized handheld microcontroller in a translucent blue case tilted to one side like a game controller, its small screen glowing, rainbow LEDs shining. In the softly blurred background a football goal poster on a kids' room wall and a football on the floor. Excitement of a penalty shootout.
```

### `06-fahrschule-held.png` – Fahrschule
```
A small two-wheeled robot car built from LEGO Technic beams, with a palm-sized microcontroller in a translucent blue case mounted on top, driving a slalom around three paper cups on a light wooden floor. Low camera angle at floor level, slight motion blur on the wheels.
```

### `07-abstand-held.png` – Abstands-Auto
```
A small robot car built from LEGO Technic beams, with an ultrasonic distance sensor with two round silver "eyes" mounted at the front and a palm-sized microcontroller in a translucent blue case on top, stopping just a few centimeters before a wall of wooden toy blocks. The car's small LEDs glow red. Floor-level camera, dramatic close call.
```

### `08-robotor-held.png` – Robo-Tor
```
A small football goal built from LEGO Technic beams on a living room floor, with a little goalkeeper arm made of LEGO beams mounted on a small servo motor under the crossbar, an ultrasonic sensor above a pocket behind the goal line, a palm-sized microcontroller in a translucent blue case attached to the side of the goal. A small foam ball is rolling into the goal past the goalkeeper. Floor-level view from the penalty spot.
```

### `09-roboelfmeter-held.png` – Robo-Elfmeter
```
A small robot car built from LEGO Technic beams with a kicking arm at the front, the arm swinging forward and hitting a small foam ball, the ball flying towards a small LEGO Technic goal. Palm-sized microcontroller in a translucent blue case on top of the car. Motion blur on the ball and the kicking arm, floor-level sports photography.
```

### `10-linienrenner-held.png` – Linien-Renner
```
A small robot car built from LEGO Technic beams following a race track made of black electrical tape on large white cardboard, taking a curve. A palm-sized microcontroller in a translucent blue case on top, a small sensor close to the ground at the front. A kitchen timer next to the track. Seen from slightly above, sense of speed.
```

## Studio-Renders (BrickLink Studio)

Werden erstellt, sobald die Modelle in Studio gebaut sind. Einstellungen: weißer Hintergrund, Render-Qualität „Hoch“, Querformat, das neue Teil jedes Schritts gut sichtbar.

| Datei | Inhalt |
|---|---|
| `06-bau-1.png` … `06-bau-6.png` | Auto: Rahmen, Motoren, Räder, Stützrad, CyberPi, Kabel |
| `07-bau-1.png`, `07-bau-2.png` | Halterung Ultraschallsensor, Anschluss |
| `08-bau-1.png` … `08-bau-5.png` | Tor: Rahmen, Tasche, Sensor, Torwart, Anschluss |
| `09-bau-1.png` … `09-bau-3.png` | Schussarm, Sensor höher, Anschluss |
| `10-bau-1.png`, `10-bau-2.png` | Liniensensor unten vorne, mBuild-Kette |

## Fotos und Screenshots

| Datei | Was |
|---|---|
| `00-cyberpi-tour.png` | CyberPi mit Pocket Shield von oben, Tageslicht, neutraler Hintergrund. Beschriftungen setze ich danach im Buch. |
| `00-mblock.png` | Screenshot von mBlock: CyberPi verbunden, Upload-Modus an, Block-Palette sichtbar. Sprache: Deutsch. |
| `10-strecke.png` | Fertige Rennstrecke von oben |
