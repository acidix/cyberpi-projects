import { createRequire } from "node:module"
const require = createRequire("/Users/tuh/Personal/projects/cyberpi-projects/package.json")
const puppeteer = require("puppeteer-core")
export const sleep = (ms) => new Promise(r => setTimeout(r, ms))
export async function open() {
  const browser = await puppeteer.launch({ executablePath: "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome", headless: true })
  const page = await browser.newPage()
  await page.setViewport({ width: 1600, height: 1000, deviceScaleFactor: 2 })
  await page.goto("https://ide.mblock.cc/", { waitUntil: "networkidle2", timeout: 90000 })
  await sleep(6000)
  const h = helpers(page)
  await page.mouse.click(175, 65); await sleep(1500)
  await h.clickText("^Deutsch$"); await sleep(6000)
  await h.clickText("^(Hochladen|Upload)$"); await sleep(2000)
  // hide the privacy banner (do not consent): climb from a point inside it while the box stays banner-sized
  await page.evaluate(() => {
    let e = document.elementFromPoint(400, 15)
    while (e && e.parentElement && e.parentElement.getBoundingClientRect().height < 100) e = e.parentElement
    if (e && e.getBoundingClientRect().height < 100) e.style.display = "none"
  })
  await sleep(1000)
  return { browser, page, ...h }
}
export function helpers(page) {
  const clickText = (src) => page.evaluate((src) => {
    const re = new RegExp(src)
    const el = [...document.querySelectorAll("*")].find(e => e.children.length === 0 && re.test(e.textContent.trim()) && e.getBoundingClientRect().width > 0)
    if (!el) return false
    el.scrollIntoView({ block: "center" }); el.click(); return true
  }, src)
  const mouseText = async (src) => {
    const pos = await page.evaluate((src) => {
      const re = new RegExp(src)
      const el = [...document.querySelectorAll("*")].find(e => e.children.length === 0 && re.test(e.textContent.trim()) && e.getBoundingClientRect().width > 0)
      if (!el) return null
      const r = el.getBoundingClientRect(); return [r.x + r.width / 2, r.y + r.height / 2]
    }, src)
    if (!pos) return false
    await page.mouse.click(pos[0], pos[1]); return true
  }
  // flyout block whose joined text matches -> {left, top, right, bottom}, plus dropdown field rects
  const flyoutBlock = (src) => page.evaluate((src) => {
    const re = new RegExp(src)
    for (const g of document.querySelectorAll(".blocklyFlyout .blocklyBlockCanvas > g")) {
      const txt = [...g.querySelectorAll("text")].map(t => t.textContent.replace(/\u00a0/g, " ").trim()).filter(Boolean).join(" ")
      if (re.test(txt)) {
        const r = g.getBoundingClientRect()
        const dd = [...g.querySelectorAll("text")].filter(t => t.closest(".blocklyEditableText") || t.classList.contains("blocklyDropdownText")).map(t => { const q = t.getBoundingClientRect(); return [t.textContent.trim(), q.x + q.width / 2, q.y + q.height / 2] })
        return { txt, x: r.x, y: r.y, w: r.width, h: r.height, dd }
      }
    }
    return null
  }, src)
  const menuItems = () => page.evaluate(() => [...document.querySelectorAll(".blocklyDropDownDiv .goog-menuitem, .blocklyDropDownDiv [role=option], .blocklyDropDownDiv .blocklyMenuItem")].map(e => e.textContent.trim()).filter(Boolean))
  return { clickText, mouseText, flyoutBlock, menuItems }
}

// Drag a flyout block (matched by text) so that its top-left lands at (tx, ty) on the workspace.
export async function drag(s, cat, re, tx, ty) {
  await s.mouseText("^" + cat + "$"); await sleep(1500)
  let b = null
  for (let i = 0; i < 8 && !b; i++) { b = await s.flyoutBlock(re); if (!b) await sleep(500) }
  if (!b) throw new Error("block not found: " + cat + " " + re)
  // scroll the palette until the block is fully visible
  for (let i = 0; i < 10 && (b.y < 100 || b.y + b.h > 950); i++) {
    await s.page.mouse.move(540, 500); await s.page.mouse.wheel({ deltaY: b.y - 400 }); await sleep(600)
    b = await s.flyoutBlock(re)
  }
  const gx = b.x + 12, gy = b.y + Math.min(12, b.h / 2)
  await s.page.mouse.move(gx, gy); await s.page.mouse.down()
  await s.page.mouse.move(gx + 40, gy + 10, { steps: 5 })
  await s.page.mouse.move(tx + 12, ty + Math.min(12, b.h / 2), { steps: 15 })
  await s.page.mouse.up(); await sleep(800)
  return b
}
// Bounding boxes of top-level stacks on the workspace (not the flyout)
export const stacks = (page) => page.evaluate(() => [...document.querySelectorAll(".blocklyWorkspace > .blocklyBlockCanvas > g")].filter(g => !g.closest(".blocklyFlyout")).map(g => { const r = g.getBoundingClientRect(); return { x: r.x, y: r.y, w: r.width, h: r.height, txt: [...g.querySelectorAll("text")].map(t => t.textContent.replace(/\u00a0/g, " ").trim()).filter(Boolean).join(" ") } }))
