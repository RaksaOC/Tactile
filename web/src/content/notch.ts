// The site's menu is Tactile's notch: a tune when nothing is going on, a status when something is, and the panel when you ask.
import type { NotchNote, NotchPage } from '../models/content';
import { player, levels, mute, isMuted, sound, LENGTH } from '../audio/player';
const $ = <T extends HTMLElement = HTMLElement>(s: string, r: ParentNode | null = document): T => r!.querySelector(s) as T, $$ = <T extends HTMLElement = HTMLElement>(s: string, r: ParentNode | null = document): T[] => [...r!.querySelectorAll(s)] as T[];
const I = (d: string) => `<svg viewBox="0 0 24 24" aria-hidden="true"><path d="${d}"/></svg>`;
export const IC: Record<string, string> = { home: 'M4 11l8-7 8 7v9h-5v-6H9v6H4z', shelf: 'M4 13l3-8h10l3 8v6H4zM4 13h5l1 3h4l1-3h5', mirror: 'M12 4a6 6 0 1 0 0 12 6 6 0 0 0 0-12zM8 20h8', tools: 'M4 4h7v7H4zM13 4h7v7h-7zM4 13h7v7H4zM13 13h7v7h-7z',
  prev: 'M18 5v14L8 12zM6 5v14', next: 'M6 5v14l10-7zM18 5v14', play: 'M7 4v16l13-8z', pause: 'M8 5v14M16 5v14', bolt: 'M13 3L5 13.500h6L10 21l8-11h-6z', vol: 'M4 9.500v5h3.500L12 18.500v-13L7.500 9.500zM15.500 9a4 4 0 0 1 0 6M18.200 6.500a7.500 7.500 0 0 1 0 11', pad: 'M4 5h16v14H4zM9.300 5v14M14.700 5v14M4 12h16', draw: 'M12 4a8 8 0 1 0 0 16 8 8 0 0 0 0-16z',
  snap: 'M4 5h16v14H4zM12 5v14M12 12h8', lid: 'M4 19h16M5 19L9 5h11', cup: 'M5 9h11v5a5 5 0 0 1-5 5h-1a5 5 0 0 1-5-5zM16 10h2a2 2 0 0 1 0 4h-2', hand: 'M7 12V6.500a1.500 1.500 0 0 1 3 0V11M10 10V4.500a1.500 1.500 0 0 1 3 0V11M13 10V6a1.500 1.500 0 0 1 3 0v6M16 10a1.500 1.500 0 0 1 3 0v4a6 6 0 0 1-6 6c-4 0-5.500-2-8-6.500 1-1 2.300-.8 3 .5', copy: 'M8 8h11v12H8zM5 16V4h11', grid: 'M5 5h5v5H5zM14 5h5v5h-5zM5 14h5v5H5zM14 14h5v5h-5z', screen: 'M3 5h18v11H3zM9 20h6M12 16v4', file: 'M6 3h8l4 4v14H6zM14 3v4h4' };
const clock = (s: number) => `${(s / 60) | 0}:${String((s | 0) % 60).padStart(2, '0')}`;

