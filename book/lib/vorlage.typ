// Layout and building blocks for the CyberPi project book.
// Paths starting with "/" are relative to the repo root (compile with --root .).

#let manifest = json("/build/manifest.json")

// The kids' names are not in the repo: `make` reads them from the gitignored .env
// and passes them as --input kind1=… --input kind2=…
#let kind1 = sys.inputs.at("kind1", default: "Kind 1")
#let kind2 = sys.inputs.at("kind2", default: "Kind 2")
#let kinder = kind1 + " und " + kind2

// ---------- Colors ----------
#let farben = (
  rasen: rgb("#2E9E5B"),      // Stufe 1: Einsteiger
  himmel: rgb("#1F6FB2"),     // Stufe 2: Tüftler
  leipzig: rgb("#DD0741"),    // Stufe 3: Erfinder
  gold: rgb("#F2B705"),
  tinte: rgb("#1D2433"),
  papier: white,
  grau: rgb("#6B7280"),
  hell: rgb("#F3F4F6"),
  code-bg: rgb("#F6F8FA"),
)

#let stufen = (
  "1": (name: "Einsteiger", farbe: farben.rasen),
  "2": (name: "Tüftler", farbe: farben.himmel),
  "3": (name: "Erfinder", farbe: farben.leipzig),
)

// ---------- Book setup ----------
#let buch(titel: "", body) = {
  set document(title: titel, author: "Mama und Papa")
  set text(font: "Nunito", size: 11.5pt, lang: "de", fill: farben.tinte)
  set par(leading: 0.75em, spacing: 1.1em, justify: false)
  set page(
    paper: "a4",
    margin: (inside: 24mm, outside: 18mm, top: 20mm, bottom: 22mm),
    fill: farben.papier,
    footer: context {
      let n = counter(page).get().first()
      if n > 2 {
        let links = calc.even(n)
        set text(size: 9pt, fill: farben.grau, font: "Fredoka", weight: 600)
        if links { align(left, str(n)) } else { align(right, str(n)) }
      }
    },
  )
  show heading: set text(font: "Fredoka", weight: 700)
  // Level 1 only appears inside the coloured header bands: no extra spacing, tight lines.
  show heading.where(level: 1): it => block(above: 0pt, below: 0pt,
    { set par(leading: 0.3em); text(size: 28pt, fill: white, it.body) })
  show heading.where(level: 2): it => block(sticky: true, above: 1.4em, below: 0.8em,
    text(size: 17pt, fill: farben.tinte, it.body))
  show heading.where(level: 3): it => text(size: 13pt, it.body)
  // Tables in this book are short: never split them across pages.
  show table: it => block(breakable: false, it)
  show raw: set text(font: "JetBrains Mono", size: 8.8pt, ligatures: false, features: (calt: 0))
  show raw.where(block: true): set text(size: 7.8pt)
  show raw.where(block: true): set par(leading: 0.55em)
  body
}

// ---------- Small helpers ----------

// Image that shrinks to the available width if it is wider, but never grows.
// skala: Scratch SVGs come out at 12pt label size; 0.72 gives ~8.6pt labels in print.
// The image never gets wider than the column or taller than max-hoehe.
#let passend(pfad, skala: 0.72, max-breite: 100%, max-hoehe: 21cm) = layout(groesse => {
  let natur = measure(image(pfad))
  let grenze = if type(max-breite) == ratio { groesse.width * max-breite } else { max-breite }
  let faktor = calc.min(skala, grenze / natur.width, max-hoehe.to-absolute() / natur.height)
  image(pfad, width: natur.width * faktor)
})

// Shows bilder/<datei> if it exists, otherwise a placeholder with the description.
#let bild(datei, beschreibung: "", hoehe: 6cm, breite: 100%, fit: "cover") = {
  let pfad = "bilder/" + datei
  if pfad in manifest.images {
    block(width: breite, height: hoehe, clip: true, radius: 6pt,
      image("/" + pfad, width: 100%, height: 100%, fit: fit))
  } else {
    block(
      width: breite, height: hoehe, radius: 6pt, inset: 10pt,
      fill: farben.hell, stroke: (paint: farben.grau, thickness: 0.8pt, dash: "dashed"),
      align(center + horizon)[
        #text(font: "Fredoka", weight: 600, size: 12pt, fill: farben.grau)[Bild folgt]\
        #text(size: 8.5pt, fill: farben.grau)[#raw(pfad)]\
        #if beschreibung != "" { text(size: 8.5pt, fill: farben.grau, style: "italic", beschreibung) }
      ],
    )
  }
}

