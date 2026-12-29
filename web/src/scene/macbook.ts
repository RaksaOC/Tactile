// The 14" MacBook Pro from the portfolio's project viewer (deviceStage.js), modelled in three.js by the same author.
// Sizes are in cm. Here the lid, screen, keys and trackpad are handed out, so the page can move them.
import type { KeyRow, KeyCap, Legend } from '../models/scene';
import * as THREE from 'three';
import { RoundedBoxGeometry } from 'three/examples/jsm/geometries/RoundedBoxGeometry.js';

export const MAC = { W: 31.26, D: 22.12, T: 1.02, LH: 21.67, SW: 30.52, SH: 19.82, CHIN: 1.32 };
type Plug = 'magsafe' | 'usb' | 'jack' | 'hdmi' | 'sd';
/** What differs between the MacBooks, measured from Apple's side views and from teardown photos. Ports are [kind, side, cm from the back edge]. */
export interface Body {
  W: number; D: number; T: number; LH: number; SW: number; SH: number; CHIN: number;
  /** the lid's thickness, how round the corners are from above, the bottom edge and the lid's back edge */
  lid: number; corner: number; belly: number; back: number;
  notch: boolean; island?: boolean; round: number; grille: boolean; web: boolean; fn: 'full' | 'short' | 'bar'; pad: [number, number]; keys: number; wedge: number;
  ports: [Plug, number, number][]; py: number;
  /** air slits along the bottom of both sides, from and to, and speaker slits */
  vent?: [number, number]; side?: [number, number]; foot: number;
}
const base14: Body = { ...MAC, lid: 0.48, corner: 1, belly: 0.4, back: 0.16, notch: true, round: 0.55, grille: true, web: false, fn: 'full', pad: [15, 8.5], keys: 1, wedge: 0, py: 0.5, foot: 2.6, vent: [8.9, 19.6],
  ports: [['magsafe', -1, 2.73], ['usb', -1, 4.56], ['usb', -1, 6.03], ['jack', -1, 7.3], ['hdmi', 1, 2.74], ['usb', 1, 4.58], ['sd', 1, 7]] };
const pro14: Body = { ...base14, T: 1.1, lid: 0.4, pad: [13, 8.1], py: 0.65 };
const air13: Body = { ...pro14, W: 30.41, D: 21.5, T: 0.75, LH: 21.05, SW: 29.2, SH: 19, CHIN: 1.42, lid: 0.34, corner: 1.15, belly: 0.27, back: 0.14, grille: false, web: true, pad: [12.9, 8.1], keys: 1.05, py: 0.61, foot: 2.4, vent: undefined,
  ports: [['magsafe', -1, 2.33], ['usb', -1, 4.16], ['usb', -1, 5.63], ['jack', 1, 2.32]] };
const old13: Body = { ...pro14, W: 30.41, D: 21.24, T: 1.1, LH: 20.79, SW: 28.65, SH: 17.95, CHIN: 1.95, lid: 0.42, corner: 0.95, belly: 0.3, notch: false, round: 0.02, web: true, fn: 'short', pad: [12.2, 8.1], keys: 1.3, wedge: 0.72, py: 0.7, foot: 2.2, vent: undefined,
  ports: [['usb', -1, 3.1], ['usb', -1, 4.6], ['jack', 1, 3.1]] };
export const BODIES: Record<string, Body> = {
  pro14, air13, old13,
  pro16: { ...pro14, W: 35.57, D: 24.81, T: 1.22, LH: 24.36, SW: 34.82, SH: 22.52, CHIN: 1.31, pad: [15.6, 9.8], keys: 1.55, foot: 2.7, vent: [9.8, 22.2],
    ports: [['magsafe', -1, 3.56], ['usb', -1, 5.42], ['usb', -1, 6.9], ['jack', -1, 8.18], ['hdmi', 1, 3.59], ['usb', 1, 5.45], ['sd', 1, 7.9]] },
  // the PROLED ones: thinner, hardly any edge around the picture, a small island for the camera, and a mark that glows
  oled14: { ...pro14, W: 31.09, D: 21.64, T: 1.1, LH: 21.19, SW: 30.46, SH: 20.0, CHIN: 0.88, lid: 0.35, back: 0.14, round: 0.62, notch: false, island: true, vent: [8.7, 19.2] },
  oled16: { ...pro14, W: 35.56, D: 24.43, T: 1.2, LH: 23.98, SW: 34.92, SH: 22.79, CHIN: 0.88, lid: 0.35, back: 0.14, round: 0.62, notch: false, island: true, pad: [15.6, 9.8], keys: 1.45, foot: 2.7, vent: [9.7, 21.9],
    ports: [['magsafe', -1, 3.5], ['usb', -1, 5.36], ['usb', -1, 6.84], ['jack', -1, 8.12], ['hdmi', 1, 3.53], ['usb', 1, 5.39], ['sd', 1, 7.84]] },
  air15: { ...air13, W: 34.04, D: 23.76, T: 0.77, LH: 23.31, SW: 32.85, SH: 21.26, pad: [14.4, 9.1], keys: 1.35 },
  bar13: { ...old13, fn: 'bar', wedge: 0, T: 1.08, pad: [13.4, 8.3], py: 0.6 },
  neo13: { ...air13, W: 29.75, D: 20.64, T: 0.86, LH: 20.19, SW: 27.95, SH: 17.5, notch: false, round: 0.5, pad: [11.8, 7.8], keys: 1, side: [12.6, 17.4], ports: [['usb', -1, 2.6], ['usb', -1, 4.1], ['jack', -1, 18.6]] },
};

