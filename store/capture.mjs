// Raw store screenshots from the running web app (phone 412×732 at 2.625 = 1080×1920). Usage: node capture.mjs <base>
import { spawn } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
const here = path.dirname(fileURLToPath(import.meta.url));
const BASE = process.argv[2] || 'http://localhost:3300';
const BOT = 'js:[...document.querySelectorAll(".gk-mode")].find((b) => /الكمبيوتر/.test(b.textContent))?.click()';
const SHOTS = (process.argv[3] === 'ios2') ? [   // App Store set (2 Dec 2026): RAWDIR=raw-ios-2612 IOS=1 node capture.mjs <base> ios2
  ['home', '/', null],
  ['q-image', '/try', ['.try-cell:nth-child(4)']],
  ['q-emoji', '/try', ['.try-cell:nth-child(3)']],
  ['duel', '/duel', null],
  ['fun', '/fun', null],
  ['show', '/live9', null],
  ['games', '/games', null],
  ['g-domino', '/games/domino?debug', [BOT, '.dm-go', 22000]],
  ['g-nibla', '/games/nibla?debug', [BOT, 5000]],
  ['news', '/news', null],
  ['categories', '/categories', null],
] : (process.argv[3] === 'games2') ? [   // the «ألعاب» set: mid-match vs the computer (?debug plays an idle human)
  ['g-street', '/games', null],
  ['g-carrom', '/games/carrom?debug', [BOT, 30000]],
  ['g-nibla', '/games/nibla?debug', [BOT, 5000]],
  ['g-domino', '/games/domino?debug', [BOT, '.dm-go', 22000]],
  ['g-basra', '/games/basra?debug', [BOT, '.cd-go', 16000]],
  ['g-chairs', '/games/chairs?debug', [BOT, '.ch-go', 9000]],
] : (process.argv[3] === 'duel') ? [['duel-live', '/duel', null]] : (process.argv[3] === 'q') ? [
  ['q-mcq', '/try', ['.try-cell:nth-child(2)']],
  ['q-image', '/try', ['.try-cell:nth-child(4)']],
  ['q-emoji', '/try', ['.try-cell:nth-child(3)']],
  ['q-map', '/try', ['.try-cell:nth-child(6)']],
] : [
  ['home', '/', null],
  ['categories', '/categories', null],
  ['try', '/try', null],
  ['duel', '/duel', null],
  ['games', '/games', null],
  ['carrom', '/games/carrom', ['.gk-mode']],
  ['domino', '/games/domino', null],
  ['foosball', '/games/foosball', ['.gk-mode']],
  ['kites', '/games/kites', ['.gk-mode']],
  ['seega', '/games/seega', null],
];
const port = 9570; const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
fs.rmSync(path.join(here, '.edge'), { recursive: true, force: true });
const edge = spawn('C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe', ['--headless=new', '--use-angle=d3d11', '--enable-gpu', '--ignore-gpu-blocklist', '--hide-scrollbars',
  `--remote-debugging-port=${port}`, `--user-data-dir=${path.join(here, '.edge')}`, 'about:blank'], { stdio: 'ignore' });
let ver; for (let i = 0; i < 100 && !ver; i++) { try { ver = await (await fetch(`http://127.0.0.1:${port}/json/version`)).json(); } catch { await sleep(200); } }
const ws = new WebSocket(ver.webSocketDebuggerUrl); await new Promise((r) => ws.addEventListener('open', r));
let id = 0; const pend = new Map();
ws.addEventListener('message', (e) => { const m = JSON.parse(e.data); if (m.id && pend.has(m.id)) { pend.get(m.id)(m); pend.delete(m.id); } });
const send = (method, params = {}, sessionId) => new Promise((r) => { const i = ++id; pend.set(i, r); ws.send(JSON.stringify({ id: i, method, params, sessionId })); });
const tid = (await send('Target.createTarget', { url: 'about:blank' })).result.targetId;
const sid = (await send('Target.attachToTarget', { targetId: tid, flatten: true })).result.sessionId;
await send('Page.enable', {}, sid); await send('Runtime.enable', {}, sid);
const IOS = process.env.IOS === '1';   // iPhone 6.7" store size: 430×932 at 3 = 1290×2796
await send('Emulation.setDeviceMetricsOverride', IOS ? { width: 430, height: 932, deviceScaleFactor: 3, mobile: true } : { width: 412, height: 732, deviceScaleFactor: 2.625, mobile: true }, sid);
await send('Emulation.setUserAgentOverride', { userAgent: 'Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0 Mobile Safari/537.36 SahrahApp/1.0'.replace('1.0', process.env.APPV || '1.0') }, sid);
const ev = async (x) => (await send('Runtime.evaluate', { expression: x, returnByValue: true, awaitPromise: true }, sid)).result?.result?.value;
await send('Page.navigate', { url: BASE + '/' }, sid); await sleep(3000);
await ev(`localStorage.setItem('sahrah.adsConsent','basic'); localStorage.setItem('sahrah.trackConsent','no'); localStorage.setItem('sahrah.seen','1'); localStorage.setItem('sahrah.games.muted','1'); sessionStorage.setItem('sahrah.splash','1'); 1`);
for (const [name, pg, clicks] of SHOTS.filter(([n]) => !process.env.ONLY || process.env.ONLY.split(',').includes(n))) {   // ONLY=g-nibla re-takes one
  await send('Page.navigate', { url: BASE + pg }, sid); await sleep(6500);
  for (const sel of clicks ?? []) {
    if (typeof sel === 'number') { await sleep(sel); continue; }
    if (sel.startsWith('js:')) await ev(`(() => { ${sel.slice(3)}; return 1; })()`);
    else await ev(`(() => { const e = document.querySelector(${JSON.stringify(sel)}); e?.click(); return !!e; })()`);
    await sleep(typeof clicks.at(-1) === 'number' ? 1500 : 5500);
  }
  const r = await send('Page.captureScreenshot', { format: 'png' }, sid);
  fs.writeFileSync(path.join(here, process.env.RAWDIR || (IOS ? 'raw-ios' : 'raw'), `${name}.png`), Buffer.from(r.result.data, 'base64'));
}
console.log('done'); edge.kill(); ws.close(); process.exit(0);