// Colored info box. art: "idee" | "profi" | "achtung" | "eltern" | "probier"
#let kasten(art: "idee", titel: none, body) = {
  let stil = (
    idee: (farbe: farben.himmel, titel: "So funktioniert's"),
    probier: (farbe: farben.rasen, titel: "Probier mal!"),
    profi: (farbe: farben.leipzig, titel: "Profi-Tipp"),
    achtung: (farbe: farben.gold, titel: "Achtung"),
    eltern: (farbe: farben.grau, titel: "Für Mama und Papa"),
  ).at(art)
  block(
    width: 100%, inset: (x: 12pt, y: 10pt), radius: 6pt, breakable: false,
    fill: stil.farbe.lighten(88%), stroke: (left: 4pt + stil.farbe),
  )[
    #text(font: "Fredoka", weight: 700, size: 12pt, fill: stil.farbe.darken(10%))[#if titel != none { titel } else { stil.titel }]
    #v(-0.3em)
    #body
  ]
}

// Difficulty dots, e.g. schwierigkeit(2) -> ●●○
#let schwierigkeit(n, farbe: farben.tinte) = {
  for i in range(3) {
    box(circle(radius: 4pt, fill: if i < n { farbe } else { none }, stroke: 1.2pt + farbe))
    h(2pt)
  }
}

// ---------- Project opener ----------
#let projekt(
  nr: 1, titel: "", untertitel: "", stufe: "1", schwer: 1, zeit: "1 Nachmittag",
  teile: (), bild-datei: none, bild-text: "", intro,
) = {
  let s = stufen.at(stufe)
  pagebreak(weak: true)
  // Color band with number and title
  block(width: 100%, fill: s.farbe, radius: 10pt, inset: (x: 18pt, y: 16pt))[
    #grid(columns: (auto, 1fr), gutter: 16pt, align: horizon,
      circle(radius: 26pt, fill: white, stroke: 3pt + farben.tinte,
        align(center + horizon, text(font: "Fredoka", weight: 700, size: 26pt, fill: farben.tinte, str(nr)))),
      stack(spacing: 7pt,
        text(fill: white, font: "Fredoka", weight: 600, size: 10pt, tracking: 0.5pt, upper("Projekt " + str(nr) + " · " + s.name)),
        [#metadata((nr: nr, titel: titel, untertitel: untertitel, stufe: stufe)) <projekt>#heading(level: 1, outlined: true, titel)],
        text(fill: white, size: 12pt, weight: 700, untertitel),
      ),
    )
  ]
  v(8pt)
  if bild-datei != none { bild(bild-datei, beschreibung: bild-text, hoehe: 7.5cm) }
  v(6pt)
  grid(columns: (1fr, 5.6cm), gutter: 16pt,
    [#set text(size: 12.5pt); #intro],
    block(width: 100%, fill: farben.hell, radius: 6pt, inset: 10pt)[
      #set text(size: 10pt)
      #text(font: "Fredoka", weight: 700, size: 11pt)[Schwierigkeit] \ #schwierigkeit(schwer, farbe: s.farbe)
      #v(2pt)
      #text(font: "Fredoka", weight: 700, size: 11pt)[Zeit] \ #zeit
      #v(2pt)
      #text(font: "Fredoka", weight: 700, size: 11pt)[Das brauchst du]
      #for t in teile [- #t]
    ],
  )
}

// ---------- Scratch & Python side by side ----------
// kapitel: folder in code/, datei: file name without extension, teil: part name (or none for the whole program)
#let code-paar(kapitel, datei, teil: none, nummer: none, titel: none, body) = {
  let name = if teil == none { datei } else { datei + "--" + teil }
  let svg = "/build/scratch/" + kapitel + "/" + name + ".svg"
  let py = read("/build/code/" + kapitel + "/" + name + ".py")
  let kopf(t, farbe) = text(font: "Fredoka", weight: 700, size: 10pt, fill: farbe, t)
  let kopfzeile = {
    if titel != none {
      grid(columns: (auto, 1fr), gutter: 8pt, align: horizon,
        if nummer != none { circle(radius: 11pt, fill: farben.gold, align(center + horizon, text(font: "Fredoka", weight: 700, str(nummer)))) },
        text(font: "Fredoka", weight: 700, size: 15pt, titel))
    }
    body
  }
  let scratch-box = block(width: 100%, inset: 8pt, radius: 6pt, stroke: 0.8pt + farben.hell.darken(10%), breakable: false)[
    #kopf("Scratch", rgb("#FF8C1A")) \ #v(2pt) #passend(svg)
  ]
  let py-box = block(width: 100%, inset: 8pt, radius: 6pt, fill: farben.code-bg, breakable: false)[
    #kopf("Python", rgb("#3572A5")) \ #v(2pt) #raw(py, lang: "python", block: true)
  ]
  // Text width of the page (A4 minus margins); side by side only if both fit into one half.
  let halb = (210mm - 24mm - 18mm - 10pt) / 2 - 16pt
  context {
  let gestapelt = measure(image(svg)).width * 0.72 > halb or calc.max(..py.split("\n").map(z => z.len())) > 46
  if gestapelt {
    // Heading, text and Scratch stay together; Python may move to the next page.
    block(breakable: false, width: 100%, kopfzeile + scratch-box)
    v(-2pt)
    py-box
  } else {
    block(breakable: false, width: 100%, kopfzeile + grid(columns: (1fr, 1fr), gutter: 10pt, scratch-box, py-box))
  }
  }
  v(8pt)
}

