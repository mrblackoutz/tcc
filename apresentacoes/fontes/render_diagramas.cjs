// Gera um PNG por <section class="diagram"> de diagramas-metodologia.html.
// Uso: node apresentacoes/fontes/render_diagramas.cjs [pasta-de-saída]
// Sem argumento, grava em .runtime/diagramas (ignorada pelo Git).
// Requer Playwright com Chromium. Escala 2x para nitidez no projetor.
const { chromium } = require('playwright');
const { mkdirSync } = require('node:fs');
const { join, resolve } = require('node:path');
const { pathToFileURL } = require('node:url');

(async () => {
  const out = resolve(process.argv[2] || join(__dirname, '..', '..', '.runtime', 'diagramas'));
  mkdirSync(out, { recursive: true });
  const browser = await chromium.launch();
  const page = await browser.newPage({ viewport: { width: 1700, height: 1200 }, deviceScaleFactor: 2 });
  await page.goto(pathToFileURL(join(__dirname, 'diagramas-metodologia.html')).href);
  await page.waitForLoadState('load');
  await page.evaluate(() => document.fonts.ready);
  const ids = await page.$$eval('section.diagram', (s) => s.map((e) => e.id));
  for (const id of ids) {
    const file = join(out, `${id}.png`);
    await page.locator(`#${id}`).screenshot({ path: file });
    console.log(file);
  }
  await browser.close();
})();