export function materials() {
  return {
    alu: new THREE.MeshPhysicalMaterial({ color: 0xb9bcc0, metalness: 1, roughness: 0.3, clearcoat: 0.3, clearcoatRoughness: 0.35 }),
    well: new THREE.MeshStandardMaterial({ color: 0x050506, metalness: 0, roughness: 0.85, envMapIntensity: 0.1 }),
    pad: new THREE.MeshPhysicalMaterial({ color: 0xc6c9cd, metalness: 1, roughness: 0.24, clearcoat: 0.6, clearcoatRoughness: 0.2 }),
    key: new THREE.MeshStandardMaterial({ color: 0xffffff, metalness: 0, roughness: 0.7, envMapIntensity: 0.12 }),
    hinge: new THREE.MeshStandardMaterial({ color: 0x55585e, metalness: 0.9, roughness: 0.4 }),
    glass: new THREE.MeshPhysicalMaterial({ color: 0x040405, metalness: 0, roughness: 0.1, clearcoat: 1, clearcoatRoughness: 0.04 }),
    lens: new THREE.MeshStandardMaterial({ color: 0x14203a, metalness: 0.6, roughness: 0.15 }),
    port: new THREE.MeshStandardMaterial({ color: 0x0c0c0e, roughness: 0.6 }),
    glow: new THREE.MeshBasicMaterial({ color: 0xffffff }),
    mirror: new THREE.MeshStandardMaterial({ color: 0xffffff, metalness: 1, roughness: 0.03 }),
    cut: new THREE.MeshStandardMaterial({ color: 0x4d5157, metalness: 0.9, roughness: 0.55 }),
    feet: new THREE.MeshStandardMaterial({ color: 0x1a1a1c, roughness: 0.9 }),
  };
}

// rounded rectangle; `rb` rounds the bottom corners differently (0.001 for nearly square)
export function roundRect(w: number, h: number, r: number, cx = 0, cy = 0, rb = r) {
  const s = new THREE.Shape();
  const x = cx - w / 2, y = cy - h / 2;
  r = Math.max(r, 0.001);
  rb = Math.max(rb, 0.001);
  s.moveTo(x + rb, y);
  s.lineTo(x + w - rb, y);
  s.absarc(x + w - rb, y + rb, rb, -Math.PI / 2, 0);
  s.lineTo(x + w, y + h - r);
  s.absarc(x + w - r, y + h - r, r, 0, Math.PI / 2);
  s.lineTo(x + r, y + h);
  s.absarc(x + r, y + h - r, r, Math.PI / 2, Math.PI);
  s.lineTo(x, y + rb);
  s.absarc(x + rb, y + rb, rb, Math.PI, Math.PI * 1.5);
  return s;
}

// a flat rounded rectangle whose UVs run 0..1 across it (for the screens)
export function panel(w: number, h: number, r: number, rb = r) {
  const g = new THREE.ShapeGeometry(roundRect(w, h, r, 0, 0, rb), 12);
  const p = g.attributes.position, uv = g.attributes.uv;
  for (let i = 0; i < p.count; i++) uv.setXY(i, p.getX(i) / w + 0.5, p.getY(i) / h + 0.5);
  uv.needsUpdate = true;
  return g;
}

// the keyboard of a 14" MacBook Pro: rows of [width in key units, legend]. Every row is 14.5 units.
// legend: c = one centred letter, t/b = shifted symbol over the key's own, bl/br = word in a bottom corner,
// tl/tr = modifier symbol in a top corner (with b, its name), fn = function key icon + name
const FN_ICONS = ['☼', '☀', '▤', '⌕', '◉', '☾', '◀◀', '▶‖', '▶▶', '◁', '◁)', '◁))'];
const KEYS: KeyRow[] = [
  [[1.5, { text: 'esc' }], ...FN_ICONS.map((ic, i): KeyRow[number] => [1, { ic, fn: `F${i + 1}` }]), [1, { touch: true }]],
  [[1, { t: '~', b: '`' }], ...'1!2@3#4$5%6^7&8*9(0)'.match(/../g)!.map((p): KeyRow[number] => [1, { t: p[1], b: p[0] }]),
    [1, { t: '_', b: '-' }], [1, { t: '+', b: '=' }], [1.5, { r: 'del' }]],
  [[1.5, { l: 'tab' }], ...'QWERTYUIOP'.split('').map((c): KeyRow[number] => [1, { c }]), [1, { t: '{', b: '[' }], [1, { t: '}', b: ']' }], [1, { t: '|', b: '\\' }]],
  [[1.8, { l: 'caps', led: true }], ...'ASDFGHJKL'.split('').map((c): KeyRow[number] => [1, { c }]), [1, { t: ':', b: ';' }], [1, { t: '"', b: "'" }], [1.7, { r: 'ret' }]],
  [[2.3, { l: 'shift' }], ...'ZXCVBNM'.split('').map((c): KeyRow[number] => [1, { c }]), [1, { t: '<', b: ',' }], [1, { t: '>', b: '.' }], [1, { t: '?', b: '/' }], [2.2, { r: 'shift' }]],
  [[1, { globe: true }], [1, { sign: '⌃', word: 'control' }], [1, { sign: '⌥', word: 'option' }], [1.25, { sign: '⌘', word: 'command' }],
    [5, {}], [1.25, { sign: '⌘', word: 'command', end: true }], [1, { sign: '⌥', word: 'option', end: true }], [3, { arrows: true }]],
];
const U = 1.88, GAP = 0.2, PAD = 0.2, SHORT = 1.16; // the function row is full height, as on every MacBook Pro since 2021
const KB_W = 14.5 * U + PAD * 2 - GAP, depth = (fn: Body['fn']) => (fn === 'full' ? U : SHORT) + 5 * U + PAD * 2 - GAP;

