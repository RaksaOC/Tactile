// What the MacBook shows. Drawn with 2D canvas, only when something on it changes.
import type { PadFace, PadState } from '../models/scene';
import * as THREE from 'three';
const SF = '-apple-system,"SF Pro Text","Helvetica Neue",Arial,sans-serif';
export const DAWN = ['#ff5a1f', '#ffb020', '#ffe7c4', '#6cc4ff'];

export function wallpaper(x: CanvasRenderingContext2D | null, W: number, H: number, c = DAWN, seed = 0) {
  x!.fillStyle = c[0]; x!.fillRect(0, 0, W, H);
  const blob = (px: number, py: number, r: number, col: string, sx = 1, rot = 0) => { x!.save(); x!.translate(px * W, py * H); x!.rotate(rot); x!.scale(sx, 1); const g = x!.createRadialGradient(0, 0, 0, 0, 0, r * W); g.addColorStop(0, col); g.addColorStop(0.55, col + 'b0'); g.addColorStop(1, col + '00'); x!.fillStyle = g; x!.fillRect(-W * 2, -H * 2, W * 4, H * 4); x!.restore(); };
  blob(0.9, 0.02, 0.42, c[3], 1.5, -0.5); blob(0.72, 0.3, 0.3, c[2], 1.9, -0.6); blob(0.2, 0.92, 0.5, c[1], 1.7, -0.35); blob(0.46, 0.55, 0.16, c[2], 3.2, -0.62); blob(0.02, 0.1, 0.4, c[0], 1.2, 0.3);
}
export class Screen {
  declare c: HTMLCanvasElement;
  declare x: CanvasRenderingContext2D | null;
  declare W: number;
  declare H: number;
  declare tex: THREE.CanvasTexture;
  declare mat: THREE.MeshBasicMaterial;
  declare key: string | null;
  declare bg: HTMLCanvasElement | null;
  declare wk: string;
 
  constructor(w = 1536, h = 998) { const c = (this.c = document.createElement('canvas')); c.width = w; c.height = h; this.x = c.getContext('2d'); this.W = w; this.H = h;
    this.tex = new THREE.CanvasTexture(c); this.tex.colorSpace = THREE.SRGBColorSpace; this.tex.anisotropy = 8; this.mat = new THREE.MeshBasicMaterial({ map: this.tex }); this.key = null; this.bg = null; }
  wall(c = DAWN) { const k = c.join(); if (this.wk !== k) { this.wk = k; this.bg = document.createElement('canvas'); this.bg.width = this.W; this.bg.height = this.H; wallpaper(this.bg.getContext('2d'), this.W, this.H, c); } this.x!.drawImage(this.bg!, 0, 0); }
  /** draw only if the key is new */
  draw(key: string, fn: (x: CanvasRenderingContext2D, W: number, H: number) => void) { if (this.key === key) return; this.key = key; this.x!.save(); fn(this.x!, this.W, this.H); this.x!.restore(); this.tex.needsUpdate = true; }
  bar(x: CanvasRenderingContext2D, W: number, app = 'Finder', clock = true) { const s = W / 1512; x.fillStyle = 'rgba(255,255,255,.96)'; x.textBaseline = 'middle'; x.textAlign = 'left'; let p = 24 * s; for (const [i, t] of [app, 'File', 'Edit', 'View', 'Window'].entries()) { x.font = `${i ? 500 : 700} ${15 * s}px ${SF}`; x.fillText(t, p, 18 * s); p += x.measureText(t).width + 22 * s; }
    if (!clock) return; x.textAlign = 'right'; x.font = `600 ${15 * s}px ${SF}`; x.fillText(new Date().toLocaleTimeString([], { hour: 'numeric', minute: '2-digit' }), W - 22 * s, 18 * s); x.textAlign = 'left'; }
}
const rr = (x: CanvasRenderingContext2D, a: number, b: number, w: number, h: number, r: number) => { x.beginPath(); x.roundRect(a, b, w, h, r); };
const ICON: Record<string, (x: CanvasRenderingContext2D) => void> = {
  play: (x) => { x.beginPath(); x.moveTo(-15, -14); x.lineTo(4, 0); x.lineTo(-15, 14); x.closePath(); x.fill(); x.fillRect(8, -14, 5, 28); x.fillRect(17, -14, 5, 28); },
  mission: (x) => { x.strokeRect(-20, -15, 17, 13); x.strokeRect(3, -15, 17, 13); x.strokeRect(-20, 4, 17, 13); x.strokeRect(3, 4, 17, 13); },
  shot: (x) => { x.beginPath(); for (const [a, b] of [[-1, -1], [1, -1], [1, 1], [-1, 1]]) { x.moveTo(a * 18, b * 8); x.lineTo(a * 18, b * 16); x.lineTo(a * 9, b * 16); } x.stroke(); x.beginPath(); x.arc(0, 0, 6, 0, 7); x.stroke(); },
  mute: (x) => { x.beginPath(); x.moveTo(-18, -6); x.lineTo(-10, -6); x.lineTo(0, -14); x.lineTo(0, 14); x.lineTo(-10, 6); x.lineTo(-18, 6); x.closePath(); x.fill(); x.beginPath(); x.moveTo(8, -6); x.lineTo(20, 6); x.moveTo(20, -6); x.lineTo(8, 6); x.stroke(); },
  desk: (x) => { x.strokeRect(-19, -14, 38, 25); x.fillRect(-10, 16, 20, 3); },
  grid: (x) => { for (let i = -1; i < 2; i++) for (let j = -1; j < 2; j++) x.fillRect(i * 13 - 4, j * 13 - 4, 8, 8); },
};
export const PADS = [['play', 'Play'], ['mission', 'Mission Control'], ['shot', 'Screenshot'], ['mute', 'Mute'], ['desk', 'Desktop'], ['grid', 'Apps']];

