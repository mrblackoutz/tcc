// Gera um PNG por <section class="fig"> de figuras-artigo.html, na mesma pasta.
// Uso: node paper/versao-corrigida/figuras/render_figuras.cjs [pasta-de-saída]
// Requer Playwright com Chromium. Escala 3x para impressão (cerca de 500 dpi a 16,5 cm).
const { chromium } = require('playwright');
const { mkdirSync } = require('node:fs');
const { join, resolve } = require('node:path');
const { pathToFileURL } = require('node:url');

(async () => {
  const out = resolve(process.argv[2] || __dirname);
  mkdirSync(out, { recursive: true });
  const browser = await chromium.launch();
  const page = await browser.newPage({ viewport: { width: 1200, height: 1000 }, deviceScaleFactor: 3 });
  await page.goto(pathToFileURL(join(__dirname, 'figuras-artigo.html')).href);
  await page.waitForLoadState('load');
  await page.evaluate(() => document.fonts.ready);
  for (const id of await page.$$eval('section.fig', (s) => s.map((e) => e.id))) {
    const file = join(out, `${id}.png`);
    await page.locator(`#${id}`).screenshot({ path: file });
    console.log(file);
  }
  await browser.close();
})();