// Whole program. Side by side if it fits; stacked (Scratch on top, Python below)
// when the Python code has long lines or many lines.
#let code-ganz(kapitel, datei, skala: 0.55, gestapelt: auto, intro: none) = {
  let svg = "/build/scratch/" + kapitel + "/" + datei + ".svg"
  let py = read("/build/code/" + kapitel + "/" + datei + ".py")
  let zeilen = py.split("\n")
  let breit = calc.max(..zeilen.map(z => z.len()))
  let stapeln = if gestapelt == auto { breit > 46 or zeilen.len() > 42 } else { gestapelt }
  let kopf(t, farbe) = text(font: "Fredoka", weight: 700, size: 10pt, fill: farbe, t)
  if stapeln {
    block(breakable: false, width: 100%)[
      #if intro != none { intro }
      #block(width: 100%, inset: 8pt, radius: 6pt, stroke: 0.8pt + farben.hell.darken(10%))[
        #kopf("Scratch", rgb("#FF8C1A")) \ #passend(svg, skala: 0.62)
      ]
    ]
    block(width: 100%, inset: 8pt, radius: 6pt, fill: farben.code-bg, breakable: false)[
      #kopf("Python", rgb("#3572A5")) \ #v(2pt) #raw(py, lang: "python", block: true)
    ]
  } else {
    if intro != none { block(sticky: true, intro) }
    grid(columns: (0.85fr, 1.15fr), gutter: 10pt,
      block(width: 100%, inset: 8pt, radius: 6pt, stroke: 0.8pt + farben.hell.darken(10%))[
        #kopf("Scratch", rgb("#FF8C1A")) \ #passend(svg, skala: skala)
      ],
      block(width: 100%, inset: 8pt, radius: 6pt, fill: farben.code-bg, breakable: false)[
        #kopf("Python", rgb("#3572A5")) \ #v(2pt) #raw(py, lang: "python", block: true)
      ],
    )
  }
}