// every key cap: centre (x, z from the top-left of the keyboard well), size and legend
function keyCaps(fn: Body['fn']) {
  const caps: KeyCap[] = [];
  let z = PAD;
  const top = KEYS[0], first: KeyRow = fn === 'bar' ? [top[0], [12, { bar: true }], top[13]] : top;
  [first, ...KEYS.slice(1)].forEach((row, r) => {
    const pitch = r === 0 && fn !== 'full' ? SHORT : U, d = pitch - GAP;
    let x = PAD;
    for (const [w, lg] of row) {
      if (lg.arrows) {
        const hd = (d - 0.08) / 2;
        caps.push({ x: x + U / 2 - GAP / 2, z: z + d - hd / 2, w: U - GAP, d: hd, lg: { c: '◀', small: true } });
        caps.push({ x: x + U * 1.5 - GAP / 2, z: z + hd / 2, w: U - GAP, d: hd, lg: { c: '▲', small: true } });
        caps.push({ x: x + U * 1.5 - GAP / 2, z: z + d - hd / 2, w: U - GAP, d: hd, lg: { c: '▼', small: true } });
        caps.push({ x: x + U * 2.5 - GAP / 2, z: z + d - hd / 2, w: U - GAP, d: hd, lg: { c: '▶', small: true } });
      } else {
        caps.push({ x: x + (w * U - GAP) / 2, z: z + d / 2, w: w * U - GAP, d, lg });
      }
      x += w * U;
    }
    z += pitch;
  });
  return caps;
}