/** the pad's edges, as in the app: tracks on top, light on the left, volume on the right, seek below */
export const PX = 0.115, PY = 0.18;
export const EDGES: Record<string, [name: string, x: number, y: number]> = { top: ['Track', 0.5, PY / 2], left: ['Brightness', PX / 2, 0.5], right: ['Volume', 1 - PX / 2, 0.5], bottom: ['Seek', 0.5, 1 - PY / 2] };
export const edgeAt = (u: number, v: number) => { const d = ([['left', u / PX], ['right', (1 - u) / PX], ['top', v / PY], ['bottom', (1 - v) / PY]] as [string, number][]).sort((a, b) => a[1] - b[1])[0]; return d[1] < 1 ? d[0] : null; };
export const cellMid = (n: number) => [PX + (((n % 3) + 0.5) / 3) * (1 - 2 * PX), PY + ((((n / 3) | 0) + 0.5) / 2) * (1 - 2 * PY)];
export const cellAt = (u: number, v: number) => { const k = (a: number, n: number) => Math.min(n - 1, Math.max(0, (a * n) | 0)); return k((v - PY) / (1 - 2 * PY), 2) * 3 + k((u - PX) / (1 - 2 * PX), 3); };
const EI = {
  sun: (x: CanvasRenderingContext2D) => { x.beginPath(); x.arc(0, 0, 6, 0, 7); x.fill(); x.beginPath(); for (let i = 0; i < 8; i++) { const a = (i * Math.PI) / 4; x.moveTo(Math.cos(a) * 10, Math.sin(a) * 10); x.lineTo(Math.cos(a) * 14, Math.sin(a) * 14); } x.stroke(); },
  vol: (x: CanvasRenderingContext2D) => { x.beginPath(); x.moveTo(-13, -5); x.lineTo(-7, -5); x.lineTo(1, -11); x.lineTo(1, 11); x.lineTo(-7, 5); x.lineTo(-13, 5); x.closePath(); x.fill(); x.beginPath(); x.arc(1, 0, 8, -0.9, 0.9); x.stroke(); x.beginPath(); x.arc(1, 0, 14, -0.9, 0.9); x.stroke(); },
  skip: (x: CanvasRenderingContext2D, d: number) => { x.save(); x.scale(d, 1); x.beginPath(); x.moveTo(-12, -9); x.lineTo(0, 0); x.lineTo(-12, 9); x.closePath(); x.moveTo(0, -9); x.lineTo(12, 0); x.lineTo(0, 9); x.closePath(); x.fill(); x.fillRect(12, -9, 3, 18); x.restore(); },
};
/** everything on the pad: six buttons and four edges. s: { hot, tapped, edge, vol, light, seek, song } */
export function padFace(x: CanvasRenderingContext2D, X: number, Y: number, w: number, h: number, s: PadFace) {
  const k = w / 1044, gp = 7 * k, INK = '#0b0c0d', ink = '#1a0d05', cw = (w * (1 - 2 * PX)) / 3, ch = (h * (1 - 2 * PY)) / 2; x.textBaseline = 'middle'; x.lineJoin = x.lineCap = 'round';
  PADS.forEach(([ic, name], i) => { const on = s.hot === i && !s.edge, z = s.tapped === i ? 0.93 : 1, [u, v] = cellMid(i), cx = X + u * w, cy = Y + v * h, bw = (cw - gp * 2) * z, bh = (ch - gp * 2) * z;
    rr(x, cx - bw / 2, cy - bh / 2, bw, bh, 36 * k); x.fillStyle = on ? INK : 'rgba(255,255,255,.40)'; x.fill();
    x.save(); x.translate(cx, cy - 18 * k); x.scale(1.7 * k, 1.7 * k); x.fillStyle = x.strokeStyle = on ? '#ffb020' : ink; x.lineWidth = 3; ICON[ic](x); x.restore();
    x.fillStyle = on ? '#fff' : ink; x.font = `650 ${23 * k}px ${SF}`; x.textAlign = 'center'; x.fillText(name, cx, cy + 46 * k); });
  const strip = (id: string, bx: number, by: number, bw: number, bh: number, fill?: number) => { const on = s.edge === id; x.save(); rr(x, bx, by, bw, bh, Math.min(bw, bh) / 2); x.clip(); x.fillStyle = on ? INK : 'rgba(11,12,13,.24)'; x.fillRect(bx, by, bw, bh); if (fill != null) { x.fillStyle = on ? '#ff5a1f' : 'rgba(255,255,255,.72)'; bh > bw ? x.fillRect(bx, by + bh * (1 - fill), bw, bh) : x.fillRect(bx, by, bw * fill, bh); } x.restore(); return on; };
  const g2 = gp * 1.7, vw = PX * w - g2 * 2, vh = h * (1 - 2 * PY) - gp * 2, hw = w * (1 - 2 * PX) - gp * 2, hh = PY * h - g2 * 2, vy = Y + PY * h + gp, hx = X + PX * w + gp;
  const mark = (cx: number, cy: number, z: number, c: string, fn: (x: CanvasRenderingContext2D) => void) => { x.save(); x.translate(cx, cy); x.scale(z * k, z * k); x.fillStyle = x.strokeStyle = c; x.lineWidth = 3; fn(x); x.restore(); };
  for (const [id, bx, val, ic] of [['left', X + g2, s.light, EI.sun], ['right', X + w - g2 - vw, s.vol, EI.vol]] as [string, number, number, (x: CanvasRenderingContext2D) => void][]) { const on = strip(id, bx, vy, vw, vh, val), cx = bx + vw / 2; mark(cx, vy + vh - 40 * k, 1.5, on ? '#fff' : ink, ic); x.textAlign = 'center'; x.fillStyle = on || val < 0.88 ? '#fff' : ink; x.font = `850 ${(on ? 36 : 26) * k}px Archivo,${SF}`; x.fillText(String(Math.round(val * 100)), cx, vy + 36 * k); }
  { const by = Y + g2, on = strip('top', hx, by, hw, hh), c = on ? '#fff' : ink, cy = by + hh / 2; mark(hx + 46 * k, cy, 1.35, c, (q) => EI.skip(q, -1)); mark(hx + hw - 46 * k, cy, 1.35, on ? '#ffb020' : c, (q) => EI.skip(q, 1)); x.textAlign = 'center'; x.fillStyle = c; x.font = `700 ${25 * k}px ${SF}`; x.fillText(s.song || 'Dawn', hx + hw / 2, cy); }
  { const by = Y + h - g2 - hh, on = strip('bottom', hx, by, hw, hh, s.seek), cy = by + hh / 2, m = Math.round(s.seek * 214), tm = (n: number) => `${(n / 60) | 0}:${String(n % 60).padStart(2, '0')}`; x.fillStyle = on ? '#fff' : ink; x.font = `700 ${25 * k}px ${SF}`; x.textAlign = 'left'; x.fillText(tm(m), hx + 34 * k, cy); x.textAlign = 'right'; x.fillStyle = on || s.seek < 0.86 ? '#fff' : ink; x.fillText('-' + tm(214 - m), hx + hw - 34 * k, cy); }
}

