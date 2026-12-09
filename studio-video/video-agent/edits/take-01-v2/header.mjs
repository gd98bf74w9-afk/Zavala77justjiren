import { createRequire } from 'node:module'; const { chromium } = createRequire('/opt/node22/lib/node_modules/')('playwright');
const b = await chromium.launch(); const p = await b.newPage({ viewport: { width: 1080, height: 1920 } });
await p.setContent(`<html><body style="margin:0;background:transparent;font-family:'Inter Display';text-align:center">
<div style="position:absolute;top:300px;left:0;right:0;font-weight:900;font-size:120px;letter-spacing:-0.04em;color:#E3141B;line-height:.95;text-shadow:0 6px 30px rgba(0,0,0,.5)">LE DÉCLIC</div>
<div style="position:absolute;top:440px;left:0;right:0;font-weight:800;font-size:46px;color:#fff;letter-spacing:.02em;text-shadow:0 4px 20px rgba(0,0,0,.6)">ÉPISODE 1 · J'AI TOUT LÂCHÉ</div>
<div style="position:absolute;top:1390px;left:0;right:0;font-weight:800;font-size:44px;color:#fff;opacity:.9;text-shadow:0 4px 20px rgba(0,0,0,.6)">Abonne-toi pour la suite 🔥</div>
</body></html>`);
await p.screenshot({ path: 'work/header.png', omitBackground: true }); await b.close();