// Numbered build step with an image (for the Lego chapters)
// Build-step renders are shown whole (fit: contain, white like the render background).
// teile: parts added in this step, e.g. (("1×", "Rahmen 11×7"), ("8×", "schwarzer Pin")) — shown beside the image,
// because pins hidden inside beams are not visible in the render.
#let bauschritt(nr, datei, beschreibung: "", teile: (), body) = block(breakable: false, width: 100%)[
  #grid(columns: (auto, 1fr), gutter: 10pt, align: top,
    circle(radius: 12pt, fill: farben.tinte, align(center + horizon, text(fill: white, font: "Fredoka", weight: 700, str(nr)))),
    [
      #body
      #let pic = block(fill: white, radius: 6pt, inset: 4pt, width: 100%,
        bild(datei, beschreibung: beschreibung, hoehe: 6.8cm, fit: "contain"))
      #if teile.len() == 0 { pic } else {
        grid(columns: (1fr, 4.3cm), gutter: 8pt, align: top, pic,
          block(width: 100%, fill: farben.hell, radius: 6pt, inset: 8pt)[
            #text(font: "Fredoka", weight: 700, size: 10pt)[Das brauchst du]
            #set text(size: 9pt)
            #for (n, t) in teile [#grid(columns: (1.4em, 1fr), column-gutter: 4pt, text(weight: 700, n), t)]
          ])
      }
    ])
]

// ---------- Special chapters (intro, experts, appendix) ----------
// teil: "vorne" (listed before the projects) or "hinten" (after them)
#let sonderkapitel(titel: "", untertitel: "", teil: "vorne", farbe: farben.tinte) = {
  pagebreak(weak: true)
  block(width: 100%, fill: farbe, radius: 10pt, inset: 16pt)[
    #stack(spacing: 7pt,
      [#metadata((titel: titel, untertitel: untertitel, teil: teil, farbe: farbe)) <sonder>#heading(level: 1, outlined: true, titel)],
      text(fill: white, size: 12pt, weight: 700, untertitel),
    )
  ]
  v(8pt)
}

// Full Python listing (for the experts chapter), with a file name tab
#let code-python(kapitel, datei, titel: none) = block(breakable: false, width: 100%)[
  #let py = read("/code/" + kapitel + "/" + datei + ".py")
  #block(width: 100%, inset: 10pt, radius: 6pt, fill: farben.code-bg)[
    #text(font: "Fredoka", weight: 700, size: 10pt, fill: rgb("#3572A5"))[Python · #raw(datei + ".py")]
    #v(2pt)
    #raw(py, lang: "python", block: true)
  ]
]

// ---------- Contents ("Projekte") ----------
// Built from the metadata placed by projekt() and sonderkapitel(), grouped by level.
#let inhalt() = context {
  let eintrag(loc, kreis, titel, untertitel) = {
    let seite = counter(page).at(loc).first()
    link(loc, block(width: 100%, inset: (y: 2.5pt),
      grid(columns: (auto, auto, 1fr, auto), gutter: 10pt, align: horizon,
        kreis,
        [#text(font: "Fredoka", weight: 700, size: 13pt, titel) \
         #v(-4pt) #text(size: 9pt, fill: farben.grau, untertitel)],
        repeat(text(fill: farben.grau)[.#h(3pt)]),
        text(font: "Fredoka", weight: 600, size: 13pt, str(seite)),
      )))
  }
  let sonder(teil) = for k in query(<sonder>).filter(k => k.value.teil == teil) {
    eintrag(k.location(), circle(radius: 11pt, fill: k.value.farbe), k.value.titel, k.value.untertitel)
  }
  sonder("vorne")
  let projekte = query(<projekt>)
  for (key, s) in stufen {
    let liste = projekte.filter(p => p.value.stufe == key)
    if liste.len() == 0 { continue }
    v(6pt)
    block(fill: s.farbe, radius: 6pt, inset: (x: 10pt, y: 5pt),
      text(fill: white, font: "Fredoka", weight: 700, size: 12pt, "Stufe " + key + " · " + s.name))
    for p in liste {
      eintrag(p.location(),
        circle(radius: 11pt, fill: white, stroke: 2pt + s.farbe,
          align(center + horizon, text(font: "Fredoka", weight: 700, size: 11pt, str(p.value.nr)))),
        p.value.titel, p.value.untertitel)
    }
  }
  v(10pt)
  sonder("hinten")
}