/** the control pad. s: { act 0..2, hot, tapped, vol, trail [[x,y]…], done, paused } */
export function padScreen(scr: Screen, s: PadState) {
  const key = ['pad', s.act, s.hot, s.edge, s.tapped, Math.round(s.vol * 60), Math.round(s.light * 60), Math.round(s.seek * 90), s.song, s.trail.length, s.done, s.x?.toFixed(2), s.y?.toFixed(2)].join('|');
  scr.draw(key, (x, W, H) => {
    scr.wall(); if (s.tapped === 4) { /* desktop */ } scr.bar(x, W);
    const w = W * 0.68, h = w * 0.567, X = (W - w) / 2, Y = (H - h) / 2 + 16;
    x.save(); x.shadowColor = 'rgba(80,20,0,.35)'; x.shadowBlur = 70; x.shadowOffsetY = 26; rr(x, X, Y, w, h, 60); x.fillStyle = 'rgba(255,255,255,.30)'; x.fill(); x.restore();
    rr(x, X, Y, w, h, 60); const g = x.createLinearGradient(0, Y, 0, Y + h); g.addColorStop(0, 'rgba(255,255,255,.42)'); g.addColorStop(1, 'rgba(255,255,255,.12)'); x.fillStyle = g; x.fill(); x.lineWidth = 3; x.strokeStyle = 'rgba(255,255,255,.75)'; x.stroke();
    const px = (u: number) => X + u * w, py = (v: number) => Y + v * h;
    if (s.act === 0) padFace(x, X, Y, w, h, s);
    if (s.light < 1) { x.fillStyle = `rgba(0,0,0,${(1 - s.light) * 0.5})`; x.fillRect(0, 0, W, H); }
    if (s.act === 1 && s.trail.length > 1) { x.lineJoin = x.lineCap = 'round'; const path = () => { x.beginPath(); s.trail.forEach(([u, v], i) => (i ? x.lineTo(px(u), py(v)) : x.moveTo(px(u), py(v)))); }; path(); x.lineWidth = 34; x.strokeStyle = '#0b0c0d'; x.stroke(); path(); x.lineWidth = 12; x.strokeStyle = '#ffb020'; x.stroke();
      if (s.done) { x.save(); x.translate(X + w / 2, Y + h / 2); x.scale(3, 3); x.fillStyle = x.strokeStyle = '#0b0c0d'; x.lineWidth = 3.4; ICON.shot(x); x.restore(); } }
    if (s.x != null && s.act !== 1) { x.beginPath(); x.arc(px(s.x), py(s.y), 15, 0, 7); x.fillStyle = '#fff'; x.fill(); x.lineWidth = 5; x.strokeStyle = '#0b0c0d'; x.stroke(); }
    if (s.done && s.act === 1 && s.flash! > 0) { x.fillStyle = `rgba(255,255,255,${s.flash})`; x.fillRect(0, 0, W, H); }
  });
}

