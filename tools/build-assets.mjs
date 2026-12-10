// Prepares everything the Typst book needs from the sources in code/ and bilder/:
//  - *.sb (scratchblocks text) -> build/scratch/<kapitel>/<name>[--<teil>].svg
//  - *.py                      -> build/code/<kapitel>/<name>[--<teil>].py (markers stripped, parts dedented)
//  - bilder/**                 -> build/manifest.json (lets Typst show placeholders for missing images)
// Parts are marked with a line "//== teilname" (Scratch) or "#== teilname" (Python).
import { readFileSync, writeFileSync, mkdirSync, readdirSync, statSync, existsSync } from "node:fs"
import { join, relative, dirname, basename, extname } from "node:path"
import { fileURLToPath } from "node:url"
import puppeteer from "puppeteer-core"

const root = join(dirname(fileURLToPath(import.meta.url)), "..")
const build = join(root, "build")
const CHROME = process.env.CHROME_PATH || "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"

function walk(dir) {
  if (!existsSync(dir)) return []
  return readdirSync(dir).flatMap((n) => {
    const p = join(dir, n)
    return statSync(p).isDirectory() ? walk(p) : [p]
  })
}

function splitParts(text, marker) {
  const parts = {}
  let current = null
  const full = []
  for (const line of text.split("\n")) {
    const m = line.trim().startsWith(marker) ? line.trim().slice(marker.length).trim() : null
    if (m !== null) { current = m === "-" ? null : m; if (current) parts[current] ??= []; continue }
    full.push(line)
    if (current) parts[current].push(line)
  }
  return { full: full.join("\n").trim() + "\n", parts }
}

function dedent(lines) {
  while (lines.length && !lines[lines.length - 1].trim()) lines.pop()
  while (lines.length && !lines[0].trim()) lines.shift()
  const ind = Math.min(...lines.filter((l) => l.trim()).map((l) => l.match(/^ */)[0].length))
  return lines.map((l) => l.slice(ind)).join("\n") + "\n"
}

function out(kind, file, suffix, ext) {
  const rel = relative(join(root, "code"), file)
  const target = join(build, kind, dirname(rel), basename(rel, extname(rel)) + (suffix ? `--${suffix}` : "") + ext)
  mkdirSync(dirname(target), { recursive: true })
  return target
}

// --- Python
const pyFiles = walk(join(root, "code")).filter((f) => f.endsWith(".py"))
for (const f of pyFiles) {
  const { full, parts } = splitParts(readFileSync(f, "utf8"), "#==")
  writeFileSync(out("code", f, "", ".py"), full)
  for (const [name, lines] of Object.entries(parts)) writeFileSync(out("code", f, name, ".py"), dedent([...lines]))
}

// --- Scratch
const sbFiles = walk(join(root, "code")).filter((f) => f.endsWith(".sb"))
if (sbFiles.length) {
  const browser = await puppeteer.launch({ executablePath: CHROME, headless: true })
  const page = await browser.newPage()
  // Measure block labels with the book font (Nunito Bold) so widths match the PDF exactly.
  const nunito = readFileSync(join(root, "fonts/nunito-700-normal.ttf")).toString("base64")
  await page.setContent(`<html><head><style>
    @font-face { font-family: "Helvetica Neue"; font-weight: 100 900; src: url(data:font/ttf;base64,${nunito}); }
  </style></head><body></body></html>`)
  await page.evaluate(() => document.fonts.load('500 12pt "Helvetica Neue"'))
  await page.addScriptTag({ path: join(root, "node_modules/scratchblocks/build/scratchblocks.min.js") })
  await page.addScriptTag({ path: join(root, "node_modules/scratchblocks/build/translations-all.js") })
  const render = (code) =>
    page.evaluate((code) => {
      const doc = scratchblocks.parse(code, { languages: ["de", "en"] })
      const view = scratchblocks.newView(doc, { style: "scratch3", scale: 1 })
      const svg = view.render()
      document.body.appendChild(svg)
      const xml = view.exportSVGString()
      svg.remove()
      return xml.replace(/font: \d+ 12pt Helvetica Neue, Helvetica, sans-serif/g, "font: 700 12pt Nunito")
    }, code)
  for (const f of sbFiles) {
    const { full, parts } = splitParts(readFileSync(f, "utf8"), "//==")
    writeFileSync(out("scratch", f, "", ".svg"), await render(full))
    for (const [name, lines] of Object.entries(parts)) writeFileSync(out("scratch", f, name, ".svg"), await render(lines.join("\n")))
  }
  await browser.close()
}

// --- Image manifest
const images = walk(join(root, "bilder")).filter((f) => /\.(png|jpe?g|svg|pdf)$/i.test(f)).map((f) => relative(root, f))
mkdirSync(build, { recursive: true })
writeFileSync(join(build, "manifest.json"), JSON.stringify({ images }, null, 2))
console.log(`assets: ${pyFiles.length} python, ${sbFiles.length} scratch, ${images.length} images`)
