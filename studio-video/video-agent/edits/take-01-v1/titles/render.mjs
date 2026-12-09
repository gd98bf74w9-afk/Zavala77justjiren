// Titres rouges animés (style inspirations) : PNG transparents 1920x1080 à 30 i/s, rendus dans Chrome.
import { createRequire } from 'node:module'; const { chromium } = createRequire('/opt/node22/lib/node_modules/')('playwright');
import fs from 'node:fs';
const TITLES = JSON.parse(fs.readFileSync(new URL('./titles.json', import.meta.url)));
const html = `<html><head><style>
html,body{margin:0;width:1920px;height:1080px;background:transparent;overflow:hidden}
#t{position:absolute;left:0;right:0;text-align:center;font-family:'Inter Display';font-weight:900;color:#E3141B;
letter-spacing:-0.04em;line-height:.9;white-space:nowrap;text-shadow:0 6px 30px rgba(0,0,0,.35)}
#t span{display:inline-block;will-change:transform}
</style></head><body><div id="t"></div><script>
function setup(txt,size,top){const t=document.getElementById('t');t.style.fontSize=size+'px';t.style.top=top+'px';
t.innerHTML=[...txt].map(c=>'<span>'+(c===' '?'&nbsp;':c)+'</span>').join('');}
const ease=x=>1-Math.pow(1-Math.min(Math.max(x,0),1),3);
function frame(t,dur){const s=[...document.querySelectorAll('#t span')];const n=s.length;
s.forEach((el,i)=>{const p=ease((t-i*0.035)/0.28);const out=ease((t-(dur-0.22))/0.22);
el.style.opacity=(p*(1-out)).toFixed(3);el.style.transform='translateY('+((1-p)*60-out*30)+'px) scale('+(1.25-0.25*p)+')';
el.style.filter='blur('+((1-p)*14+out*10)+'px)';});}
</script></body></html>`;
const b = await chromium.launch(); const pg = await b.newPage({ viewport: { width: 1920, height: 1080 } });
await pg.setContent(html);
for (const T of TITLES) {
  const dir = new URL(`./${T.id}/`, import.meta.url).pathname; fs.mkdirSync(dir, { recursive: true });
  await pg.evaluate(([a, s, y]) => setup(a, s, y), [T.text, T.size, T.top]);
  const n = Math.round(T.dur * 30);
  for (let i = 0; i < n; i++) {
    await pg.evaluate(([t, d]) => frame(t, d), [i / 30, T.dur]);
    await pg.screenshot({ path: `${dir}${String(i).padStart(4, '0')}.png`, omitBackground: true });
  }
  console.log(T.id, n, 'images');
}
await b.close();
