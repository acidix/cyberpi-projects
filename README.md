# Die Erfinder-Werkstatt: 10 CyberPi-Projekte

A German project book with 10 Makeblock CyberPi projects (football and Lego cars) for Kind 1 and Kind 2.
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

- [ ] Test every program on the CyberPi (Scratch and Python)
- [ ] Check the German CyberPi block labels in mBlock (language: Deutsch) and fix them in `code/*.sb`
- [ ] Replace all "Bild folgt" placeholders