/** the trackpad lit from inside: a warm sheet of light with the buttons in it; what is touched burns white */
export function glowPad(scr: Screen, s: PadState) {
  const key = [s.act, s.hot, s.edge, s.tapped, Math.round(s.vol * 40), Math.round(s.light * 40), Math.round(s.seek * 60), s.trail.length, s.done].join('|');
  scr.draw(key, (x, W, H) => {
    const g = x.createLinearGradient(0, 0, W, H); g.addColorStop(0, '#e2a25c'); g.addColorStop(0.5, '#d68f48'); g.addColorStop(1, '#cb803c'); x.fillStyle = g; x.fillRect(0, 0, W, H); x.lineJoin = x.lineCap = 'round'; x.textAlign = 'center'; x.textBaseline = 'middle';
    const HOT = '#fffaf0', CR = 'rgba(255,240,214,.34)', gp = 7, cw = (W * (1 - 2 * PX)) / 3, ch = (H * (1 - 2 * PY)) / 2, burn = (on: boolean) => { x.shadowColor = on ? '#fff2d0' : 'transparent'; x.shadowBlur = on ? 44 : 0; };
    if (s.act === 1) { x.fillStyle = 'rgba(255,240,214,.4)'; for (let i = 1; i < 16; i++) for (let j = 1; j < 9; j++) { x.beginPath(); x.arc((i * W) / 16, (j * H) / 9, 4, 0, 7); x.fill(); } if (s.trail.length > 1) { burn(true); x.strokeStyle = HOT; x.lineWidth = 26; x.beginPath(); s.trail.forEach(([u, v], i) => (i ? x.lineTo(u * W, v * H) : x.moveTo(u * W, v * H))); x.stroke(); if (s.done) { x.save(); x.translate(W / 2, H / 2); x.scale(4, 4); x.lineWidth = 3.4; x.fillStyle = HOT; ICON.shot(x); x.restore(); } } return; }
    PADS.forEach(([ic, name], i) => { const on = s.hot === i && !s.edge, [u, v] = cellMid(i), cx = u * W, cy = v * H, z = s.tapped === i ? 0.92 : 1, w = (cw - gp * 2) * z, h = (ch - gp * 2) * z; burn(on); rr(x, cx - w / 2, cy - h / 2, w, h, 40); x.fillStyle = on ? HOT : CR; x.fill(); burn(false); x.fillStyle = x.strokeStyle = on ? '#ff4a12' : '#fff8ea'; x.save(); x.translate(cx, cy - 22); x.scale(2.2, 2.2); x.lineWidth = 3.2; ICON[ic](x); x.restore(); x.font = `750 30px ${SF}`; x.fillText(name.split(' ')[0], cx, cy + 56); });
    const m = gp * 1.7, vw = PX * W - m * 2, vh = H * (1 - 2 * PY) - gp * 2, hw = W * (1 - 2 * PX) - gp * 2, hh = PY * H - m * 2, vy = PY * H + gp, hx = PX * W + gp;
    const strip = (id: string, bx: number, by: number, w: number, h: number, fill: number | null) => { const on = s.edge === id; burn(on); rr(x, bx, by, w, h, Math.min(w, h) / 2); x.fillStyle = on ? 'rgba(255,240,214,.5)' : 'rgba(255,240,214,.24)'; x.fill(); burn(false); if (fill != null) { x.save(); x.clip(); x.fillStyle = on ? HOT : 'rgba(255,244,224,.62)'; h > w ? x.fillRect(bx, by + h * (1 - fill), w, h) : x.fillRect(bx, by, w * fill, h); x.restore(); } }, mark = (cx: number, cy: number, c: string, fn: (x: CanvasRenderingContext2D) => void) => { x.save(); x.translate(cx, cy); x.scale(1.9, 1.9); x.lineWidth = 3; x.fillStyle = x.strokeStyle = c; fn(x); x.restore(); };
    strip('left', m, vy, vw, vh, s.light); strip('right', W - m - vw, vy, vw, vh, s.vol); strip('top', hx, m, hw, hh, null); strip('bottom', hx, H - m - hh, hw, hh, s.seek);
    mark(m + vw / 2, vy + vh - 46, '#ff4a12', EI.sun); mark(W - m - vw / 2, vy + vh - 46, '#ff4a12', EI.vol); mark(hx + 64, m + hh / 2, '#fff8ea', (q) => EI.skip(q, -1)); mark(hx + hw - 64, m + hh / 2, '#fff8ea', (q) => EI.skip(q, 1));
  });
}
