import { open, sleep, drag, stacks } from "./lib.mjs"
const s = await open()
const log = (...a) => console.log(...a)
await drag(s, "Ereignisse", "CyberPi gestartet", 1000, 120)
const main = async () => (await stacks(s.page)).sort((a, b) => b.h - a.h)[0]
const append = async (cat, re) => { const m = await main(); await drag(s, cat, re, m.x, m.y + m.h - 4); const n = await main(); log(n.h > m.h ? "ok  " : "FAIL", cat, re) }
const lastText = (src) => s.page.evaluate((src) => {
  const re = new RegExp(src)
  const ts = [...document.querySelectorAll(".blocklyWorkspace > .blocklyBlockCanvas text")].filter(t => !t.closest(".blocklyFlyout") && re.test(t.textContent.replace(/ /g, " ").trim()))
  if (!ts.length) return null
  const r = ts.sort((a, b) => a.getBoundingClientRect().y - b.getBoundingClientRect().y).pop().getBoundingClientRect()
  return { x: r.x, y: r.y, w: r.width, h: r.height }
}, src)
const setDropdown = async (current, wanted) => {
  const f = await lastText("^" + current + "$"); if (!f) { log("FAIL field", current); return }
  await s.page.mouse.click(f.x + f.w / 2, f.y + f.h / 2); await sleep(800)
  log("menu:", JSON.stringify(await s.page.evaluate(() => [...document.querySelectorAll(".blocklyDropDownDiv, .blocklyWidgetDiv")].map(d => d.innerText.slice(0, 300)))))
  const pos = await s.page.evaluate((w) => { const e = [...document.querySelectorAll(".blocklyDropDownDiv *, .blocklyWidgetDiv *")].filter(e => e.textContent.trim() === w).sort((a, b) => a.children.length - b.children.length)[0]; if (!e) return null; e.scrollIntoView({ block: "center" }); const r = e.getBoundingClientRect(); return [r.x + r.width / 2, r.y + r.height / 2] }, wanted)
  if (!pos) { log("FAIL menu", wanted); await s.page.keyboard.press("Escape"); return }
  await s.page.mouse.click(pos[0], pos[1]); await sleep(600); log("set", current, "->", wanted)
}
const dropOn = async (cat, re, tx, ty) => {
  await s.mouseText("^" + cat + "$"); await sleep(1500)
  let b = null; for (let i = 0; i < 8 && !b; i++) { b = await s.flyoutBlock(re); if (!b) await sleep(500) }
  if (!b) { log("FAIL find", cat, re); return }
  for (let i = 0; i < 10 && (b.y < 100 || b.y + b.h > 950); i++) { await s.page.mouse.move(540, 500); await s.page.mouse.wheel({ deltaY: b.y - 400 }); await sleep(600); b = await s.flyoutBlock(re) }
  const gx = b.x + 6, gy = b.y + b.h / 2
  await s.page.mouse.move(gx, gy); await s.page.mouse.down()
  await s.page.mouse.move(gx + 30, gy + 10, { steps: 5 })
  await s.page.mouse.move(tx, ty, { steps: 15 }); await s.page.mouse.up(); await sleep(800); log("drop", cat, re)
}
await append("Anzeige", "Beschriftung .* mittig"); await setDropdown("klein", "groß")
await append("LED", "^(?!.*(für|255|Sekunden)).*zeigt"); await setDropdown("alle", "1")
for (const [c, r, cur, want] of [["Bewegungserkennung", "gekippt \\?$", "Nach vorne gekippt", "Nach links gekippt"], ["Sensing", "^joystick", "mittig gedrückt", "ziehen ↑"], ["Sensing", "^Taste .*gedrückt\\?$", null, null]]) {
  await append("Steuerung", "^warte bis$")
  const t = await lastText("^warte bis$"); if (t) await dropOn(c, r, t.x + t.w + 14, t.y + t.h / 2)
  if (cur) await setDropdown(cur, want)
}
await append("Steuerung", "^wiederhole fortlaufend$")
await s.page.screenshot({ path: "verify2-blocks.png" })
await s.page.mouse.click(1572, 232); await sleep(4000)
// rebuild code lines from leaf texts in the preview pane (x > 1100), grouped by y
const lines = await s.page.evaluate(() => {
  const items = [...document.querySelectorAll("*")].filter(e => e.children.length === 0 && e.textContent && e.getBoundingClientRect().x > 1150 && e.getBoundingClientRect().width > 0).map(e => { const r = e.getBoundingClientRect(); return { y: Math.round(r.y / 4), x: r.x, t: e.textContent } })
  const rows = {}; for (const i of items) (rows[i.y] ??= []).push(i)
  return Object.keys(rows).sort((a, b) => a - b).map(k => rows[k].sort((a, b) => a.x - b.x).map(i => i.t).join(""))
})
console.log("CODE:\n" + lines.join("\n"))
await s.page.screenshot({ path: "verify2-code.png" })
await s.browser.close()
