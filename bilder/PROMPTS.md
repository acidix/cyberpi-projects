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

## Bauschritte (KI statt Studio)

Gemeinsamer Stil für alle Bauschritte (an jeden Prompt anhängen):

```
Style: clean 3D render in the style of a LEGO building instruction booklet, pure white background, isometric view from the front left and slightly above, soft even lighting, crisp details, the parts added in this step are slightly brighter than the rest. No text, no numbers, no arrows, no logos, no hands. Wide landscape format 21:9.
```

Bausteine für die Beschreibung (so heißen die Teile in den Prompts):

- **CyberPi:** a palm-sized dark grey translucent handheld microcontroller with a small square color screen in the middle, a grey joystick on the left, two small grey buttons on the right and a thin rainbow LED strip along the bottom edge, sitting on a flat black battery base
- **Motor:** a small blue LEGO-compatible gear motor block with Technic pin holes and a cross-axle output
- **Servo:** a small grey LEGO-compatible servo motor block with Technic pin holes and a cross-axle output
- **Ultraschallsensor:** a small ultrasonic distance sensor module with two round silver "eyes" side by side
- **Liniensensor:** a small flat sensor board with four tiny light sensors in a row on its underside

| Datei | Prompt |
|---|---|
| `06-bau-1.png` | A simple rectangular chassis frame built from grey LEGO Technic beams and black Technic pins, about 15 studs long and 9 studs wide, lying flat. Nothing else. |
| `06-bau-2.png` | The same grey LEGO Technic chassis frame, now with two small blue LEGO-compatible gear motor blocks attached at the front, one on the left and one on the right side, mirrored, their cross-axle outputs pointing outwards. |
| `06-bau-3.png` | The same LEGO Technic chassis with two blue motors, now with two large LEGO wheels with black rubber tires mounted on the motor axles, one wheel on each side. |
| `06-bau-4.png` | The same two-wheeled LEGO Technic robot car, now with a small smooth skid or a small caster wheel at the rear center underneath the chassis, so the car stands level on three points. |
| `06-bau-5.png` | The same two-wheeled LEGO Technic robot car, now with a palm-sized dark grey translucent handheld microcontroller (small square screen in the middle, grey joystick on the left, two grey buttons on the right, rainbow LED strip at the bottom edge) on a flat black battery base mounted on top of the chassis with Technic pins. |
| `06-bau-6.png` | Close-up of the finished two-wheeled LEGO Technic robot car from behind: two thin cables run neatly from the two blue motors to two small connector ports on the black battery base under the handheld microcontroller, cables routed away from the wheels. |
| `07-bau-1.png` | The two-wheeled LEGO Technic robot car with the handheld microcontroller on top, now with a small holder built from LEGO Technic beams at the front, carrying a small ultrasonic distance sensor with two round silver "eyes" that looks straight forward at bumper height. |
| `07-bau-2.png` | Close-up of the front of the LEGO Technic robot car: a short flat cable connects the ultrasonic sensor with two round silver "eyes" to a small connector on the side of the dark grey handheld microcontroller. |
| `08-bau-1.png` | A small football goal built from grey LEGO Technic beams: two upright posts and a crossbar, about twice as wide as a small foam ball, standing on a flat Technic base. |
| `08-bau-2.png` | The same small LEGO Technic football goal, now with a gently sloping ramp built from LEGO plates behind the goal line that leads down into a small enclosed pocket at the back, where a ball would roll in and stay. |
| `08-bau-3.png` | The same LEGO Technic goal with ramp and pocket, now with a small ultrasonic distance sensor with two round silver "eyes" mounted on a beam directly above the pocket, pointing straight down into it. |
| `08-bau-4.png` | The same LEGO Technic goal, now with a small grey LEGO-compatible servo motor mounted in the middle under the crossbar, with a goalkeeper arm made of a long LEGO Technic beam hanging down from the servo axle, able to swing left and right in front of the goal. |
| `08-bau-5.png` | The finished LEGO Technic goal with goalkeeper arm and sensor, now with a palm-sized dark grey translucent handheld microcontroller on a flat black battery base attached to the side of the goal; a thin cable runs from the servo and a flat cable from the ultrasonic sensor to the microcontroller. |
| `09-bau-1.png` | The two-wheeled LEGO Technic robot car with handheld microcontroller on top, now with a small grey LEGO-compatible servo motor mounted low at the front, and a kicking leg made of a LEGO Technic beam on the servo axle, hanging down just above the floor in front of the car. |
| `09-bau-2.png` | The same LEGO Technic robot car with kicking leg, the ultrasonic sensor with two round silver "eyes" now mounted a bit higher on a taller beam holder at the front, so the kicking leg can swing forward freely underneath it. |
| `09-bau-3.png` | Close-up of the black battery base under the handheld microcontroller on the LEGO Technic robot car: the thin three-wire cable of the grey servo plugged into one of the small servo pin connectors on the side of the base. |
| `10-bau-1.png` | View from the front and slightly below of the LEGO Technic robot car: a small flat line sensor board with four tiny light sensors in a row is mounted at the front underneath the chassis, about one centimeter above the floor, facing down. |
| `10-bau-2.png` | The LEGO Technic robot car seen from the side: flat cables chained from the side connector of the handheld microcontroller to the ultrasonic sensor at the front, and from the ultrasonic sensor down to the line sensor board under the front of the car. |

Hinweis: KI-Bilder zeigen nie genau dieselben Teile wie ein echtes Modell. Sie eignen sich als Orientierung. Für exakte Bauanleitungen später die Studio-Renders nehmen und die Bilder einfach ersetzen (gleicher Dateiname).