// the signs on the keys, each on a 24 square
const SIGN: Record<string, string> = {
  tab: 'M2 12h16.500M12 5.500L18.500 12 12 18.500M21.500 5.500v13', shift: 'M12 3.500L3.500 12.500H8V20h8v-7.500h4.500z', caps: 'M12 2L3.500 10.500H8V16h8v-5.500h4.500zM8 19h8v3H8z', ret: 'M20.500 5.500v5a3 3 0 0 1-3 3H4M8.500 8.500l-5 5 5 5', del: 'M8 5.500h14v13H8L2 12zM12 9l6 6M18 9l-6 6',
  dim: 'M12 8.700a3.300 3.300 0 1 0 .01 0zM12 3.500v.6M12 19.900v.6M3.500 12h.6M19.900 12h.6M6 6l.4.4M17.600 17.600l.4.4M18 6l-.4.4M6.400 17.600l-.4.4', bright: 'M12 8a4 4 0 1 0 .01 0zM12 2v2.500M12 19.500V22M2 12h2.500M19.500 12H22M5 5l1.700 1.700M17.300 17.300L19 19M19 5l-1.700 1.700M6.700 17.300L5 19',
  mission: 'M2 5h9v6H2zM2 14h9v5H2zM14.500 5H22v14h-7.500z', search: 'M10 3.500a6.500 6.500 0 1 0 .01 0zM15 15l6 6', mic: 'M12 2.500a3 3 0 0 1 3 3v6a3 3 0 0 1-6 0v-6a3 3 0 0 1 3-3zM5.500 11a6.500 6.500 0 0 0 13 0M12 17.500V22M8.500 22h7', moon: 'M9 3.500A9 9 0 1 0 20.500 15 8 8 0 0 1 9 3.500z',
  rew: 'M12 6v12L2.500 12zM22 6v12l-9.500-6z', play: 'M2.500 5.500v13L13 12zM16.500 5.500v13M21 5.500v13', ff: 'M12 6v12l9.500-6zM2 6v12l9.500-6z', mute: 'M3 9.500h4L12 5v14l-5-4.500H3zM3 3l18 18', low: 'M5 9.500h4L14 5v14l-5-4.500H5zM17.500 9.500a4 4 0 0 1 0 5', loud: 'M1.500 9.500h4L10.500 5v14l-5-4.500h-4zM14 9.500a4 4 0 0 1 0 5M17 7.500a7.500 7.500 0 0 1 0 9M20 5.500a11 11 0 0 1 0 13',
};
const FSIGN = ['dim', 'bright', 'mission', 'search', 'mic', 'moon', 'rew', 'play', 'ff', 'mute', 'low', 'loud'];
// the legends, white on transparent, drawn to lie on the key tops. Places and sizes are measured from a real keyboard
function legendTexture(caps: KeyCap[], KB_D: number) {
  const k = 80; // px per cm
  const c = document.createElement('canvas');
  c.width = Math.round(KB_W * k);
  c.height = Math.round(KB_D * k);
  const x = c.getContext('2d');
  x!.fillStyle = x!.strokeStyle = '#fff'; x!.textBaseline = 'middle'; x!.lineJoin = x!.lineCap = 'round';
  const text = (s: string, a: number, b: number, px: number, wt = 500, al: CanvasTextAlign = 'center') => { x!.font = `${wt} ${px}px -apple-system, "SF Pro Text", "Helvetica Neue", Arial, sans-serif`; x!.textAlign = al; x!.fillText(s, a, b); };
  const sign = (n: string, a: number, b: number, z = 34, w = 2) => { x!.save(); x!.translate(a - z / 2, b - z / 2); x!.scale(z / 24, z / 24); x!.lineWidth = w; x!.stroke(new Path2D(SIGN[n])); x!.restore(); };
  let f = 0;
  for (const { x: cx0, z: cz0, w, d, lg } of caps) {
    const cx = cx0 * k, cy = cz0 * k, hw = (w * k) / 2, hd = (d * k) / 2, L = cx - hw + 13, R = cx + hw - 13;
    if (lg.c && lg.small) { const [ux, uy] = ({ '◀': [-1, 0], '▲': [0, -1], '▼': [0, 1], '▶': [1, 0] } as Record<string, number[]>)[lg.c], q = 9; x!.beginPath(); x!.moveTo(cx + ux * q, cy + uy * q); x!.lineTo(cx - ux * q + uy * q, cy - uy * q + ux * q); x!.lineTo(cx - ux * q - uy * q, cy - uy * q - ux * q); x!.fill(); }
    else if (lg.c) text(lg.c, cx, cy + 2, 43, 400);
    if (lg.t) { const num = /[0-9`]/.test(lg.b!); text(lg.t, cx, cy - (num ? 32 : 28), num ? 31 : 35, 480); text(lg.b!, cx, cy + (num ? 20 : 26), num ? 41 : 35, 450); }
    if (lg.word) { text(lg.word, cx, cy + 33, 33, 560); const half = x!.measureText(lg.word).width / 2; // the sign stands over the word's outer end
      const z = 38, a = lg.end ? cx + half - z / 2 : cx - half + z / 2; x!.lineWidth = 2.6; x!.save(); x!.translate(a, cy - 32); x!.scale(1.36, 1.36); x!.translate(-a, 32 - cy);
      if (lg.sign === '⌃') { x!.beginPath(); x!.moveTo(a - 10, cy - 27); x!.lineTo(a, cy - 38); x!.lineTo(a + 10, cy - 27); x!.stroke(); }
      else if (lg.sign === '⌥') { x!.beginPath(); x!.moveTo(a - 14, cy - 43); x!.lineTo(a - 5, cy - 43); x!.lineTo(a + 5, cy - 22); x!.lineTo(a + 14, cy - 22); x!.moveTo(a + 4, cy - 43); x!.lineTo(a + 14, cy - 43); x!.stroke(); }
      else { const s = 5, o = 13, b = cy - 32; x!.beginPath(); x!.rect(a - s, b - s, s * 2, s * 2); for (const [i, j] of [[-1, -1], [1, -1], [1, 1], [-1, 1]]) { const r = (o - s) / 2; x!.moveTo(a + i * s, b + j * s); x!.lineTo(a + i * s, b + j * (s + r)); x!.arc(a + i * (s + r), b + j * (s + r), r, i < 0 ? 0 : Math.PI, (i < 0 ? 0 : Math.PI) + i * j * -1.5 * Math.PI * -1, i * j > 0 ? false : true); x!.lineTo(a + i * s, b + j * s); } x!.stroke(); } x!.restore(); }
    const low = lg.text === 'esc' && d < 1.2;
    if (lg.text) text(lg.text, L, low ? cy + 14 : cy + 31, low ? 29 : 34, 560, 'left');
    if (lg.l) sign(lg.l, L + 20, cy + 28, 43, 2.1);
    if (lg.r) sign(lg.r, R - 20, cy + 28, 43, 2.1);
    if (lg.led) { x!.beginPath(); x!.arc(L + 5, cy - 34, 5, 0, 7); x!.fill(); }
    if (lg.fn && d < 1.2) sign(FSIGN[f++], cx, cy, 40, 2.2);
    else if (lg.fn) { sign(FSIGN[f++], cx, cy - 22, 48, 2); text(lg.fn, cx, cy + 33, 26, 650); }
    if (lg.globe) {
      const gx = cx - 34, gy = cy + 30, r = 18; text('fn', cx + 27, cy + 32, 34, 560); x!.lineWidth = 2.2;
      x!.beginPath(); x!.arc(gx, gy, r, 0, Math.PI * 2); x!.stroke();
      x!.beginPath(); x!.ellipse(gx, gy, r * 0.45, r, 0, 0, Math.PI * 2); x!.moveTo(gx - r, gy); x!.lineTo(gx + r, gy); x!.moveTo(gx, gy - r); x!.lineTo(gx, gy + r); x!.moveTo(gx - 13, gy - 7); x!.lineTo(gx + 13, gy - 7); x!.moveTo(gx - 13, gy + 7); x!.lineTo(gx + 13, gy + 7); x!.stroke();
    }
    if (lg.touch) {
      x!.lineWidth = 2;
      x!.globalAlpha = 0.35;
      x!.beginPath(); x!.arc(cx, cy, Math.min(hw, hd) - 0.12 * k, 0, Math.PI * 2); x!.stroke();
      x!.globalAlpha = 1;
    }
  }
  const tex = new THREE.CanvasTexture(c);
  tex.colorSpace = THREE.SRGBColorSpace;
  tex.anisotropy = 8;
  return tex;
}

// speaker grille: rows of tiny holes
function grilleTexture(w: number, h: number) {
  const c = document.createElement('canvas');
  c.width = Math.round(w / 0.125) * 8;
  c.height = Math.round(h / 0.125) * 8;
  const x = c.getContext('2d');
  x!.fillStyle = '#000';
  for (let j = 4; j < c.height; j += 8) for (let i = 4; i < c.width - 2; i += 8) { x!.beginPath(); x!.arc(i, j, 2, 0, Math.PI * 2); x!.fill(); }
  const t = new THREE.CanvasTexture(c); t.anisotropy = 16; return t;
}

// a flat-sided slab with crisp edges: a rounded outline (corners rTop / rBot) pushed out by `depth`
export function slab(w: number, h: number, rTop: number, rBot: number, depth: number, bevel = 0.045, hole: THREE.Path | null = null) {
  const s = roundRect(w - bevel * 2, h - bevel * 2, rTop - bevel, 0, 0, rBot - bevel); if (hole) s.holes.push(hole);
  const g = new THREE.ExtrudeGeometry(s, {
    depth: depth - bevel * 2, bevelEnabled: true, bevelThickness: bevel, bevelSize: bevel, bevelSegments: 3, curveSegments: 20,
  });
  g.translate(0, 0, bevel);
  return g;
}

const KEY_H = 0.006, KEY_Y = -0.15, TRAVEL = 0.15; // the legends, the middle of a key and how far it goes, from the top of the metal
// the keys in the order of KEYS, by the names browsers give them
export const CODES = ('Escape F1 F2 F3 F4 F5 F6 F7 F8 F9 F10 F11 F12 Power Backquote Digit1 Digit2 Digit3 Digit4 Digit5 Digit6 Digit7 Digit8 Digit9 Digit0 Minus Equal Backspace Tab KeyQ KeyW KeyE KeyR KeyT KeyY KeyU KeyI KeyO KeyP BracketLeft BracketRight Backslash '
  + 'CapsLock KeyA KeyS KeyD KeyF KeyG KeyH KeyJ KeyK KeyL Semicolon Quote Enter ShiftLeft KeyZ KeyX KeyC KeyV KeyB KeyN KeyM Comma Period Slash ShiftRight Fn ControlLeft AltLeft MetaLeft Space MetaRight AltRight ArrowLeft ArrowUp ArrowDown ArrowRight').split(' ');

// Tactile's mark: a T, with the fingertip that dents it and the wave it sends out. Drawn on a 512 square, centred on the mark.
function logo() {
  const X = (x: number) => x - 276, Y = (y: number) => 268 - y, P = Math.PI, q = new THREE.Shape(), cx = X(362), cy = Y(172), r = 36;
  q.moveTo(X(116), Y(116)); q.lineTo(X(310.6), Y(116)); q.absarc(cx, cy, 76, Math.atan2(56, -51.4), Math.atan2(-62, -44) + 2 * P, false);
  q.lineTo(X(318), Y(384)); q.absarc(X(282), Y(384), r, 0, -P / 2, true); q.lineTo(X(230), Y(420)); q.absarc(X(230), Y(384), r, -P / 2, -P, true); q.lineTo(X(194), Y(232)); q.lineTo(X(116), Y(232)); q.absarc(X(116), Y(196), r, -P / 2, -P, true); q.lineTo(X(80), Y(152)); q.absarc(X(116), Y(152), r, P, P / 2, true);
  const dot = new THREE.Shape(); dot.absarc(cx, cy, 52, 0, 2 * P, false);
  const a = 0.96, w = new THREE.Shape(); w.absarc(cx, cy, 110, -a, a, false); w.absarc(cx + 98 * Math.cos(a), cy + 98 * Math.sin(a), 12, a, a + P, false); w.absarc(cx, cy, 86, a, -a, true); w.absarc(cx + 98 * Math.cos(a), cy - 98 * Math.sin(a), 12, P - a, 2 * P - a, false);
  return [q, dot, w];
}

/** The outline of a slab from above, always with the same number of points. The front edge has many, so a groove can be pressed into it. */
function outline(w: number, h: number, r: number) {
  const p: [number, number][] = [], q = Math.PI / 2, arc = (cx: number, cz: number, a: number) => { for (let i = 0; i <= 14; i++) p.push([cx + Math.cos(a + (q * i) / 14) * r, cz + Math.sin(a + (q * i) / 14) * r]); };
  const x = w / 2 - r, z = h / 2 - r;
  arc(x, -z, -q); arc(x, z, 0);
  for (let i = 1; i < 90; i++) p.push([x - (2 * x * i) / 90, h / 2]);
  arc(-x, z, q); arc(-x, -z, 2 * q);
  return p;
}
/** A slab made of rings, each [how far in, how high]. `press` moves a point of a ring, for the groove. */
function rings(w: number, h: number, r: number, rows: [number, number][], press: (x: number, z: number, y: number) => number = () => 0) {
  const v: number[] = [], idx: number[] = []; let n = 0;
  rows.forEach(([inset, y]) => { const o = outline(w - inset * 2, h - inset * 2, Math.max(r - inset, 0.05)); n = o.length; o.forEach(([x, z]) => v.push(x, y, z - press(x, z, y))); });
  for (let k = 0; k < rows.length - 1; k++) for (let i = 0; i < n; i++) { const a = k * n + i, b = k * n + ((i + 1) % n); idx.push(a, a + n, b, b, a + n, b + n); }
  const g = new THREE.BufferGeometry(); g.setAttribute('position', new THREE.Float32BufferAttribute(v, 3)); g.setIndex(idx); g.computeVertexNormals();
  const last = (k: number) => Array.from({ length: n }, (_, i) => new THREE.Vector2(v[(k * n + i) * 3], v[(k * n + i) * 3 + 2]));
  return { g, last };
}
/** A flat face between outlines, looking up or down. */
function face(pts: THREE.Vector2[], y: number, up: boolean, hole?: THREE.Vector2[]) {
  const s = new THREE.Shape(pts.map((p) => new THREE.Vector2(p.x, -p.y))); if (hole) s.holes.push(new THREE.Path(hole.map((p) => new THREE.Vector2(p.x, -p.y))));
  const g = new THREE.ShapeGeometry(s); g.rotateX(-Math.PI / 2); g.translate(0, y, 0);
  if (!up) { const i = g.index!; for (let k = 0; k < i.count; k += 3) { const a = i.getX(k); i.setX(k, i.getX(k + 1)); i.setX(k + 1, a); } g.computeVertexNormals(); }
  return g;
}

export function macbook(m: { glow?: THREE.Material; alu: THREE.MeshPhysicalMaterial; well: THREE.MeshStandardMaterial; pad: THREE.MeshPhysicalMaterial; key: THREE.MeshStandardMaterial; hinge: THREE.MeshStandardMaterial; glass: THREE.MeshPhysicalMaterial; lens: THREE.MeshStandardMaterial; port: THREE.MeshStandardMaterial; mirror: THREE.MeshStandardMaterial; cut: THREE.MeshStandardMaterial; feet: THREE.MeshStandardMaterial }, screenMat: THREE.MeshBasicMaterial, B: Body = base14) {
  const { W, D, T, LH, SW, SH, CHIN } = B, KB_D = depth(B.fn);
  const g = new THREE.Group();

  // the base: flat sides, crisp top edge, round corners seen from above
  // the keyboard sits in a well cut into it, so its keys end level with the metal
  const top = T + 0.003, wellZ = -D / 2 + B.keys + KB_D / 2, WELL = B.web ? 0.05 : 0.36, RIM = 0.06;
  const hole = () => new THREE.Path(roundRect(KB_W + RIM * 2, KB_D + RIM * 2, 0.4).getPoints(10).map((p) => new THREE.Vector2(p.x, p.y - wellZ)).reverse());
  const bend = (n: number, r: number) => Array.from({ length: n + 1 }, (_, i): [number, number] => [r * (1 - Math.sin((i / n) * Math.PI / 2)), r * (1 - Math.cos((i / n) * Math.PI / 2))]);
  // the groove to open the lid: pressed into the front edge, right under it
  const GW = 3.15, groove = (x: number, z: number, y: number) => { if (z < D / 2 - 0.5 || y < T - 0.27) return 0; const e = Math.min(Math.max((GW - Math.abs(x)) / 0.5, 0), 1); return e * e * (3 - 2 * e) * 0.17 * Math.min((y - T + 0.27) / 0.09, 1); };
  const shell = rings(W, D, B.corner, [...bend(8, B.belly), [0, T - 0.27], [0, T - 0.22], [0, T - 0.18], [0, T - 0.05], [0.012, T - 0.02], [0.04, T]], groove);
  const lower = (g: THREE.BufferGeometry) => { if (!B.wedge) return g; const p = g.attributes.position; for (let i = 0; i < p.count; i++) if (p.getY(i) < T / 2) p.setY(i, p.getY(i) + B.wedge * Math.max(0, (p.getZ(i) + D / 2) / D)); g.computeVertexNormals(); return g; };
  const count = shell.g.attributes.position.count / outline(1, 1, 0.1).length;
  const deckHole = roundRect(KB_W + RIM * 2, KB_D + RIM * 2, 0.4).getPoints(10).map((p) => new THREE.Vector2(p.x, p.y + wellZ));
  for (const geo of [lower(shell.g), face(shell.last(count - 1), T, true, deckHole), lower(face(shell.last(0), 0, false))]) g.add(new THREE.Mesh(geo, m.alu));
  // ports: thin layers on the side, one inside the other. Every shape lies in the plane of the side, x to the front and y up
  const layer = (shape: THREE.Shape, mat: THREE.Material, side: number, z: number, y: number, out: number) => { const p = new THREE.Mesh(new THREE.ShapeGeometry(shape, 14), mat); p.rotation.y = (side * Math.PI) / 2; p.position.set(side * (W / 2 + out), y, z); g.add(p); };
  const pill = (w: number, h: number, r = h / 2) => roundRect(w, h, Math.min(r, h / 2 - 0.001));
  const ring = (o: THREE.Shape, hole: THREE.Shape) => { o.holes.push(new THREE.Path(hole.getPoints(14).reverse())); return o; };
  const hdmi = (w: number, h: number) => { const q = new THREE.Shape(), a = w / 2, b = h / 2, c = 0.05; q.moveTo(-a + c, b); q.lineTo(a - c, b); q.quadraticCurveTo(a, b, a, b - c); q.lineTo(a, -b * 0.25); q.lineTo(a - 0.2, -b); q.lineTo(-a + 0.2, -b); q.lineTo(-a, -b * 0.25); q.lineTo(-a, b - c); q.quadraticCurveTo(-a, b, -a + c, b); return q; };
  for (const [kind, side, back] of B.ports) {
    const z = back - D / 2, y = T * B.py + (B.wedge ? 0.06 : 0);
    if (kind === 'magsafe') {
      layer(ring(pill(1.76, 0.36), pill(1.7, 0.3)), m.cut, side, z, y, 0.003); layer(pill(1.7, 0.3), m.hinge, side, z, y, 0.002); layer(pill(1.16, 0.165), m.port, side, z, y, 0.004);
      for (let i = -2; i <= 2; i++) { const c = new THREE.Shape(); c.absarc(0, 0, 0.036, 0, Math.PI * 2, false); layer(c, m.mirror, side, z + i * 0.2, y, 0.006); }
    } else if (kind === 'usb') { layer(ring(pill(0.92, 0.33), pill(0.86, 0.27)), m.cut, side, z, y, 0.003); layer(pill(0.86, 0.27), m.port, side, z, y, 0.002); layer(pill(0.6, 0.07, 0.03), m.hinge, side, z, y, 0.005); }
    else if (kind === 'jack') { const c = (q: number) => { const o = new THREE.Shape(); o.absarc(0, 0, q, 0, Math.PI * 2, false); return o; }; layer(ring(c(0.215), c(0.18)), m.cut, side, z, y, 0.003); layer(c(0.18), m.port, side, z, y, 0.002); layer(ring(c(0.12), c(0.095)), m.hinge, side, z, y, 0.004); }
    else if (kind === 'hdmi') { layer(hdmi(1.5, 0.52), m.cut, side, z, y - 0.02, 0.002); layer(hdmi(1.42, 0.45), m.port, side, z, y - 0.02, 0.004); layer(pill(1.05, 0.09, 0.03), m.hinge, side, z, y + 0.01, 0.006); }
    else { layer(ring(pill(2.7, 0.3, 0.1), pill(2.63, 0.23, 0.08)), m.cut, side, z, y, 0.003); layer(pill(2.63, 0.23, 0.08), m.port, side, z, y, 0.002); for (let i = 0; i < 9; i++) layer(pill(0.1, 0.05, 0.02), m.hinge, side, z - 1 + i * 0.25, y - 0.07, 0.005); }
  }
  // the slits the air goes in by, where the sides start to turn under
  if (B.vent) for (const side of [-1, 1]) { const [a, b] = B.vent, v = new THREE.Mesh(new RoundedBoxGeometry(0.22, 0.085, b - a, 3, 0.04), m.port); v.position.set(side * (W / 2 - 0.17), 0.1, (a + b) / 2 - D / 2); g.add(v); }
  // speakers that sound out of the sides: rows of small holes
  if (B.side) for (const side of [-1, 1]) for (let i = 0; i < 34; i++) for (let k = 0; k < 2; k++) { const c = new THREE.Shape(); c.absarc(0, 0, 0.036, 0, Math.PI * 2, false); layer(c, m.port, side, B.side[0] - D / 2 + ((B.side[1] - B.side[0]) * (i + k / 2)) / 34, T * 0.5 + k * 0.12, 0.002); }
  // feet
  for (const sx of [-1, 1]) for (const sz of [-1, 1]) {
    const up = sz > 0 ? B.wedge * 0.86 : 0, f = new THREE.Mesh(new THREE.CylinderGeometry(1, 0.86, 0.17 + up, 40), m.feet);
    f.position.set(sx * (W / 2 - B.foot), -0.055 + up / 2, sz * (D / 2 - B.foot)); g.add(f);
  }

  const wellGeo = new THREE.ShapeGeometry(roundRect(KB_W + RIM * 2, KB_D + RIM * 2, 0.4), 8);
  const well = new THREE.Mesh(wellGeo, m.well); well.rotation.x = -Math.PI / 2; well.position.set(0, T, wellZ); well.visible = false; // only for finding the key under a pointer
  const floor = new THREE.Mesh(wellGeo, m.well); floor.rotation.x = -Math.PI / 2; floor.position.set(0, T - WELL, wellZ);
  // the well's black walls, and the metal that closes it underneath
  const wall = new THREE.Mesh(new THREE.ExtrudeGeometry((() => { const s = roundRect(KB_W + RIM * 2 + 0.2, KB_D + RIM * 2 + 0.2, 0.5); s.holes.push(new THREE.Path(roundRect(KB_W + 0.02, KB_D + 0.02, 0.36).getPoints(10).reverse())); return s; })(), { depth: Math.max(WELL - 0.07, 0.01), bevelEnabled: false, curveSegments: 10 }), m.well); wall.rotation.x = -Math.PI / 2; wall.position.set(0, T - WELL, wellZ);
  const lidUnder = new THREE.Mesh(new THREE.ShapeGeometry(roundRect(KB_W + RIM * 2 + 0.01, KB_D + RIM * 2 + 0.01, 0.4), 10), m.alu); lidUnder.rotation.x = Math.PI / 2; lidUnder.position.set(0, -0.001, wellZ);
  g.add(well, floor); if (!B.web) g.add(wall, lidUnder);

  const caps = keyCaps(B.fn);
  const keys = new THREE.InstancedMesh(new RoundedBoxGeometry(1, 0.3, 1, 2, 0.05), m.key, caps.length);
  const o = new THREE.Object3D();
  caps.forEach((cp, i) => {
    o.position.set(cp.x - KB_W / 2, T + KEY_Y, wellZ - KB_D / 2 + cp.z);
    o.scale.set(cp.w, 1, cp.d);
    o.updateMatrix();
    keys.setMatrixAt(i, o.matrix);
  });
  g.add(keys);
  // one small plane for each legend, so it goes down with its key
  const lp = new Float32Array(caps.length * 12), lu = new Float32Array(caps.length * 8), li: number[] = [];
  caps.forEach((cp, i) => {
    [[-1, -1], [1, -1], [1, 1], [-1, 1]].forEach(([a, b], j) => { const px = cp.x + (a * cp.w) / 2, pz = cp.z + (b * cp.d) / 2; lp.set([px - KB_W / 2, top + KEY_H, wellZ - KB_D / 2 + pz], i * 12 + j * 3); lu.set([px / KB_W, 1 - pz / KB_D], i * 8 + j * 2); });
    li.push(i * 4, i * 4 + 2, i * 4 + 1, i * 4, i * 4 + 3, i * 4 + 2);
  });
  const lg = new THREE.BufferGeometry(); lg.setAttribute('position', new THREE.BufferAttribute(lp, 3)); lg.setAttribute('uv', new THREE.BufferAttribute(lu, 2)); lg.setIndex(li);
  const legends = new THREE.Mesh(lg,
    new THREE.MeshBasicMaterial({ map: legendTexture(caps, KB_D), color: 0xf2f2f4, transparent: true, depthWrite: false, toneMapped: false }));
  legends.frustumCulled = false;
  g.add(legends);

  // speaker grilles either side of the keyboard: from its well to the edge of the metal, and as deep as the keys
  const gIn = KB_W / 2 + RIM + 0.14, gOut = W / 2 - 0.3, gD = KB_D + RIM * 2, gt = grilleTexture(gOut - gIn, gD);
  if (B.grille) for (const s of [-1, 1]) {
    const gr = new THREE.Mesh(new THREE.PlaneGeometry(gOut - gIn, gD),
      new THREE.MeshBasicMaterial({ map: gt, transparent: true, opacity: 0.55, depthWrite: false }));
    gr.rotation.x = -Math.PI / 2;
    gr.position.set((s * (gIn + gOut)) / 2, top + 0.012, wellZ);
    g.add(gr);
  }

  // trackpad, with the fine gap around it
  const [PW, PD] = B.pad, padZ = wellZ + KB_D / 2 + Math.max((D / 2 - wellZ - KB_D / 2 - PD) / 2, 0.42) + PD / 2;
  const rim = new THREE.Mesh(new THREE.ShapeGeometry(roundRect(PW + 0.06, PD + 0.06, 0.58), 8), m.hinge);
  rim.rotation.x = -Math.PI / 2;
  rim.position.set(0, top, padZ);
  g.add(rim);
  const pad = new THREE.Mesh(new THREE.ShapeGeometry(roundRect(PW, PD, 0.55), 8), m.pad);
  pad.rotation.x = -Math.PI / 2;
  pad.position.set(0, top + 0.015, padZ);
  g.add(pad);

  const hinge = new THREE.Mesh(new THREE.CylinderGeometry(0.36, 0.36, W - 6, 24), m.hinge);
  hinge.rotation.z = Math.PI / 2;
  hinge.position.set(0, T - 0.3, -D / 2 + 0.12); // tucked in at the back, behind the lid
  g.add(hinge);

  // the lid, hinged at the back, turned just past upright: a thin slab, the screen almost to its edges
  const lid = new THREE.Group();
  lid.position.set(0, T + 0.035, -D / 2 + 0.45);
  lid.rotation.x = -0.2;
  // as deep as the base: it reaches a little under the hinge, so shut the two are one block
  const LB = B.lid, back = rings(W, D, B.corner, [...bend(7, B.back).map(([i, y]): [number, number] => [i, y - LB]), [0, -0.05], [0.012, -0.02], [0.035, 0]]), rows = back.g.attributes.position.count / outline(1, 1, 0.1).length;
  // lying down like the base: stand it up, its underside to the front
  const stand = (geo: THREE.BufferGeometry) => { geo.rotateX(Math.PI / 2); geo.translate(0, D / 2 - 0.45, 0); return geo; };
  for (const geo of [back.g, face(back.last(rows - 1), 0, true), face(back.last(0), -LB, false)]) lid.add(new THREE.Mesh(stand(geo), m.alu));
  // the rubber around the glass, which closes on the metal: the dark line between lid and base
  const seal = rings(W - 0.09, D - 0.09, B.corner - 0.04, [[0, 0], [0, 0.028], [0.05, 0.028]]); lid.add(new THREE.Mesh(stand(seal.g), m.feet));
  const bezel = new THREE.Mesh(new THREE.ShapeGeometry(roundRect(W - 0.12, LH - 0.12, B.corner - 0.1, 0, 0, 0.26), 12), m.glass);
  bezel.position.set(0, LH / 2, 0.01);
  lid.add(bezel);
  const screen = new THREE.Mesh(panel(SW, SH, B.round, B.notch ? 0.08 : B.round), screenMat);
  screen.position.set(0, CHIN + SH / 2, 0.03);
  lid.add(screen);
  // the notch, cut into the top of the screen, and its camera
  const notch = new THREE.Mesh(new THREE.ShapeGeometry(roundRect(2.6, 0.62, 0.0, 0, 0, 0.16), 6), new THREE.MeshBasicMaterial({ color: 0x000000 }));
  notch.position.set(0, CHIN + SH - 0.18, 0.05);
  if (B.notch) lid.add(notch);
  if (B.island) { const isle = new THREE.Mesh(new THREE.ShapeGeometry(roundRect(1.9, 0.5, 0.25), 16), notch.material); isle.position.set(0, CHIN + SH - 0.42, 0.05); lid.add(isle); }
  const cam = new THREE.Mesh(new THREE.CircleGeometry(0.075, 20), m.lens);
  cam.position.set(B.island ? 0.62 : 0, B.island ? CHIN + SH - 0.42 : B.notch ? CHIN + SH - 0.1 : CHIN + SH + (LH - CHIN - SH) / 2, 0.06);
  lid.add(cam);
  g.add(lid);

  // the mark on the back of the lid, polished like a mirror, and the name cut into the underside
  const mark = new THREE.Mesh(new THREE.ShapeGeometry(logo(), 24), B.island && m.glow ? m.glow : m.mirror);
  mark.scale.setScalar(0.0135); mark.rotation.y = Math.PI; mark.position.set(0, D / 2 - 0.45, -B.lid - 0.012); const cutIn = new THREE.Mesh(mark.geometry, m.port); cutIn.scale.copy(mark.scale); cutIn.rotation.copy(mark.rotation); cutIn.position.set(0.025, mark.position.y + 0.05, -B.lid - 0.009); lid.add(mark, cutIn);
  const press = new Float32Array(caps.length), dummy = new THREE.Object3D();
  /** a key goes down by v, from 0 to 1 */
  const setKey = (i: number, v: number) => { if (press[i] === v) return; press[i] = v; const cp = caps[i], dy = -v * TRAVEL; dummy.position.set(cp.x - KB_W / 2, T + KEY_Y + dy, wellZ - KB_D / 2 + cp.z); dummy.scale.set(cp.w * (1 - v * 0.05), 1, cp.d * (1 - v * 0.05)); dummy.updateMatrix(); keys.setMatrixAt(i, dummy.matrix); keys.instanceMatrix.needsUpdate = true; for (let j = 0; j < 4; j++) lp[i * 12 + j * 3 + 1] = top + KEY_H + dy; lg.attributes.position.needsUpdate = true; };
  /** which key is at a point of the keyboard, in the Mac's own cm */
  const keyAt = (x: number, z: number) => caps.findIndex((cp) => Math.abs(x - cp.x + KB_W / 2) < cp.w / 2 + 0.1 && Math.abs(z - wellZ + KB_D / 2 - cp.z) < cp.d / 2 + 0.1);
  Object.assign(g.userData, { well, setKey, keyAt,  lid, screen, pad, keys, caps, padZ, padY: top + 0.015, padW: PW, padD: PD, wellZ, deep: KB_D });
  return g;
}