export function notchUI({ chapters, live, mirror }: NotchPage) {
  const el = $('#notch'), min = $('#n-min'), open = $('#n-open');
  min.innerHTML = `<span class="s-l"><i class="art"></i><i class="ic"></i><b class="s-t"></b></span><span class="s-r"><em class="mini">${'<u></u>'.repeat(5)}</em><b class="s-v"></b><em class="mt"><u></u></em></span>`;
  open.innerHTML = `<div class="n-top"><div class="tabs" role="tablist" aria-label="Notch">${['home', 'shelf', 'mirror', 'tools'].map((t) => `<button role="tab" type="button" data-t="${t}" aria-label="${t[0].toUpperCase() + t.slice(1)}">${I(IC[t])}</button>`).join('')}</div><span class="n-st"><span id="n-ang"></span><b id="n-bat"></b><i class="bat"><u></u></i></span></div>
  <div class="tab" data-p="home"><div class="pl"><i class="art big-art"></i><div class="pl-r"><b id="p-t"></b><span id="p-a"></span><button type="button" class="seek" aria-label="Skip ahead or back in the tune"><u></u></button><div class="ctl"><button type="button" data-c="prev" aria-label="Previous">${I(IC.prev)}</button><button type="button" data-c="play" aria-label="Play or pause"></button><button type="button" data-c="next" aria-label="Next">${I(IC.next)}</button><em class="mini">${'<u></u>'.repeat(5)}</em></div></div></div><nav class="ch" aria-label="Chapters">${chapters.map(([id, n]) => `<a href="#${id}">${n}</a>`).join('')}</nav></div>
  <div class="tab" data-p="shelf"><a class="fl" data-dl href="https://github.com/RaksaOC/Tactile/releases/latest"><img src="/assets/mark-light.svg" alt="" width="69" height="60"><b>Tactile.dmg</b></a><a class="fl" href="https://github.com/RaksaOC/Tactile"><i>${I(IC.file)}</i><b>Source code</b></a><p>Files wait here.<br>Take one.</p></div>
  <div class="tab" data-p="mirror"><canvas width="460" height="220" aria-hidden="true"></canvas><p>This page, mirrored.<br>On your Mac, it's you.</p></div>
  <div class="tab" data-p="tools"><div class="tm"><button type="button" id="tm" aria-label="Start or stop the timer"><svg viewBox="0 0 100 100"><circle cx="50" cy="50" r="43"/><circle class="v" cx="50" cy="50" r="43" pathLength="100" stroke-dasharray="100 100" transform="rotate(-90 50 50)"/></svg><b>Timer</b></button></div><dl id="n-live"></dl></div>`;
  const tabs = $$('[role=tab]', open), pans = $$('.tab', open), arts = $$('.art', el), minis = $$('.mini', el), mc = $<HTMLCanvasElement>('canvas', open), mx = mc.getContext('2d'); let tab: string = 'home', isOpen = false, st: NotchNote | null = null, key = '', playIc = '';
  const go = (t: string) => { tab = t; tabs.forEach((b) => b.setAttribute('aria-selected', b.dataset.t === t)); pans.forEach((p) => { const on = p.dataset.p === t; p.classList.toggle('on', on); p.inert = !on; }); }; go('home');
  tabs.forEach((b) => b.addEventListener('click', () => { go(b.dataset.t!); sound('tick'); }));
  const set = (o: boolean) => { if (o === isOpen) return; isOpen = o; el.classList.toggle('open', o); min.setAttribute('aria-expanded', o); min.inert = o; open.inert = !o; sound(o ? 'pop' : 'hover'); };
  $$('[data-c]', open).forEach((b) => b.addEventListener('click', () => { const c = b.dataset.c; c === 'play' ? player.toggle() : player.skip(c === 'next' ? 1 : -1); $('#mute').setAttribute('aria-pressed', isMuted()); }));
  $('.seek', open).addEventListener('click', (e) => { const r = (e.currentTarget! as HTMLElement).getBoundingClientRect(); player.seek(Math.max(0, Math.min(1, (e.clientX - r.left) / r.width))); });
  let tEnd = 0, tLen = 60; const tm = $('#tm'); tm.addEventListener('click', () => { tEnd = tEnd ? 0 : performance.now() + tLen * 1000; sound('snap'); });
  let batt: BatteryManager | null = null; navigator.getBattery?.().then((b) => (batt = b)).catch(() => {});
  return {
    set, get open() { return isOpen; }, get busy() { return !!st; },
    /** s: null for the tune, or { k, ic, t, v, m } */
    status(s: NotchNote | null) { const k = s ? s.k : ''; if (k !== key) { key = k; el.classList.toggle('st', !!s); if (s) { $('.ic', min).innerHTML = I(IC[s.ic]); min.classList.remove('sw'); void min.offsetWidth; min.classList.add('sw'); } } st = s; if (!s) return;
      const a = $('.s-t', min), b = $('.s-v', min), v = String(s.v ?? ''); if (a.textContent !== s.t) a.textContent = String(s.t); if (b.textContent !== v) b.textContent = v; min.style.setProperty('--c', s.c || '#ffb020'); $('.mt', min).style.display = s.m == null ? 'none' : ''; if (s.m != null) $('.mt u', min).style.transform = `scaleX(${s.m.toFixed(3)})`; },
    step(now: number, dt: number, canvas: HTMLCanvasElement) {
      const T = player.track; if (arts[0]._t !== T) { arts.forEach((a) => { a._t = T; a.style.background = `radial-gradient(circle at 78% 18%,${T.c[2]},transparent 55%),radial-gradient(circle at 60% 55%,${T.c[1]},transparent 48%),${T.c[0]}`; }); $('#p-t').textContent = T.name; $('#p-a').textContent = T.by; }
      const l = levels(5); minis.forEach((m) => [...m.children].forEach((u, i) => { const v = l ? 0.2 + l[i] * 0.95 : 0.16; (u as HTMLElement)._v = ((u as HTMLElement)._v || 0) + (v - ((u as HTMLElement)._v || 0)) * Math.min(1, dt * 16); (u as HTMLElement).style.transform = `scaleY(${(u as HTMLElement)._v!.toFixed(3)})`; }));
      if (tEnd) { const left = (tEnd - now) / 1000; if (left <= 0) { tEnd = 0; sound('pods'); } $('b', tm).textContent = clock(Math.max(0, left)); $('.v', tm).setAttribute('stroke-dasharray', `${Math.max(0, left / tLen) * 100} 100`); } else if ($('b', tm).textContent !== '1:00') { $('b', tm).textContent = '1:00'; $('.v', tm).setAttribute('stroke-dasharray', '100 100'); }
      if (!isOpen) return; const p = player.playing && player.on ? 'pause' : 'play'; if (p !== playIc) { playIc = p; $('[data-c=play]', open).innerHTML = I(IC[p]); } $('.seek u', open).style.transform = `scaleX(${(player.pos / LENGTH).toFixed(4)})`;
      const L = live(); $('#n-ang').textContent = String(L[0][1]); const b = batt ? batt.level : 0.86; $('#n-bat').textContent = Math.round(b * 100) + '%'; $('.bat u', open).style.width = b * 100 + '%';
      if (tab === 'tools') { const h = L.map(([n, v, k]) => `<div><dt>${n}</dt><dd>${v}</dd><i><u style="width:${Math.round(k * 100)}%"></u></i></div>`).join(''); const d = $('#n-live'); if (d._h !== h) { d._h = h; d.innerHTML = h; } }
      if (tab === 'mirror' && mirror()) { mx!.save(); mx!.translate(460, 0); mx!.scale(-1, 1); const s = Math.max(460 / canvas.width, 220 / canvas.height), w = canvas.width * s, h = canvas.height * s; mx!.drawImage(canvas, (460 - w) / 2, (220 - h) / 2, w, h); mx!.restore(); }
    },
  };
}
