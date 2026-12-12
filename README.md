# Die Erfinder-Werkstatt: 10 CyberPi-Projekte

A German project book with 10 Makeblock CyberPi projects (football and Lego cars) for two kids. Their names live in a local `.env` (not in Git), see `.env.example`.
Written in [Typst](https://typst.app), A4, for printing as a hardcover.

## Build

```sh
make          # build/buch.pdf
make watch    # rebuild the PDF on every change
make png      # page previews in build/vorschau/
```

Needs: `typst` (`brew install typst`), Node.js, Google Chrome (renders the Scratch blocks headless).

## Layout

| Path | What |
|---|---|
| `book/main.typ` | Book: title page, dedication, contents, chapter includes |
| `book/lib/vorlage.typ` | Design and building blocks (`projekt`, `code-paar`, `kasten`, `bild`, `bauschritt`) |
| `book/kapitel/` | One file per project |
| `code/<kapitel>/` | Programs: `*.sb` (Scratch as [scratchblocks](https://scratchblocks.github.io) text) and `*.py` (CyberPi Python) |
| `bilder/` | Photos, renders and AI images, see `bilder/PROMPTS.md` |
| `modelle/` | BrickLink Studio models (`.io`) |
| `tools/build-assets.mjs` | Renders Scratch to SVG, splits programs into parts, lists images |
| `fonts/` | Nunito, Fredoka, JetBrains Mono (SIL Open Font License) |

### Programs in parts

The book shows each program step by step (Scratch left, Python right) and then in full.
A line `//== name` (Scratch) or `#== name` (Python) starts a part; `//== -` / `#== -` marks
lines that only appear in the full program (e.g. the loop around the parts).
In a chapter: `#code-paar(k, "elfmeter", teil: "zielen", nummer: 2, titel: "…")[Erklärung]`.

### Scratch syntax

German Scratch blocks use the German labels, e.g. `falls <…>, dann`, `sonst`, `Ende`, `wiederhole (5) mal`.
CyberPi blocks are custom blocks with a color: `zeige [Hallo] an :: #9966FF`.

## Before printing

Every program must run on the real CyberPi before the book goes to print.

**Checked against mBlock (web IDE, Deutsch, 2026-12-10/11)** – labels in `tools/mblock-bloecke-de.txt`,
Python read from mBlock's code preview (`tools/mblock-check/`):

- CyberPi blocks: Anzeige, LED, Audio, Sensing, Bewegungserkennung, Ereignisse, Steuerung, Operatoren (labels, dropdown values, colors)
- Python: `console.println/clear`, `display.show_label(text, 24, "center", index=0)`, `led.on(r, g, b, id)`, `led.off`,
  `led.play("rainbow")`, `audio.play_tone`, `timer.reset/get`, `get_loudness("maximum")`, `get_shakeval()`,
  `is_tiltleft()`, `controller.is_press("up"|"a")`, `random.randint`; "warte bis" → `while not …: pass`

**Still open:**

- [x] Extension block labels (Pocket Shield, Ultraschallsensor 2, Quad-RGB-Sensor) taken from mBlock screenshots (2026-12-12).
- [x] Extension Python confirmed in mBlock's code preview (2026-12-12): `cyberpi.pocket.motor_drive(l, r)`,
      `cyberpi.pocket.servo_set(angle, "S1")`, `mbuild.quad_rgb_sensor.is_line("L1", 1)`, `mbuild.ultrasonic2.get(1)`.
- [x] Probe dropdown text "(3) L1" / "(2) R1" confirmed.
- [x] `mbuild.quad_rgb_sensor.get_offset_track(1)` confirmed in mBlock (sign of the value still to check on the device).
- [ ] Variable blocks (`setze … auf`, `ändere … um`) and custom blocks (`Definiere …`, "Block erstellen"): assumed Scratch German.
- [x] Python uses mBlock's frame `import event` + `@event.start def on_start():`, like mBlock's code preview.
- [ ] Umlauts on the CyberPi screen (the book uses "ue" etc. on screen texts).
- [ ] Motor direction: `motoren()` reverses the right motor; flip if the Lego build differs.
- [ ] Replace the remaining "Bild folgt" placeholders (BrickLink Studio renders, see `bilder/PROMPTS.md`).
