import type { Floor, KeyPress, MacParts, PadState, PageWord, WordEntrance, WordPlace } from './models/scene';
import type { SoundName } from './models/content';
import * as THREE from 'three';
import Lenis from 'lenis';
import { RoundedBoxGeometry } from 'three/examples/jsm/geometries/RoundedBoxGeometry.js';
import { Stage, Word, flatGeo, adv } from './scene/stage';
import { macbook, materials, MAC, CODES } from './scene/macbook';
import { Screen, padScreen, PADS, glowPad, PX, PY, EDGES, edgeAt, cellAt, cellMid, DAWN } from './scene/screens';
import { TOOLS } from './content/icons';
import { sound, mute, isMuted, audible, wasAudible, onSound, gust, levels, player } from './audio/player';
import { notchUI } from './content/notch';
import { toolScreen, copyScreen, COPIES, PASTES, STEP } from './content/tools';
import { film, filmPad, FILM_KEYS, FILM_AT, LINES, LEN } from './content/film';

const $ = <T extends HTMLElement = HTMLElement>(s: string, r: ParentNode | null = document): T => r!.querySelector(s) as T, $$ = <T extends HTMLElement = HTMLElement>(s: string, r: ParentNode | null = document): T[] => [...r!.querySelectorAll(s)] as T[];
const clamp = (v: number, a = 0, b = 1) => Math.min(b, Math.max(a, v)), mix = (a: number, b: number, k: number) => a + (b - a) * k;
const PI2 = Math.PI / 2, ease = (k: number) => k * k * (3 - 2 * k), span = (v: number, a: number, b: number) => clamp((v - a) / (b - a)), inOut = (k: number) => (k < 0.5 ? 4 * k * k * k : 1 - Math.pow(-2 * k + 2, 3) / 2);
const calm = matchMedia('(prefers-reduced-motion: reduce)').matches, fine = matchMedia('(hover:hover) and (pointer:fine)').matches;
const INK = '#0b0c0d', CREAM = '#ffe7c4';

{ // the speaker shows what can really be heard: until the browser lets sound start it is off, and one click turns it on
  const b = $('#mute'); onSound(() => { const on = audible(); b.setAttribute('aria-pressed', !on); b.setAttribute('aria-label', on ? 'Turn the sounds off' : 'Turn the sounds on'); b.classList.toggle('ask', !on && !isMuted()); });
  b.addEventListener('click', () => { if (wasAudible()) mute(true); else { mute(false); if (!player.playing) player.toggle(); } });
}
$$('a,button').forEach((b) => fine && b.addEventListener('pointerenter', () => sound('hover')));

/* ---------- floors ---------- */
const FL: Record<string, Floor> = {
  dawn: [['#ff4a12', '#ff8a1c', '#ffe0ae', '#2f9df2'], 1], ink: [['#0b0c0d', '#14110e', '#2c1407', '#b8390c'], 0.85], sky: [['#74caff', '#a5e0ff', '#eaf8ff', '#2596ee'], 1], amber: [['#ffb929', '#ffcb52', '#fff0c4', '#ff9612'], 1],
  alu: [['#d9dee2', '#eef1f3', '#c6cdd3', '#ffffff'], 0.9], tang: [['#ff4c14', '#ff6822', '#ff8b38', '#f23a06'], 1], night: [['#090c0f', '#0d1a25', '#10405f', '#2596ee'], 0.9],
};
const SLAPS = ['tang', 'amber', 'sky', 'alu'];
let slapAt = 0;
const floorOf = (i: number, p: number) => ['dawn', 'ink', 'sky', p < 0.5 ? 'amber' : 'alu', 'alu', SLAPS[slapAt], 'amber', 'tang', 'sky', 'night', 'dawn'][i];
const DARK = new Set(['ink', 'night', 'tang']); // white type on these

/* ---------- the download, straight to the newest file ---------- */
fetch('https://api.github.com/repos/RaksaOC/Tactile/releases/latest').then((r) => (r.ok ? r.json() : null)).then((j) => { const f = j?.assets?.find((a: { name: string }) => a.name.endsWith('.dmg')); if (f) { $$<HTMLAnchorElement>('[data-dl],#dl-go').forEach((a) => (a.href = f.browser_download_url)); $('#ver').textContent = `${j.tag_name.replace('v', 'Version ')}, macOS 14+, Apple silicon`; } }).catch(() => {});

/* ---------- pieces of the page ---------- */
const eq = $('#eq'); for (let i = 0; i < 26; i++) eq.append(document.createElement('i')); const bars = $$('i', eq);
$('#rings').innerHTML = [['56', '#6cc4ff'], ['45', '#ffe7c4'], ['63', '#ff5a1f']].map(([v, c]) => `<svg viewBox="0 0 100 100"><circle cx="50" cy="50" r="42" stroke="#1d1f21"/><circle class="v" cx="50" cy="50" r="42" stroke="${c}" pathLength="100" stroke-dasharray="0 100" data-v="${v}" transform="rotate(-90 50 50)"/><text x="50" y="61">${v}</text></svg>`).join('');
$$('.c-photo').forEach((c, i) => i && (c.style.filter = 'hue-rotate(150deg) saturate(.8)'));
const dock = $('#dock'); dock.innerHTML = TOOLS.map(([n, , c, d]) => `<button type="button" style="--b:${c}" aria-label="${n}"><svg viewBox="0 0 24 24"><path d="${d}"/></svg></button>`).join(''); const tiles = $$('button', dock);

let stage!: Stage; try { stage = new Stage($('#stage')); } catch (e) { console.warn(e); document.documentElement.classList.add('nogl'); }
if (stage) run(); else window.__open?.();

function run() {
  let VW = document.documentElement.clientWidth, VH = innerHeight;
  /* ---------- the MacBook ---------- */
  const m = materials(), scr = new Screen(2048, 1331), heroS = new Screen(1408, 915), icon = Object.assign(new Image(), { src: '/assets/mark.svg' }), mac = macbook(m, scr.mat), U = mac.userData as MacParts; mac.position.set(0, -7, 2);
  const turn = new THREE.Group(), rig = new THREE.Group(); turn.add(mac); rig.add(turn); stage.scene.add(rig);
  const black = new THREE.Color('#0a0a0c'), hotKey = new THREE.Color('#ff9a52'), optI = U.caps.map((c, i) => (c.lg.word === 'option' ? i : -1)).filter((i) => i >= 0).pop()!, spaceI = U.caps.findIndex((c) => c.w > 8);
  U.caps.forEach((_, i) => U.keys.setColorAt(i, black));
  m.mirror.envMap = stage.scene.environment; m.mirror.envMapIntensity = 0.85;
  const under = new THREE.Group(); { let x = 0; const K = 3.1; for (const ch of 'TACTILE') { const g = new THREE.Mesh(flatGeo(ch), m.cut); g.position.x = x; x += adv(ch) - 0.02; under.add(g); } under.scale.setScalar(K); under.rotation.x = Math.PI / 2; under.position.set((-x * K) / 2, -0.004, -K * 0.34); mac.add(under); }
  const DEEP = ['#0a2a48', '#1b7fd6', '#a9e0ff', '#ff7a2a'];
  // the display that stays on when the lid is shut: aluminium, black glass, a stand, its light on the desk
  const mon = new THREE.Group(), monS = new Screen(2880, 1620), MW = 58, MH = 32.6, slabOf = (w: number, h: number, d: number, r2: number, mat: THREE.MeshPhysicalMaterial, x: number, y: number, z: number) => { const b = new THREE.Mesh(new RoundedBoxGeometry(w, h, d, 6, r2), mat); b.position.set(x, y, z); mon.add(b); return b; };
  const monAlu = m.alu.clone(); monAlu.envMap = stage.scene.environment; monAlu.envMapIntensity = 0.42; slabOf(MW + 2.2, MH + 2.2, 2.4, 1.1, monAlu, 0, 0, -1.2); const glassM = m.glass.clone(); glassM.envMap = stage.scene.environment; glassM.envMapIntensity = 0.5; slabOf(MW + 1.8, MH + 1.8, 0.3, 0.14, glassM, 0, 0, 0.02);
  const face = new THREE.Mesh(new THREE.PlaneGeometry(MW, MH), monS.mat); face.position.z = 0.19; const sc = document.createElement('canvas'); sc.width = 256; sc.height = 144; { const c = sc.getContext('2d'), g = c!.createLinearGradient(40, 0, 200, 144); g.addColorStop(0, 'rgba(255,255,255,.55)'); g.addColorStop(0.42, 'rgba(255,255,255,.22)'); g.addColorStop(0.425, 'rgba(255,255,255,0)'); c!.fillStyle = g; c!.fillRect(0, 0, 256, 144); }
  const sheen = new THREE.Mesh(new THREE.PlaneGeometry(MW, MH), new THREE.MeshBasicMaterial({ map: new THREE.CanvasTexture(sc), transparent: true, opacity: 0.045, blending: THREE.AdditiveBlending, depthWrite: false })); sheen.position.z = 0.21; mon.add(face, sheen);
  const FOOT = -MH / 2 - 11; slabOf(13, 15, 0.9, 0.4, monAlu, 0, FOOT + 7.3, -3.4); slabOf(22, 0.7, 17, 0.34, monAlu, 0, FOOT, 1.5);
  const fade = document.createElement('canvas'); fade.width = 4; fade.height = 128; { const c = fade.getContext('2d'), g = c!.createLinearGradient(0, 0, 0, 128); g.addColorStop(0, '#000'); g.addColorStop(0.45, '#000'); g.addColorStop(1, '#8a8a8a'); c!.fillStyle = g; c!.fillRect(0, 0, 4, 128); }
  const refl = new THREE.Mesh(new THREE.PlaneGeometry(MW, MH), new THREE.MeshBasicMaterial({ map: monS.tex, alphaMap: new THREE.CanvasTexture(fade), transparent: true, opacity: 0.55, depthWrite: false, side: THREE.DoubleSide })); refl.scale.y = -1; refl.position.set(0, 2 * FOOT + 0.6, 0.1); mon.add(refl);
  const halo = document.createElement('canvas'); halo.width = halo.height = 256; { const c = halo.getContext('2d'), g = c!.createRadialGradient(128, 128, 30, 128, 128, 128); g.addColorStop(0, 'rgba(255,140,50,.75)'); g.addColorStop(0.5, 'rgba(255,90,31,.24)'); g.addColorStop(1, 'rgba(255,90,31,0)'); c!.fillStyle = g; c!.fillRect(0, 0, 256, 256); }
  const glow = new THREE.Mesh(new THREE.PlaneGeometry(150, 96), new THREE.MeshBasicMaterial({ map: new THREE.CanvasTexture(halo), transparent: true, blending: THREE.AdditiveBlending, depthWrite: false })); glow.position.z = -9; mon.add(glow);
  const spill = new THREE.PointLight(0xffa050, 0, 0, 1.6); spill.position.set(0, 4, 26); mon.add(spill); stage.scene.add(mon);
  const drawMon = () => monS.draw('m' + document.fonts.status, (x, W, H) => { monS.wall(); monS.bar(x, W, 'Tactile'); x.fillStyle = INK; x.textAlign = 'center'; x.textBaseline = 'middle'; x.font = '900 500px Archivo'; x.letterSpacing = '-20px'; x.fillText('STILL ON.', W / 2, H / 2 + 10, W * 0.9); x.letterSpacing = '0px';
    const c = ['#ff5a1f', '#0b0c0d', '#ffb020', '#2a9df0', '#ffe7c4', '#7d868d', '#e8321c'], d = 92, k = c.length * (d + 16) + 16, X = W / 2 - k / 2, Y = H - 146; x.beginPath(); x.roundRect(X, Y, k, 122, 36); x.fillStyle = 'rgba(255,255,255,.34)'; x.fill(); x.lineWidth = 2.5; x.strokeStyle = 'rgba(255,255,255,.7)'; x.stroke(); c.forEach((q, i) => { x.beginPath(); x.roundRect(X + 16 + i * (d + 16), Y + 15, d, d, 24); const g = x.createLinearGradient(0, Y, 0, Y + d); g.addColorStop(0, q); g.addColorStop(1, q); x.fillStyle = g; x.fill(); x.strokeStyle = 'rgba(255,255,255,.35)'; x.stroke(); }); });

  // the shut Mac stands in a dock beside that display, on a cable that lights it
  const TH = MAC.T + 0.5, YAW = -1.02, dockG = new THREE.Group(); mon.add(dockG);
  const dockBox = (w: number, h: number, d: number, r2: number, x: number, y: number, z: number) => { const b = new THREE.Mesh(new RoundedBoxGeometry(w, h, d, 5, r2), monAlu); b.position.set(x, y, z); dockG.add(b); }; dockBox(17, 0.8, 10, 0.38, 0, 0.4, 0); for (const s of [-1, 1]) dockBox(14, 5, 1.1, 0.5, 0, 3, s * (TH / 2 + 0.62));
  const seat = new THREE.Object3D(); seat.position.set(0, 1 + MAC.D / 2, -TH / 2); seat.quaternion.setFromEuler(new THREE.Euler(PI2, 0, 0)).multiply(new THREE.Quaternion().setFromEuler(new THREE.Euler(0, Math.PI, 0))); dockG.add(seat);
  const kept = mac.userData; mac.userData = {}; const dmac = mac.clone(); mac.userData = kept; dmac.visible = false; dmac.children[mac.children.indexOf(U.lid)].rotation.x = PI2; stage.scene.add(dmac); // the same Mac again, so that it can stay with the display while the next one comes in
  const plug = new THREE.Mesh(new RoundedBoxGeometry(2.2, 0.75, 1.25, 4, 0.3), new THREE.MeshStandardMaterial({ color: '#f4f4f2', roughness: 0.5 })); plug.position.set(-MAC.W / 2 - 1.1, MAC.T * 0.5, -6.4); seat.add(plug);
  const pulse = document.createElement('canvas'); pulse.width = 256; pulse.height = 1; { const c = pulse.getContext('2d'), g = c!.createLinearGradient(0, 0, 256, 0); g.addColorStop(0, '#c23a0c'); g.addColorStop(0.62, '#ff5a1f'); g.addColorStop(0.86, '#ffe7c4'); g.addColorStop(0.92, '#ff8a3a'); g.addColorStop(1, '#c23a0c'); c!.fillStyle = g; c!.fillRect(0, 0, 256, 1); }
  const pulseT = new THREE.CanvasTexture(pulse); pulseT.wrapS = THREE.RepeatWrapping; pulseT.colorSpace = THREE.SRGBColorSpace; pulseT.repeat.x = 2; const cable = new THREE.Mesh(new THREE.BufferGeometry(), new THREE.MeshBasicMaterial({ map: pulseT })); mon.add(cable); let laid: boolean | null = null;
  const layDock = (small: boolean) => { if (laid === small) return; laid = small; dockG.position.set(small ? 19 : 42, FOOT - 0.35, small ? 17 : 5); dockG.rotation.y = YAW; dockG.updateMatrix(); seat.updateMatrix();
    const at0 = (x: number) => new THREE.Vector3(x, MAC.T * 0.5, -6.4).applyMatrix4(seat.matrix).applyMatrix4(dockG.matrix), a = at0(-MAC.W / 2 - 2), b = at0(-MAC.W / 2 - 4), y = FOOT + 0.05, z = dockG.position.z, V = (...p: number[]) => new THREE.Vector3(...p);
    cable.geometry.dispose(); cable.geometry = new THREE.TubeGeometry(new THREE.CatmullRomCurve3([a, b, V(b.x - 0.6, y + 0.9, b.z + 1.6), V(b.x - 6, y, b.z + 1.5), V(dockG.position.x - 9, y, z + 12), V(dockG.position.x - 22, y, z + 7), ...(small ? [V(-14, y, 15), V(-15, y, -3), V(-9.5, y, -10.5), V(-5, y + 4, -11), V(-4, FOOT + 12, -7.5), V(-4, -8, -4)] : [V(16, y, 3), V(14.5, y, -5.5), V(9.5, y, -10.5), V(5, y + 4, -11), V(4, FOOT + 12, -7.5), V(4, -8, -4)])], false, 'centripetal'), 220, 0.36, 10); };

  // the trackpad lights up from inside: the pad's buttons in its surface, the light running over the metal and the keys around it
  const holo = new THREE.Group(), HU = { t: { value: 0 }, k: { value: 0 }, f: { value: new THREE.Vector2(0.5, 0.5) }, tap: { value: 0 } }, padS = new Screen(1200, 680), RIMG = 11; holo.visible = false; holo.position.set(0, U.padY, U.padZ); mac.add(holo);
  const HV = 'varying vec2 u;void main(){u=uv;gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.);}', BOX = 'float box(vec2 p,vec2 b,float r){vec2 q=abs(p)-b+r;return min(max(q.x,q.y),0.)+length(max(q,0.))-r;}', lit = (w: number | undefined, h: number | undefined, y: number, uniforms: { map?: { value: THREE.CanvasTexture } }, frag: string, blending: THREE.Blending) => { const q = new THREE.Mesh(new THREE.PlaneGeometry(w, h), new THREE.ShaderMaterial({ uniforms: { ...HU, ...uniforms }, vertexShader: HV, fragmentShader: `varying vec2 u;uniform float t,k,tap;uniform vec2 f;${BOX}${frag}`, transparent: true, depthWrite: false, blending })); q.rotation.x = -PI2; q.position.y = y; holo.add(q); return q; };
  lit(U.padW, U.padD, 0.012, { map: { value: padS.tex } }, `uniform sampler2D map;void main(){vec2 p=(u-.5)*vec2(15.,8.5),d=p-(f-.5)*vec2(15.,8.5);float r=length(d),e=r-tap*13.,w=exp(-e*e*1.4)*(1.-tap)*step(.001,tap);
    vec3 c=texture2D(map,u-normalize(d+1e-4)*w*.012).rgb;c*=1.+.03*sin(t*1.7);c+=vec3(1.,.8,.56)*(exp(-r*r*.42)*.2+w*.3);float a=(1.-smoothstep(-.03,.03,box(p,vec2(7.5,4.25),.55)))*smoothstep(0.,2.2,k*20.-r);gl_FragColor=vec4(c,a*.66);}`, THREE.NormalBlending).renderOrder = 4;
  lit(U.padW + RIMG * 2, U.padD + RIMG * 2, 0.02, {}, `void main(){vec2 p=(u-.5)*vec2(${(15 + RIMG * 2).toFixed(1)},${(8.5 + RIMG * 2).toFixed(1)});float d=box(p,vec2(7.5,4.25),.55),o=max(d,0.),fin=smoothstep(${RIMG.toFixed(1)},${(RIMG * 0.4).toFixed(1)},o);vec2 q=p-(f-.5)*vec2(15.,8.5);
    float g=(exp(-o*.62)*.62+exp(-o*2.6)*.7)*fin*step(0.,d+.02)*(.94+.06*sin(t*1.7))*(.75+.7*exp(-dot(q,q)*.03));gl_FragColor=vec4(mix(vec3(1.,.55,.16),vec3(1.,.24,.05),clamp(o/6.,0.,1.))*g*k*.3,1.);}`, THREE.AdditiveBlending).renderOrder = 5;
  const demo: PadState = { act: 0, hot: 1, tapped: -1, edge: null, vol: 0.4, light: 0.8, seek: 0.3, song: 'Dawn', trail: [], x: 0.5, y: 0.3 } as Omit<PadState, 'done'> as PadState;
  const holoWas: { k?: number; hit?: boolean } = {};
  function hologram(t: number, dt: number) {
    const own = sec === 9 && t < 19 && TOOLS[tool]?.[0] === 'TOUCH', want = ease(span(t, 1.55, 1.95)) * (1 - ease(span(t, 3.0, 3.3))); holoWas.k = mix(holoWas.k || 0, own ? 1 : 0, Math.min(1, dt * 6)); const inFilm = t < 1.3 || t > 19.4, fp = inFilm ? filmPad(ft) : null, fk = fp ? clamp(fp.k!) * (t < 1.3 ? 1 - span(t, 1.1, 1.3) : span(t, 19.4, 19.55)) : 0;
    const k = Math.max(want, t > 16 ? holoWas.k : 0, fk), s = fp && fk > 0.004 ? fp : t > 16 ? demo : pad; // the film's pad lights the trackpad too
    holo.visible = k > 0.004; if (!holo.visible) return;
    if (own) { demo.hot = [1, 5, 0, 3][((now - toolT) / 0.9 | 0) % 4]; const [a, b] = cellMid(demo.hot), z = Math.min(1, dt * 8); demo.x = mix(demo.x, a, z); demo.y = mix(demo.y, b, z); }
    glowPad(padS, s); HU.t.value = now; HU.k.value = k; HU.f.value.set(s.x, 1 - s.y); if (s.tapped >= 0 && !holoWas.hit) HU.tap.value = 0.01; holoWas.hit = s.tapped >= 0; if (HU.tap.value > 0) { HU.tap.value += dt * 1.7; if (HU.tap.value >= 1) HU.tap.value = 0; }
  }

  /* ---------- where the Mac is, all the way down ---------- */
  // t: a section is 2 long: its own scroll, then the way to the next. [t, x, y, size, rx, ry, rz, lid]
  const tall = () => stage.asp < 0.8;
  const PI = Math.PI, POSES = [
    [0, 0, 0.075, 0.47, 0.30, -0.44, 0.03, 112], [0.55, 0, 0.05, 0.56, 0.5, 0.1, 0, 112], [1, 0, -0.06, 0.52, 0.8, 0.03, 0, 116], [1.9, 0, -0.145, 0.415, 0.74, 0.05, 0, 117], [3, 0, -0.155, 0.42, 0.74, -0.05, 0, 117], [3.75, 0.05, -1.25, 0.55, 0.3, 0.5, 0.3, 100],
    [6.9, 0, -1.2, 0.5, 0.16, PI + 0.5, 0, 118], [7.35, 0, -0.2, 0.46, 0.16, PI - 0.1, 0, 118], [7.98, 0, -0.2, 0.45, 0.24, -0.3, 0, 118], [8.42, 0, -0.2, 0.5, 0.3, -0.12, 0, 0], [9.5, 0, -0.2, 0.5, 0.3, -0.12, 0, 0],
    [9.52, 0, -1.15, 0.5, -1.9, -0.5, -0.2, 112], [10.05, 0, -0.17, 0.42, 0.5, -0.5, -0.06, 112], [11, 0, -0.17, 0.42, 0.5, -0.25, 0.03, 112], [11.9, 0, -0.15, 0.56, 0.36, 0.07, 0, 110], [13, 0, -0.15, 0.56, 0.36, -0.07, 0, 110], [13.7, 0, -1.4, 0.55, 0.5, -0.35, -0.1, 110],
    [15.3, 0, -1.25, 0.5, 0.3, 0.5, 0, 108], [15.92, 0, -0.145, 0.45, 0.2, 0.1, 0, 108], [16.56, 0, -0.145, 0.45, 0.2, -0.05, 0, 108], [16.72, 0, -1.3, 0.5, 0.4, -0.4, 0, 108],
    [17, 0, -1.25, 0.5, 0.3, -0.6, 0, 105], [17.9, 0, -0.115, 0.43, 0.17, -0.16, 0, 105], [19, 0, -0.115, 0.43, 0.17, 0.12, 0, 105], [19.92, 0, -0.055, 0.585, 0.17, 0.12, 0, 105], [20.5, 0, -0.055, 0.6, 0.17, -0.10, 0, 105], [20.9, 0, -0.06, 0.41, 0.24, 0.02, 0, 107], [21.01, 0, -0.06, 0.41, 0.24, 0, 0, 107],
  ];
  // slopes that never overshoot (Fritsch and Carlson): the Mac glides through a key instead of stopping at it
  const JUMP = [6.9, 9.52, 15.3, 17], SL = POSES.map((k, i) => k.map((v, j) => { const a = POSES[i - 1], b = POSES[i + 1]; if (!j || !a || !b || JUMP.includes(k[0]) || JUMP.includes(b[0])) return 0; const h0 = k[0] - a[0], h1 = b[0] - k[0], d0 = (v - a[j]) / h0, d1 = (b[j] - v) / h1; return d0 * d1 <= 0 ? 0 : (3 * (h0 + h1)) / ((2 * h1 + h0) / d0 + (h1 + 2 * h0) / d1); }));
  const zoomOf = (t: number) => ease(span(t, 16.05, 16.2)) * (1 - ease(span(t, 16.52, 16.62))); // how far into the menu bar we are
  const pose = (t: number) => { let i = POSES.findIndex((k) => k[0] > t); if (i < 0) return POSES.at(-1); if (i === 0) i = 1; const a = POSES[i - 1], b = POSES[i], h = b[0] - a[0], x = clamp((t - a[0]) / h), x2 = x * x, x3 = x2 * x; return a.map((v, j) => (2 * x3 - 3 * x2 + 1) * v + (x3 - 2 * x2 + x) * h * SL[i - 1][j] + (3 * x2 - 2 * x3) * b[j] + (x3 - x2) * h * SL[i][j]); };

  /* ---------- words ---------- */
  const W = (from: number, to: number, sec: number, text: string, o: WordPlace, color: string, mode: WordEntrance, step: number, swap?: 'in' | 'out'): PageWord<Word> => ({ from, to, sec, text, o, color, mode, step, swap, w: new Word(stage, color) });
  const words = [
    W(1.7, 2.6, 1, 'TAP', { w: 0.9, h: 0.44, y: 0.2 }, CREAM, 'squash', 0.07, 'out'), W(2.6, 4, 1, 'DRAW', { w: 0.98, h: 0.44, y: 0.2 }, CREAM, 'fromRight', 0.03, 'in'),
    W(3.62, 6, 2, 'SNAP', { w: 0.98, h: 0.82 }, INK, 'slam', 0.05), W(7.55, 8.6, 4, '118°', { w: 0.96, h: 0.5, y: 0.18 }, INK, 'rise', 0.05), W(9.72, 12, 5, 'SLAP', { w: 0.98, h: 0.5, y: 0.2 }, INK, 'drop', 0.06),
    W(11.62, 12.5, 6, 'COPY', { w: 0.98, h: 0.4, y: 0.23 }, INK, 'rise', 0.05, 'out'), W(12.5, 14, 6, 'PASTE', { w: 0.98, h: 0.4, y: 0.23 }, INK, 'fromRight', 0.03, 'in'), W(17.6, 20, 9, TOOLS[0][0], { w: 0.62, h: 0.105, y: 0.385 }, CREAM, 'squash', 0.03), W(20.66, 99, 10, 'FREE', { w: 0.98, h: 0.5, y: 0.2 }, INK, 'drop', 0.07),
    W(13.6, 16, 7, '240GB', { w: 0.94, h: 0.42, y: 0.2 }, CREAM, 'drop', 0.05), W(15.62, 16.13, 8, 'MENU', { w: 0.98, h: 0.44, y: 0.2 }, INK, 'rise', 0.05), W(16.64, 18, 8, 'WIDGETS', { w: 0.97, h: 0.3, y: -0.012 }, INK, 'squash', 0.03),
  ];
  const snapW = words[2], lidW = words[3], slapW = words[4], toolW = words[7], gigW = words[9];

  /* ---------- pointer ---------- */
  const ptr: { x: number; y: number; in: boolean; over: EventTarget | null } = { x: VW / 2, y: VH * 0.42, in: false, over: null }, drop = { x: VW / 2, y: -80, vx: 0, vy: 0, r: 0 }, spin = { yaw: 0, pitch: 0, v: 0, on: false, px: 0, py: 0, moved: 0 }, ray = new THREE.Raycaster(), ndc = new THREE.Vector2();
  addEventListener('pointermove', (e) => { if ($<HTMLDialogElement>('#dlg').open) return; ptr.x = e.clientX; ptr.y = e.clientY; ptr.in = true; ptr.over = e.target; if (spin.on) { const dx = e.clientX - spin.px, dy = e.clientY - spin.py; spin.px = e.clientX; spin.py = e.clientY; spin.moved += Math.abs(dx) + Math.abs(dy); spin.yaw += dx * 0.0065; spin.v = dx * 0.0065; spin.pitch = clamp(spin.pitch + dy * 0.0055, -2.3, 1.1); } }, { passive: true });
  document.addEventListener('pointerleave', () => (ptr.in = false));
  const unit = () => ({ x: ptr.x / VW - 0.5, y: (0.5 - ptr.y / VH) / stage.asp });
  const aim = (o: THREE.Object3D) => { ndc.set((ptr.x / VW) * 2 - 1, 1 - (ptr.y / VH) * 2); ray.setFromCamera(ndc, stage.cam); return ray.intersectObject(o, true)[0]; };

  /* ---------- touch: a scripted finger, until yours is on the pad ---------- */
  const pad: PadState = { act: 0, hot: -1, tapped: -1, vol: 0.4, light: 1, seek: 0.3, song: 'Dawn', edge: null, trail: [], done: false, x: 0.5, y: 0.5, flash: 0 }; let mine = 0, fx = 0.5, fy = 0.5, tapT = 0; const TAPS = [1, 5, 0];
  // the four edges in turn: [edge, from, to]. Each is ridden there and part of the way back
  const RIDE: [string, number, number][] = [['right', 0.62, 0.2], ['top', 0.36, 0.68], ['left', 0.3, 0.68], ['bottom', 0.3, 0.72]], SONGS = ['Dawn', 'Clear Glass', 'Slow Orbit']; let song = 0, sweep: number | null = null;
  const onEdge = (id: string, k: number) => (id === 'left' || id === 'right' ? [EDGES[id][1], k] : [k, EDGES[id][2]]);
  const doTap = () => { if (pad.hot < 0) return; pad.tapped = pad.hot; tapT = 0.16; sound('snap'); const w = words[0].w; w.letters.forEach((l) => l.v && (l.v.sy -= 7)); };
  const SWP = 0.16; // the part of the drawing that is the swipe before it
  const touchWas: { last?: number; free?: boolean } = {};
  function touch(p: number, dt: number, now: number) {
    const act = p < 0.6 ? 0 : 1, q = act === 0 ? p / 0.6 : (p - 0.6) / 0.4;
    const hit = ptr.in && fine ? aim(U.pad) : null; if (hit) mine = 1.2; else mine -= dt; let x, y;
    if (hit) { const l = U.pad.worldToLocal(hit.point.clone()); x = clamp(l.x / U.padW + 0.5); y = clamp(0.5 - l.y / U.padD); }
    else if (act === 0 && q < 0.36) { const s = clamp((q / 0.36) * 1.1 - 0.02) * TAPS.length, i = Math.min(TAPS.length - 1, s | 0), k = inOut(clamp((s - i) * 2.1)), a = TAPS[Math.max(0, i - 1)], b = TAPS[i], c = cellMid; x = mix(c(a)[0], c(b)[0], k); y = mix(c(a)[1], c(b)[1], k); if (s - i > 0.62 && touchWas.last !== i) { touchWas.last = i; pad.hot = b; doTap(); } if (s - i < 0.4 && touchWas.last === i) touchWas.last = -1; }
    else if (act === 0) { const e = clamp((q - 0.36) / 0.64, 0, 0.9999) * 4, i = e | 0, f = e - i, [id, a, b] = RIDE[i], prev = i ? onEdge(RIDE[i - 1][0], RIDE[i - 1][2]) : cellMid(0), go = inOut(clamp(f / 0.3)), at0 = onEdge(id, a), on = onEdge(id, mix(a, b, inOut(clamp((f - 0.3) / 0.6)))); x = f < 0.3 ? mix(prev[0], at0[0], go) : on[0]; y = f < 0.3 ? mix(prev[1], at0[1], go) : on[1]; }
    else if (q < SWP) { x = mix(0.88, 0.12, inOut(q / SWP)); y = 0.5; }
    else { const k = clamp(((q - SWP) / (1 - SWP)) * 1.35), a = -PI / 2 - k * PI * 2.04; x = 0.5 + 0.23 * Math.cos(a); y = 0.5 + 0.36 * Math.sin(a); }
    const f = hit ? 1 : Math.min(1, dt * 16); fx = mix(fx, x, f); fy = mix(fy, y, f); pad.x = fx; pad.y = fy;
    if (act !== pad.act) { pad.act = act; pad.trail = []; pad.done = false; }
    if (act === 0) { const e = edgeAt(fx, fy), h = e ? -1 : cellAt(fx, fy); if (h !== pad.hot || e !== pad.edge) { pad.hot = h; pad.edge = e; sweep = fx; sound('tick'); } } if ((tapT -= dt) < 0) pad.tapped = -1;
    if (pad.edge && act === 0) { const run = (c: number, p: number) => clamp((c - p) / (1 - 2 * p)), set = (k: 'vol' | 'light' | 'seek', v: number, n: number) => { if (((v * n) | 0) !== ((pad[k] * n) | 0)) sound('tick'); pad[k] = v; };
      if (pad.edge === 'right') set('vol', 1 - run(fy, PY), 20); else if (pad.edge === 'left') set('light', 0.12 + 0.88 * (1 - run(fy, PY)), 20); else if (pad.edge === 'bottom') set('seek', run(fx, PX), 26);
      else if (Math.abs(fx - sweep!) > 0.2) { song = (song + (fx > sweep! ? 1 : SONGS.length - 1)) % SONGS.length; pad.song = SONGS[song]; sweep = fx; sound('pop'); } }
    if (pad.edge !== 'left') pad.light += (1 - pad.light) * Math.min(1, dt * 3); // the screen comes back once the finger leaves
    if (act === 1) { if (hit) { if (!touchWas.free) { pad.trail = []; touchWas.free = true; pad.done = false; } const l = pad.trail.at(-1); if (!l || Math.hypot(l[0] - fx, l[1] - fy) > 0.012) pad.trail.push([fx, fy]); if (pad.trail.length > 150) pad.trail.shift(); const s = pad.trail; if (s.length > 34 && !pad.done && Math.hypot(s[0][0] - fx, s[0][1] - fy) < 0.12) { pad.done = true; pad.flash = 1; sound('shutter'); } }
      else if (q < SWP) { const e = inOut(q / SWP), a = mix(0.88, 0.12, e), b = mix(0.88, 0.12, clamp(e * 1.7 - 0.7)); pad.trail = []; for (let i = 0; i <= 20; i++) pad.trail.push([mix(b, a, i / 20), 0.5]); pad.done = false; }
      else { touchWas.free = false; const n = Math.round(clamp(((q - SWP) / (1 - SWP)) * 1.35) * 90); pad.trail = []; for (let i = 0; i <= n; i++) { const a = -Math.PI / 2 - (i / 90) * Math.PI * 2.04; pad.trail.push([0.5 + 0.23 * Math.cos(a), 0.5 + 0.36 * Math.sin(a)]); } const d = n >= 88; if (d && !pad.done) { pad.flash = 1; sound('shutter'); } pad.done = d; } }
    pad.flash = Math.max(0, pad.flash! - dt * 2.4); if (pad.flash > 0) scr.key = null; padScreen(scr, pad);
    $('#touch-l').textContent = act ? (q < SWP && !hit ? 'Swipe.' : 'Circle it. Captured.') : pad.edge ? 'Ride every edge.' : 'Hold. Touch.';
  }

  /* ---------- snap ---------- */
  const wins = $$('.win').map((el, i) => ({ el, s: [0, 0, 100, 100], v: [0, 0, 0, 0], i } as { el: HTMLElement; s: number[]; v: number[]; i: number; init?: number })), LAY = [
    { z: [[0.05, 0.12, 0.42, 0.5], [0.5, 0.2, 0.36, 0.6], [0.16, 0.5, 0.36, 0.4], [0.62, 0.1, 0.33, 0.42]], k: '' },
    { z: [[0, 0, 0.5, 1], [0.5, 0, 0.5, 1], [-0.6, 0.2, 0.5, 0.6], [1.1, 0.2, 0.5, 0.6]], k: '⌃⌥←' },
    { z: [[0, 0, 0.6667, 1], [0.6667, 0, 0.3333, 1], [-0.6, 0.2, 0.5, 0.6], [1.1, 0.2, 0.5, 0.6]], k: '⌃⌥E' },
    { z: [[0, 0, 0.5, 0.5], [0.5, 0, 0.5, 0.5], [0, 0.5, 0.5, 0.5], [0.5, 0.5, 0.5, 0.5]], k: '⌃⌥U' },
    { z: [[0, 0, 0.5, 1], [0.5, 0, 0.5, 0.5], [-0.6, 0.6, 0.5, 0.5], [0.5, 0.5, 0.5, 0.5]], k: '⌃⌥Z' },
  ]; let lay = -1;
  let force: { n: number; y: number } | null = null; const NAMES = ['Floating', 'Halves', 'Two thirds', 'Quarters', 'Main and stack'];
  function snap(p: number, t: number, dt: number) {
    let s = t < 4 ? ease(span(t, 3.35, 3.98)) : 1 + p * 3; if (force) { if (Math.abs(scrollY - force.y) > VH * 0.12) force = null; else s = force.n; }
    const a = Math.min(4, s | 0), k0 = s < 1 ? s : ease(span(s - a, 0.22, 0.78)), n = Math.min(4, k0 > 0.55 ? a + 1 : a), A = LAY[a], B = LAY[Math.min(4, a + 1)];
    if (n !== lay) { const was = lay; lay = n; $('#snap-keys').innerHTML = [...LAY[n].k].map((c) => `<kbd>${c}</kbd>`).join(''); if (was >= 0 && n) { sound('snap'); snapW.w.letters.forEach((l) => { l.v!.sy -= 4; }); } }
    const g = Math.max(8, VW * 0.009), top = 78, bot = 92, aw = VW - g * 2, ah = $('#snap-pin').clientHeight - top - bot, por = stage.asp < 0.8, turn = (z: number[], i: number) => (por && i && i !== 3 ? [z[1], z[0], z[3], z[2]] : z), loose = clamp(1 - s);
    wins.forEach((w, i) => { const za = turn(A.z[i], a), zb = turn(B.z[i], a + 1), [x, y, W1, H1] = za.map((v, j) => mix(v, zb[j], k0)), to = [g + x * aw + g / 2 + loose * Math.sin(now * 0.7 + i * 2) * 14, top + y * ah + g / 2 + loose * Math.cos(now * 0.6 + i) * 12, W1 * aw - g, H1 * ah - g];
      if (!w.init) { w.s = [...to]; w.init = 1; } to.forEach((v, j) => { w.v[j] += ((v - w.s[j]) * 300 - w.v[j] * 27) * dt; w.s[j] += w.v[j] * dt; }); const [sx, sy, sw, sh] = w.s; w.el.style.transform = `translate(${sx.toFixed(1)}px,${sy.toFixed(1)}px)`; w.el.style.width = Math.max(20, sw).toFixed(1) + 'px'; w.el.style.height = Math.max(20, sh).toFixed(1) + 'px'; });
  }

  /* ---------- the notch ---------- */
  const CH = [['hero', 'Start'], ['touch', 'Touch'], ['snap', 'Snap'], ['shut', 'Shut'], ['slap', 'Slap'], ['copy', 'Copy'], ['clean', 'Clean'], ['widgets', 'Widgets'], ['all', 'All 24'], ['end', 'Get it']];
  const nt = $('#notch'), nx = { w: 230, h: 36, vw: 0, vh: 0 }, nMin = $('#n-min'); let nAct = -1, fps = 60, angNow = 112; const nfs = $$('.nf');
  const ui = notchUI({ chapters: CH, mirror: () => big < 0.02, live: () => [['Lid angle', Math.round(angNow) + '°', angNow / 180], ['Scroll', Math.round((scrollY / Math.max(1, document.documentElement.scrollHeight - VH)) * 100) + '%', scrollY / Math.max(1, document.documentElement.scrollHeight - VH)], ['Frames', Math.round(fps) + ' / s', clamp(fps / 120)], ['Volume', Math.round(pad.vol * 100) + '%', pad.vol]] });
  const setMenu = (o: boolean) => ui.set(o); let shutT = 0;
  nMin.addEventListener('click', () => setMenu(true)); if (fine) { nt.addEventListener('pointerenter', () => { clearTimeout(shutT); if (!big) setMenu(true); }); nt.addEventListener('pointerleave', () => { shutT = setTimeout(() => setMenu(false), 260); }); } document.addEventListener('pointerdown', (e) => { if (ui.open && !nt.contains(e.target as Node)) setMenu(false); }); addEventListener('keydown', (e) => e.key === 'Escape' && setMenu(false));
  let big = 0;
  function notch(t: number, p: number, dt: number) {
    const small = VW < 720, base = ui.busy ? (small ? 200 : 330) : small ? 170 : 230, sw = t < 6 ? ease(span(t, 5.3, 6)) : 1 - ease(span(p, 0.86, 0.99)); big = t > 5.3 && t < 7 ? sw : 0; if (big > 0.02 && ui.open) setMenu(false);
    const m2 = ui.open && big < 0.02, tw = big ? mix(base, VW * 1.02, Math.pow(big, 1.25)) : m2 ? Math.min(VW - 16, 640) : base, th = big ? mix(36, VH * 1.03, Math.pow(big, 1.8)) : m2 ? (small ? 276 : 212) : 36;
    if (big) { nx.w = tw; nx.h = th; nx.vw = nx.vh = 0; } else { const h = Math.min(dt, 0.02); nx.vw += ((tw - nx.w) * 260 - nx.vw * 21) * h; nx.w += nx.vw * h; nx.vh += ((th - nx.h) * 260 - nx.vh * 21) * h; nx.h += nx.vh * h; }
    nt.style.width = nx.w.toFixed(1) + 'px'; nt.style.height = Math.max(30, nx.h).toFixed(1) + 'px'; const r = big > 0.96 ? 0 : clamp(nx.h * 0.42, 14, 60); nt.style.borderRadius = `0 0 ${r}px ${r}px`; nMin.style.opacity = String(big > 0.08 || m2 ? 0 : 1);
    const a = big < 0.55 ? -1 : p < 0.3 ? 0 : p < 0.58 ? 1 : 2; if (a !== nAct) { nAct = a; nfs.forEach((n, i) => n.classList.toggle('on', i === a)); if (a === 0) sound('word'); if (a === 1) sound('plug'); if (a === 2) sound('pods'); }
    const lv = a === 0 ? levels(26) : null; if (a === 0) bars.forEach((b, i) => { const v = lv ? 0.1 + 0.95 * Math.min(1, lv[Math.abs(i - 12.5) * 1.5 | 0] * 1.05) : 0.12 + 0.88 * Math.pow(Math.abs(Math.sin(now * (1.7 + (i % 5) * 0.37) + i * 1.3) * Math.sin(now * 2.6 + i * 0.55)), 0.8) * (0.45 + 0.55 * Math.sin((i / 25) * Math.PI)); b.style.transform = `scaleY(${v.toFixed(3)})`; });
    if (a === 1) { const k = inOut(span(p, 0.3, 0.5)); $('#fill').style.transform = `scaleX(${k.toFixed(4)})`; const w = $('#watt'); w.textContent = Math.round(k * 140) + 'W'; w.style.setProperty('--k', (k * 100).toFixed(2) + '%'); }
    if (a === 2) { const k = inOut(span(p, 0.58, 0.76)); $$('.v', nt).forEach((c) => c.setAttribute('stroke-dasharray', `${(c.dataset.v as unknown as number) * k} 100`)); }
  }

  /* ---------- slap ---------- */
  const jolt = { y: 0, r: 0, vy: 0, vr: 0, cam: 0, f: 0, vf: 0, tf: 0 }; let ringT = -1, ringXY = [0.5, 0.45], shockT = -1, slaps = 0, auto = false;
  function slapIt(px: number, py: number) {
    if (ringT >= 0) slapAt = (slapAt + 1) % SLAPS.length; slaps++; ringT = 0; shockT = 0; ringXY = [px / VW, 1 - py / VH]; const n = FL[SLAPS[(slapAt + 1) % SLAPS.length]]; stage.floor('c', n[0], n[1]);
    slapW.w.kick(px / VW - 0.5, (0.5 - py / VH) / stage.asp, 1); jolt.vy -= 60; jolt.vr += (px < VW / 2 ? 1 : -1) * 5; jolt.cam = 1; if (slaps % 2) jolt.tf -= PI * 2; sound('smack'); $('#slap-l').textContent = ['Slap to pause.', 'Again.', 'Harder.', 'It likes it.', 'Music paused.', 'Still works.'][Math.min(slaps, 5)];
  }

  /* ---------- a day with it */
  let ft = 0, fd = 0, fl = -1; const endL = $('#end-l'), endC = $$('.end-c,.foot');
  function day(t: number, dt: number, ms: number) {
    const was = ft; if (calm) ft = 15.8; else if (t > 19.55 || t < 1.3) ft = (ft + dt) % LEN; else ft = 0; const loud = t > 19.55; // the same film at the start, without its sounds
    for (const [k, a] of Object.entries(FILM_AT)) if (loud && was < a && ft >= a) { sound({ drop: 'snap', fill: 'snap', copy: 'pop', open: 'pop', paste: 'paper', play: 'key', next: 'tick', bin1: 'paper', bin2: 'paper' }[k]!); }
    for (const [c, a, b] of FILM_KEYS) { if (was < a && ft >= a) { kset(CODES.indexOf(c), true); if (loud) sound('key'); } if ((was < b && ft >= b) || ft < was) kset(CODES.indexOf(c), false); }
    if (ms - fd > 24) { fd = ms; film(t < 1.3 ? heroS : scr, ft, DEEP, icon); }
    const k = span(t, 20.62, 20.86), n = LINES.findLastIndex(([a]) => ft >= a); if (n !== fl) { fl = n; endL.textContent = String(LINES[n][1]); } endL.style.opacity = String(t > 19.8 ? 1 - span(t, 20.5, 20.62) : 0); endC.forEach((e) => { e.style.opacity = String(k); e.style.visibility = k ? '' : 'hidden'; e.style.transform = `translateY(${(1 - ease(k)) * 60}px)`; });
  }

  /* ---------- clicks on the stage ---------- */
  let sec = 0, prog = 0, now = 0; const heroT = $$('.hero-line');
  const cv = $<HTMLCanvasElement>('#stage');
  cv.addEventListener('pointerdown', (e) => {
    const letter = sec === 0 ? stage.title.hit(unitAt(e)) : -1;
    if (letter >= 0 && stage.title.open < 0.3) { stage.title.tap(letter); sound('note', letter); return; }
    const ki = sec === 0 || sec === 1 || sec === 10 ? wellAt() : -1; if (ki >= 0) { held = CODES[ki]; keyDown(held, 'mac'); if (sec === 1) return; }
    if (sec === 5) { slapIt(e.clientX, e.clientY); return; }
    if (sec === 1 && aim(U.pad)) { if (pad.act === 0) doTap(); else { pad.trail = []; pad.done = false; } return; }
    if ((sec === 0 || sec === 10) && aim(mac)) { spin.on = true; spin.px = e.clientX; spin.py = e.clientY; cv.setPointerCapture(e.pointerId); cv.style.cursor = 'grabbing'; }
  });
  addEventListener('keydown', (e) => { if (e.code === 'Space' && sec === 5 && !/BUTTON|A|INPUT/.test(document.activeElement?.tagName!)) { e.preventDefault(); slapIt(VW * (0.3 + Math.random() * 0.4), VH * 0.5); } });
  const kp: KeyPress[] = U.caps.map(() => ({ v: 0, to: 0 })), black2 = new THREE.Color(), kset = (i: number, on: boolean) => { if (i >= 0) { kp[i].to = on ? 1 : 0; if (on) kp[i].v = Math.max(kp[i].v, 0.55); } };
  const SYM: Record<string, string> = { AltLeft: '⌥', AltRight: '⌥', MetaLeft: '⌘', MetaRight: '⌘', ShiftLeft: '⇧', ShiftRight: '⇧', ControlLeft: '⌃', ControlRight: '⌃', ArrowLeft: '←', ArrowRight: '→', ArrowUp: '↑', ArrowDown: '↓', Enter: '⏎', Backspace: '⌫', Tab: '⇥', Escape: 'esc', Space: 'space', CapsLock: '⇪', Minus: '-', Equal: '=', BracketLeft: '[', BracketRight: ']', Backslash: '\\', Semicolon: ';', Quote: "'", Comma: ',', Period: '.', Slash: '/', Backquote: '`' };
  const symOf = (c: string) => SYM[c] || c.replace(/^(Key|Digit|Numpad)/, ''), hud = $('#hud'), down = new Map();
  /** a key anywhere: on the Mac if it is there, on the page's own keys if they show it, or as a big key at the bottom */
  function keyDown(code: string, src: string) {
    if (down.has(code)) return; const i = CODES.indexOf(code), sy = symOf(code), els = $$('main kbd').filter((k) => k.textContent === sy && k.getBoundingClientRect().top < VH && k.getBoundingClientRect().bottom > 0); let cap: HTMLElement | null = null; kset(i, true); els.forEach((k) => k.classList.add('dn'));
    if (!els.length && src !== 'mac' && !(rig.visible && i >= 0 && sec !== 4 && sec !== 9)) { cap = document.createElement('kbd'); cap.textContent = sy; cap.className = sy.length > 2 ? 'wide' : ''; hud.append(cap); requestAnimationFrame(() => cap!.classList.add('dn')); }
    down.set(code, { i, els, cap }); sound(code === 'Space' ? 'space' : 'key');
    const ch = sy.length === 1 ? sy.toUpperCase() : ''; if (ch) { words.forEach((w) => w.on && w.w.letters.forEach((l) => { if (l.ch === ch) { l.v!.sy -= 13; l.v!.sx += 3; } })); if (sec === 0) stage.title.letters.forEach((l) => { if (l.ch === ch) { l.v.z -= 2.2; l.v.rx += 11; } }); }
  }
  function keyUp(code: string) { const k = down.get(code); if (!k) return; down.delete(code); kset(k.i, false); k.els.forEach((e: HTMLElement) => e.classList.remove('dn')); if (k.cap) { k.cap.classList.remove('dn'); setTimeout(() => { k.cap.classList.add('go'); setTimeout(() => k.cap.remove(), 260); }, 240); } sound('up'); }
  addEventListener('keydown', (e) => { if (e.repeat) return; keyDown(e.code, 'kb');
    if (sec === 2 && e.ctrlKey && e.altKey) { const n = { ArrowLeft: 1, ArrowRight: 1, KeyE: 2, KeyU: 3, KeyZ: 4 }[e.code]; if (n) { e.preventDefault(); force = { n, y: scrollY }; } }
    if (sec === 6 && e.shiftKey && (e.metaKey || e.ctrlKey) && e.code === 'KeyV') { e.preventDefault(); sound('paper'); }
    if (e.key === 'Tab' || e.metaKey) setTimeout(() => [...down.keys()].forEach((c) => !/^(Meta|Shift|Alt|Control)/.test(c) && keyUp(c)), 180); });
  addEventListener('keyup', (e) => { keyUp(e.code); if (/^Meta/.test(e.code)) [...down.keys()].forEach(keyUp); }); addEventListener('blur', () => [...down.keys()].forEach(keyUp));
  let held: string | Element | null = null; const wellAt = () => { const h = rig.visible && aim(U.well); if (!h) return -1; const l = mac.worldToLocal(h.point.clone()); return U.keyAt(l.x, l.z); };
  document.addEventListener('pointerdown', (e) => { const k = (e.target! as HTMLElement).closest?.('main kbd'); if (k) { k.classList.add('dn'); sound('key'); held = k; } }); addEventListener('pointerup', () => { if (held === null) return; if (typeof held === 'string') keyUp(held); else { held.classList.remove('dn'); sound('up'); } held = null; });
  const unitAt = (e: PointerEvent) => ({ x: e.clientX / VW - 0.5, y: (0.5 - e.clientY / VH) / stage.asp }); const drop0 = () => { spin.on = false; cv.style.cursor = ''; }; cv.addEventListener('pointerup', drop0); cv.addEventListener('pointercancel', drop0);
  let say: [text: string, left: number] | null = null;

  /* ---------- the dock ---------- */
  let tool = -1, dockX: number | null = null, dockI = -1; dock.addEventListener('pointermove', (e) => { dockX = e.clientX; dockI = -1; }); dock.addEventListener('pointerleave', () => (dockX = null)); tiles.forEach((b, i) => { b.addEventListener('focus', () => (dockI = i)); b.addEventListener('blur', () => (dockI = -1)); });
  // on a phone the dock is one row that slides: scrolling the page brings the tools to the middle one by one, and so does a swipe
  const PITCH = 76, strip = { on: false, x0: 0, x: 0, from: 0, pos: 0, hit: -1, to: -1, until: 0, was: false }, narrow = () => VW < 720;
  const goTool = (i: number) => { const n = TOOLS.length - 1, [a, h] = box[9], y = a + (h - VH) * ((clamp(i, 0, n) + 0.5) / (n + 0.99)); strip.to = clamp(i, 0, n); strip.until = performance.now() + 700; lenis ? lenis.scrollTo(y, { duration: 0.5 }) : scrollTo(0, y); };
  const grab = (e: PointerEvent) => { if (sec !== 9 || !narrow() || !e.isPrimary) return; strip.on = true; strip.x0 = strip.x = e.clientX; strip.from = strip.pos; strip.hit = tiles.indexOf((e.target! as HTMLElement).closest?.('button')!); }; dock.addEventListener('pointerdown', grab); $('#stage').addEventListener('pointerdown', grab);
  addEventListener('pointermove', (e) => { if (strip.on && e.isPrimary) strip.x = e.clientX; }, { passive: true });
  addEventListener('pointerup', (e) => { if (!strip.on || !e.isPrimary) return; strip.on = false; const d = strip.x - strip.x0, far = Math.round(strip.from - d / PITCH); if (Math.abs(d) > 22) goTool(far === Math.round(strip.from) ? far - Math.sign(d) : far); else if (strip.hit >= 0) goTool(strip.hit); }); addEventListener('pointercancel', () => (strip.on = false));
  tiles.forEach((b, i) => b.addEventListener('focus', () => { if (narrow() && b.matches(':focus-visible')) goTool(i); }));
  function stripStep(p: number, dt: number) {
    const n = TOOLS.length - 1; let at = p * (n + 0.99), pos; if (strip.to >= 0 && (Math.abs(at - strip.to - 0.5) < 0.2 || performance.now() > strip.until)) strip.to = -1;
    if (strip.on && Math.abs(strip.x - strip.x0) > 6) { pos = clamp(strip.from - (strip.x - strip.x0) / PITCH, -0.4, n + 0.4); at = Math.round(clamp(pos, 0, n)) + 0.5; } else if (strip.to >= 0) { pos = strip.to; at = pos + 0.5; } else { const f = at - 0.5, k = Math.floor(f); pos = clamp(k + ease(clamp((f - k - 0.22) / 0.56)), 0, n); } // it rests on each one, then moves on
    showTool(clamp(at | 0, 0, n)); strip.pos = mix(strip.pos, pos, strip.on || calm ? 1 : Math.min(1, dt * 14)); strip.was = true;
    tiles.forEach((b, i) => { const d = i - strip.pos, a = Math.abs(d); b.style.visibility = a > 4 ? 'hidden' : ''; if (a <= 4) b.style.transform = `translate3d(${(d * PITCH + Math.sign(d) * Math.min(1, a) * 9).toFixed(1)}px,0,0) scale(${(1 + 0.42 * Math.pow(Math.max(0, 1 - a), 1.5)).toFixed(3)})`; });
  }
  let toolT = 0; const showTool = (i: number) => { if (i === tool) return; tool = i; toolT = now; if (TOOLS[i][0] === 'KNOCK') jolt.vy -= 8; sound('note', i % 15); toolW.w.set(TOOLS[i][0], toolW.o); if (toolW.w.state !== 'off') toolW.w.enter('squash', 0.018); $('#all-l').textContent = TOOLS[i][1]; };
  function dockStep(p: number, dt: number) {
    if (narrow()) return stripStep(p, dt); if (strip.was) { strip.was = false; tiles.forEach((b) => (b.style.transform = b.style.visibility = '')); }
    const r = tiles.map((b) => b.getBoundingClientRect()); let at = p * (TOOLS.length - 0.01); if (dockI >= 0) at = dockI + 0.5; else if (dockX != null) { let best = 0, d = 1e9; r.forEach((q, i) => { const e = Math.abs(q.left + q.width / 2 - dockX!); if (e < d) { d = e; best = i; } }); at = best + clamp((dockX - r[best].left) / r[best].width) - 0.001; }
    showTool(clamp(at | 0, 0, TOOLS.length - 1)); tiles.forEach((b, i) => { const d = Math.abs(i + 0.5 - at), k = 1 + 1.05 * Math.pow(Math.max(0, Math.cos(Math.min(d / 3.2, 1) * Math.PI / 2)), 2); b._k = mix(b._k || 1, k, Math.min(1, dt * 18)); b.style.setProperty('--k', b._k.toFixed(3)); });
  }

  /* ---------- copy and paste, on the Mac: its own keys go down as things are copied and pasted ---------- */
  const cmdI = CODES.indexOf('MetaLeft'), shI = CODES.indexOf('ShiftLeft'), cI = CODES.indexOf('KeyC'), vI = CODES.indexOf('KeyV'), copyL = $('#copy-l'), copyK = $('#copy-k'); let copied = 0, pasted = 0, copyD: string | null = null;
  function copies(t: number, p: number) {
    const inn = span(t, 11.45, 11.9), c = COPIES.filter((s) => p > s + STEP * 0.32).length, v = PASTES.filter(([s]) => p > s + STEP * 0.36).length, key = [p.toFixed(4), inn.toFixed(3)].join(), press = (s: number, a: number) => p > s + STEP * (a - 0.14) && p < s + STEP * (a + 0.16), cd = COPIES.some((s) => press(s, 0.32)), vd = PASTES.some(([s]) => press(s, 0.36)), live = t > 11.4 && t < 13.7;
    if (live && copyD !== key) { copyD = key; copyScreen(scr, DEEP, p, inn); }
    if (c !== copied) { if (c > copied) sound('pop'); copied = c; } if (v !== pasted) { if (v > pasted) sound('paper'); pasted = v; }
    const has = (k: string) => down.has(k); kset(cmdI, has('MetaLeft') || (live && (cd || vd))); kset(cI, has('KeyC') || (live && cd)); kset(shI, has('ShiftLeft') || (live && vd)); kset(vI, has('KeyV') || (live && vd));
    const late = p > 0.5; if (copyK.dataset.k !== String(late)) { copyK.dataset.k = String(late); copyK.innerHTML = (late ? '⇧⌘V' : '⌘C').split('').map((k) => `<kbd>${k}</kbd>`).join(''); } $$('kbd', copyK).forEach((k) => k.classList.toggle('dn', cd || vd));
    copyL.textContent = p < 0.44 ? 'Copy away.' : p < 0.57 ? 'It keeps them all.' : 'Paste any of them.';
  }

  /* ---------- storage: a deck, and the space it gives back ---------- */
  const FILES: [string, number, string, number][] = [['Holiday 4K.mov', 14, 'f1', 1], ['Portfolio.pdf', 1, 'f2', 0], ['Old backup.zip', 47, 'f3', 1], ['Windows.iso', 6, 'f4', 1], ['Mum’s birthday.mov', 9, 'f5', 0], ['Logo copy copy.psd', 3, 'f2', 1], ['Installer (7).dmg', 22, 'f3', 1], ['Everything old.zip', 44, 'f4', 1]];
  const deck = $('#deck'); deck.innerHTML = FILES.map(([n, g, c]) => `<div class="fcard"><i class="${c}"></i><b>${g}<small>GB</small></b><span>${n}</span><em class="bin">BIN</em><em class="kp">KEEP</em></div>`).join(''); const sws = $$('.fcard', deck).map((el) => ({ el, em: $$('em', el), x: 0, v: 0 }));
  const pick = FILES.map((f) => f[3]), hand = { on: false, x: 0, i: -1, px: 0 }; let gig = 240, top = 0;
  const swipeTo = (i: number, bin: boolean) => { pick[i] = bin ? 1 : 0; const [a, h] = box[7], y = a + (h - VH) * (0.05 + (0.9 * (i + 1.02)) / FILES.length); lenis ? lenis.scrollTo(y, { duration: 0.55 }) : scrollTo(0, y); };
  deck.addEventListener('pointerdown', (e) => { if ((e.target! as HTMLElement).closest('.fcard') !== sws[top]?.el) return; hand.on = true; hand.i = top; hand.px = e.clientX; hand.x = 0; deck.setPointerCapture(e.pointerId); sound('paper'); });
  deck.addEventListener('pointermove', (e) => { if (hand.on) hand.x = e.clientX - hand.px; }); const letGo = () => { if (!hand.on) return; hand.on = false; if (Math.abs(hand.x) > 70) swipeTo(hand.i, hand.x < 0); };
  deck.addEventListener('pointerup', letGo); deck.addEventListener('pointercancel', letGo);
  addEventListener('keydown', (e) => { if (sec === 7 && top < FILES.length && (e.code === 'ArrowLeft' || e.code === 'ArrowRight')) { e.preventDefault(); swipeTo(top, e.code === 'ArrowLeft'); } });
  function clean(t: number, p: number, dt: number) {
    const s = span(p, 0.05, 0.95) * FILES.length, rise = ease(span(t, 13.45, 14)); let n = 0, g = 240;
    sws.forEach((c, i) => { const k = ease(span(s - i, 0.34, 1)), dir = pick[i] ? -1 : 1, held = hand.on && hand.i === i, gone = k > 0.5; if (gone) { n = i + 1; if (pick[i]) g += FILES[i][1]; }
      const to = held ? hand.x : dir * k * (VW * 0.62 + 200); c.v += ((to - c.x) * 420 - c.v * 34) * Math.min(dt, 0.02); c.x += c.v * Math.min(dt, 0.02); if (calm) c.x = to;
      const depth = Math.min(3.4, Math.max(0, i - (s | 0) - ease(span(s % 1, 0.34, 1)))), lean = c.x / 170;
      c.el.style.transform = `translate(-50%,-50%) translate(${c.x.toFixed(1)}px,${(depth * 15 + (1 - rise) * VH * 0.9 + Math.abs(c.x) * 0.06).toFixed(1)}px) rotate(${(c.x * 0.028 + (i % 2 ? 1 : -1) * depth * 1.9).toFixed(2)}deg) scale(${(1 - depth * 0.045).toFixed(3)})`;
      c.el.style.zIndex = String(50 - i); c.el.style.visibility = Math.abs(c.x) > VW * 0.6 + 180 || depth > 3.3 ? 'hidden' : ''; c.em[0].style.opacity = String(clamp(-lean)); c.em[1].style.opacity = String(clamp(lean)); });
    if (n !== top) { sound(n > top ? (pick[n - 1] ? 'paper' : 'tick') : 'hover'); top = n; }
    if (g !== gig) { if (g > gig) sound('pop'); gig = g; gigW.w.set(g + 'GB', gigW.o); gigW.w.letters.forEach((l) => l.v && (l.v.sy += 5)); } gigW.text = gig + 'GB'; $('#clean-l').textContent = n >= FILES.length ? 'Room for more.' : 'Swipe your disk clean.';
  }

  /* ---------- widgets: up in the menu bar, and all over the desktop ---------- */
  const MENUS = [['storage', '376 GB', 'M4 13h16v6H4zM6 13l2-8h8l2 8M16.500 16.200h.01'], ['windows', 'Layouts', 'M4 5h16v14H4zM12 5v14M12 12h8'], ['awake', 'Awake', 'M5 9h11v5a5 5 0 0 1-5 5h-1a5 5 0 0 1-5-5zM16 10h2a2 2 0 0 1 0 4h-2'], ['hinge', '112°', 'M4 19h16M5 19L9 5h11'], ['heat', '48°', 'M10 13.500V5a2 2 0 0 1 4 0v8.500a4.500 4.500 0 1 1-4 0zM12 9v8']];
  // the menu bar's right end on a picture of its own, sharp enough to go close to; laid just over the Mac's screen. Measured in points: the screen is 1512 wide
  const PT = MAC.SW / 1512, MW2 = 640, MH2 = 450, menuS = new Screen(2048, 1440), menuM = new THREE.Mesh(new THREE.PlaneGeometry(MW2 * PT, MH2 * PT), new THREE.MeshBasicMaterial({ map: menuS.tex, transparent: true, depthWrite: false })), menuI = MENUS.map(([k]) => Object.assign(new Image(), { src: `/assets/widgets/menu-${k}.webp` }));
  menuM.position.set(MAC.SW / 2 - (MW2 * PT) / 2, MAC.CHIN + MAC.SH - (MH2 * PT) / 2, 0.042); menuM.visible = false; menuM.renderOrder = 3; U.lid.add(menuM); let mAt = -1, mPop = 0, mX = 0, mItems: { x: number; w: number }[] = [];
  const menuMid = (n: number) => clamp(mItems[n].x + mItems[n].w / 2, 156, MW2 - 156);
  const mbar = $('#mbar'); // close up the bar is glass, and its words lie on top of the glass: this draws them
  function drawMenu(n: number, pop: number, glass = 0) { // glass: how far the bar has turned to glass; the words on the screen go as those on the glass come
    const g = Math.round(glass * 12) / 12, ink = `rgba(255,255,255,${1 - g})`;
    menuS.draw([n, g, pop.toFixed(3), menuI[Math.max(0, n)].complete].join(), (x, W) => {
      const k = W / MW2, F = '"SF Pro Text",-apple-system,"Helvetica Neue",Arial,sans-serif'; x.clearRect(0, 0, W, menuS.H); x.scale(k, k); x.textBaseline = 'middle'; x.lineJoin = x.lineCap = 'round'; x.font = `600 15px ${F}`; x.fillStyle = ink; x.shadowColor = `rgba(0,14,36,${0.7 * (1 - g)})`; x.shadowBlur = 20; x.textAlign = 'right'; const c = new Date().toLocaleTimeString([], { hour: 'numeric', minute: '2-digit' }); x.fillText(c, MW2 - 20, 18); let e = MW2 - 20 - x.measureText(c).width - 12; x.textAlign = 'left'; mItems = [];
      for (let i = MENUS.length - 1; i >= 0; i--) { const [, l, d] = MENUS[i], w = 9 + 19 + 6 + x.measureText(l).width + 10; e -= w; mItems[i] = { x: e, w }; if (i === n && g < 1) { x.fillStyle = `rgba(255,90,31,${1 - g})`; x.beginPath(); x.roundRect(e, 4, w, 28, 14); x.fill(); } x.save(); x.translate(e + 9, 8.5); x.scale(19 / 24, 19 / 24); x.lineWidth = 2.1; x.strokeStyle = ink; x.stroke(new Path2D(d)); x.restore(); x.fillStyle = ink; x.fillText(l, e + 34, 18.5); e -= 4; }
      x.shadowColor = 'transparent'; if (!mbar.firstChild) mbar.innerHTML = MENUS.map(([, l, d], i) => `<i style="left:${mItems[i].x}px;width:${mItems[i].w}px"><svg viewBox="0 0 24 24"><path d="${d}"/></svg>${l}</i>`).join('') + '<i class="clk"></i>'; mbar.lastChild!.textContent = c; [...mbar.children].forEach((b, i) => b.classList.toggle('on', i === n));
      const m = menuI[n]; if (n < 0 || !m.complete || !m.naturalWidth) return; const w = 296, h = (w * m.naturalHeight) / m.naturalWidth, a = 1 - Math.pow(1 - pop, 3), z = 0.93 + 0.07 * a, cx = menuMid(n); x.globalAlpha = Math.min(1, pop * 2.2); x.translate(cx, 47 - 10 * (1 - a)); x.scale(z, z); x.save(); x.shadowColor = 'rgba(0,15,40,.5)'; x.shadowBlur = 60; x.shadowOffsetY = 30; x.fillStyle = '#f5f5f5'; x.beginPath(); x.roundRect(-w / 2, 0, w, h, 17); x.fill(); x.restore(); x.beginPath(); x.roundRect(-w / 2, 0, w, h, 17); x.clip(); x.drawImage(m, -w / 2, 0, w, h); if (MENUS[n][0] === 'hinge') { x.fillStyle = '#f5f5f5'; x.fillRect(-w / 2 + 6, 44, 90, 38); x.fillStyle = '#262626'; x.font = `700 32px ${F}`; x.fillText('112°', -w / 2 + 11, 64); } if (MENUS[n][0] === 'heat') ['48 / 56 °C', '31 °C', '38 °C'].forEach((v, i) => { const y = [49, 73, 97][i]; x.fillStyle = '#f5f5f5'; x.fillRect(w / 2 - 96, y - 11, 94, 22); x.fillStyle = '#262626'; x.font = `500 12.5px ${F}`; x.textAlign = 'right'; x.fillText(v, w / 2 - 13, y); });
    });
  }
  drawMenu(-1, 0);
  const ROWS = [['dawn-storage-medium', 'ink-lid-small', 'paper-clipboard-medium', 'ink-battery-small', 'ink-system-medium', 'dawn-awake-small', 'ink-pad-medium', 'paper-storageRing-small', 'dawn-wifi-medium', 'ink-processor-small', 'ink-timer-medium'], ['ink-switches-medium', 'dawn-timer-small', 'ink-cleanup-medium', 'paper-heat-small', 'dawn-playing-medium', 'ink-storageBig-small', 'paper-ports-medium', 'dawn-memory-small', 'ink-devices-medium', 'dawn-light-small', 'ink-layouts-medium']];
  const wrs = ['#wr1', '#wr2'].map((q, j) => { const el = $(q); el.innerHTML = ROWS[j].map((n) => `<img src="/assets/widgets/${n}.webp" class="${n.split('-')[2]}" alt="" fetchpriority="low" decoding="async">`).join(''); return el; });
  function shelfOf(t: number, p: number, dt: number) {
    const z = zoomOf(t); let hand = -1; if (fine && ptr.in && z > 0.98) for (let i = 0; i < MENUS.length; i++) { v3.set(mItems[i].x * PT - (MW2 * PT) / 2, (MH2 / 2) * PT, 0); const a = stage.project(menuM.localToWorld(v3)); v3.set((mItems[i].x + mItems[i].w) * PT - (MW2 * PT) / 2, (MH2 / 2 - 36) * PT, 0); const b = stage.project(menuM.localToWorld(v3)); if (ptr.x > a.x && ptr.x < b.x && ptr.y > Math.min(a.y, b.y) - 8 && ptr.y < Math.max(a.y, b.y) + 8) hand = i; }
    const n = z < 0.55 ? -1 : hand >= 0 ? hand : clamp((span(p, 0.2, 0.52) * MENUS.length) | 0, 0, MENUS.length - 1); menuM.visible = t > 15.3 && t < 16.8; if (n !== mAt) { mAt = n; mPop = 0; if (n >= 0) sound('tick'); } mPop = calm ? 1 : Math.min(1, mPop + dt / 0.26); if (menuM.visible) drawMenu(n, n < 0 ? 0 : mPop, span(z, 0.55, 0.95));
    const k = span(p, 0.62, 1), inn = ease(span(p, 0.62, 0.76)); wrs.forEach((el, j) => { const W = el.scrollWidth, room = Math.max(0, W - VW), s = j ? 1 - k : k, x = mix(j ? -room - VW * 1.05 : VW * 1.05, 0, inn) - room * s * inn; el.style.transform = `translate3d(${x.toFixed(1)}px,0,0)`; el.style.visibility = inn > 0.001 ? '' : 'hidden'; });
  }

  let toolD = 0, toolHit = false, toolLid = 105;

  /* ---------- scroll ---------- */
  const secs = $$('main>section'), lenis = calm ? null : new Lenis({ lerp: 0.095, wheelMultiplier: 1.15 }); let box: number[][] = [];
  const measure = () => { stage.resize(); VW = stage.w; VH = stage.h; box = secs.map((s) => [s.offsetTop, s.offsetHeight]); stage.title.layout({ w: 0.965, h: 0.42, y: tall() ? -0.22 : -0.255 }); };
  measure(); addEventListener('resize', () => { if (fine || document.documentElement.clientWidth !== VW) measure(); });
  // what to know before downloading: every download button opens it, and the file comes from the button inside
  const dlg = $<HTMLDialogElement>('#dlg'), tabs = $$('[role=tab]', dlg), panes = $$('[role=tabpanel]', dlg), showTab = (i: number, focus?: boolean) => { tabs.forEach((b, j) => { b.setAttribute('aria-selected', i === j); b.tabIndex = i === j ? 0 : -1; panes[j].hidden = i !== j; }); $('.dlg-b', dlg).scrollTop = 0; if (focus) tabs[i].focus(); };
  const shut = () => { if (!dlg.open || dlg.classList.contains('bye')) return; dlg.classList.add('bye'); sound('sink'); setTimeout(() => { dlg.classList.remove('bye'); dlg.close(); }, calm ? 0 : 200); };
  document.addEventListener('click', (e) => { const a = (e.target! as HTMLElement).closest('[data-dl]'); if (!a || !dlg.showModal || e.metaKey || e.ctrlKey) return; e.preventDefault(); setMenu(false); showTab(0); $('#dl-note').textContent = $('#ver').textContent; dlg.showModal(); ptr.in = false; ptr.over = null; spin.on = false; document.documentElement.classList.add('modal'); lenis?.stop(); sound('pop'); });
  tabs.forEach((b, i) => { b.addEventListener('click', () => { showTab(i); sound('tick'); }); b.addEventListener('keydown', (e) => { const d = { ArrowRight: 1, ArrowLeft: -1 }[e.key]; if (d) { e.preventDefault(); showTab((i + d + tabs.length) % tabs.length, true); } }); });
  dlg.addEventListener('close', () => { document.documentElement.classList.remove('modal'); lenis?.start(); }); dlg.addEventListener('cancel', (e) => { e.preventDefault(); shut(); }); dlg.addEventListener('click', (e) => { if (e.target === dlg || (e.target! as HTMLElement).closest('.dlg-x')) shut(); }); ['keydown', 'keyup'].forEach((n) => dlg.addEventListener(n, (e) => e.stopPropagation())); // its keys are not the page's
  $('#dl-go').addEventListener('click', () => { showTab(0); $('#dl-note').textContent = 'Downloading. Now follow the steps above.'; sound('plug'); });
  $$('a[href^="#"]').forEach((a) => a.addEventListener('click', (e) => { e.preventDefault(); setMenu(false); const s = $(a.getAttribute('href')!), y = s.offsetTop + (s.offsetHeight - VH) * (s.id === 'hero' ? 0 : s.id === 'end' ? 1 : 0.12); lenis ? lenis.scrollTo(y, { duration: 1.6, easing: inOut }) : scrollTo(0, y); }));
  const timeAt = (y: number) => { const vh = VH; for (let i = 0; i < box.length; i++) { const [top, h] = box[i], end = top + h - vh; if (y < end || i === box.length - 1) return 2 * i + span(y, top, end); if (y < top + h) return 2 * i + 1 + (y - end) / vh; } return 0; };

  /* ---------- every frame ---------- */
  const dC = new THREE.Quaternion(), dA = { p: new THREE.Vector3(), q: new THREE.Quaternion(), s: new THREE.Vector3() }, dB = { p: new THREE.Vector3(), q: new THREE.Quaternion(), s: new THREE.Vector3() };
  const v3 = new THREE.Vector3(), glassEls = $$('[data-glass]'), GL = { win: [0.05, 0, 0], dock: [0.10, 2.2, 0], pill: [-0.62, 2, 0] }; let last = performance.now(), cur: string | null = null, hidden = 0;
  // Before the page opens, every scene is drawn once behind the loading screen (#boot), so nothing has to be built while scrolling
  const WARM = [0.1, 0.8, 1.2, 1.7, 2.1, 2.5, 2.8, 3.2, 3.8, 4.3, 5, 5.6, 6.2, 6.8, 7.3, 7.9, 8.3, 8.8, 9.3, 9.7, 10.2, 11, 11.7, 12.1, 12.6, 13.2, 13.8, 14.4, 15, 15.7, 16.1, 16.35, 16.7, 17.2, 17.8, 18.1, 18.5, 18.9, 19.5, 20.2, 20.7, 21]; let warm = document.documentElement.classList.contains('boot') ? 0 : -1, warmAt = 0;
  if (warm === 0) lenis?.stop();
  const wt = () => { // the place on the page to draw while warming, or null
    if (warm < 0) return null; const n = warm++, k = n >> 1; if (!n) warmAt = performance.now(); // two frames each: words are laid out in one and seen in the next
    if (k < WARM.length && performance.now() - warmAt < 4500) { if (!(n % 6)) $('#boot')?.style.setProperty('--p', (0.1 + 0.9 * k / WARM.length).toFixed(2)); return WARM[k]; }
    if (warm < 1e4) { warm = 1e4; ft = 0; say = null; } if (warm < 1e4 + 8) return null; // a few frames of the real place, to settle
    warm = -1; ft = 0; window.__open?.(); lenis?.start(); return null;
  };
  const frameWas: { sat?: boolean; dock?: boolean; sec?: number; at?: number; shut?: boolean; mon?: boolean; pst?: boolean } = {};
  function frame(ms: number) {
    requestAnimationFrame(frame); lenis?.raf(ms); const dt = Math.min((ms - last) / 1000, 0.05); const raw = ms - last; last = ms; if (raw > 1 && raw < 200) fps = mix(fps, 1000 / raw, 0.04); now = calm ? 0 : ms / 1000; const steps = dt > 0.018 ? 2 : 1;
    // a computer that is slow for two seconds on end gets a few less pixels; a pause or a hidden tab does not count
    if (raw < 90 && raw > 30 && !document.hidden) stage.slow += raw; else if (raw <= 30) stage.slow = Math.max(0, stage.slow - raw * 2); if (stage.slow > 2000 && stage.quality > 0.7) { stage.quality = Math.max(0.7, stage.quality - 0.15); stage.slow = 0; measure(); }
    gust(clamp(Math.abs(lenis ? lenis.velocity : 0) / 130));
    const t = wt() ?? timeAt(scrollY), i = Math.min(10, t / 2 | 0), p = Math.min(1, t - 2 * i), q = t - 2 * i > 1 ? t - 2 * i - 1 : 0; sec = q > 0.5 ? Math.min(10, i + 1) : i; prog = p; const at = (n: number) => clamp(t - 2 * n);
    // floors
    const fa = floorOf(i, p), fb = floorOf(Math.min(10, i + 1), 0), key = fa + '|' + fb; if (key !== cur) { cur = key; stage.floor('a', ...FL[fa]); stage.floor('b', ...FL[fb]); } stage.f.wipe.value = q; stage.f.ptr.value.set(mix(stage.f.ptr.value.x, ptr.x / VW, 0.04), mix(stage.f.ptr.value.y, 1 - ptr.y / VH, 0.04));
    const lit = span(t, 1, 1.6) * (1 - span(t, 3.2, 3.8)), pz = pose(t), ang = (angNow = pz![7]), shut = t > 8.46 && t < 9.99 ? 1 : t > 8 && t < 9 ? 1 - span(ang, 4, 62) : 0, dusk = shut * (1 - span(t, 9.45, 9.9)); // the room stays dark until it has gone; the light comes back for the next Mac
    stage.f.dim.value = 1 - shut * 0.995; stage.scene.environmentIntensity = mix(0.62, 0.10, dusk) * mix(1, 0.42, lit); stage.key.intensity = mix(1.5, 0.25, dusk) * mix(1, 0.3, lit); stage.rim.intensity = mix(0.35, 2.2, dusk);
    // type on the floor under the top corners and in the lines
    const zt = zoomOf(t), topDark = big > 0.5 || (zt > 0.3 && zt < 0.93) || shut > 0.5 || DARK.has(q > 0.93 ? fb : fa); document.querySelector<HTMLElement>('.top')!.style.color = topDark && !(shut < 0.5 && fa === 'alu') ? '#fff' : INK;
    // sections' own things
    { const tx = t <= 1.3 || (t > 16.9 && t < 19.4) ? heroS.tex : scr.tex; if (scr.mat.map !== tx) scr.mat.map = tx; } // behind the glass word a smaller picture will do
    if (ft && t > 1.3 && t < 19) { ft = 0; FILM_KEYS.forEach(([c]) => kset(CODES.indexOf(c), false)); } // let go of the film's keys
    if (t > 1.3 && t < 3.9) { touch(at(1), dt, now); } else if (t >= 19.4 || t <= 1.3) day(t, dt, ms); else if (t > 16.9) { if (ms - toolD > 30) { toolD = ms; toolScreen(heroS, Math.max(0, tool), calm ? 1.2 : now - toolT, DEEP, { lid: toolLid, widgets: wrs.flatMap((e) => $$('img', e)) }); } if (TOOLS[tool]?.[0] === 'SLAP' && sec === 9 && !calm) { const q = (now - toolT) % 2.6; if (q > 0.5 && !toolHit) { jolt.vy -= 16; jolt.vr += 1.6; } toolHit = q > 0.5; } } else if (!(t > 11.4 && t < 13.7)) scr.draw(t > 15 ? 'm' : 'w', (x, W2) => { scr.wall(DEEP); scr.bar(x, W2, 'Finder', t < 15); });
    hologram(t, dt);
    $('#opt').classList.toggle('on', t > 1.8 && t < 3.2); if (rig.visible) { kset(optI, down.has('AltRight') || held === 'AltRight' || (t > 1.75 && t < 3.2)); let ch = false; const hov = fine && ptr.in && (sec === 0 || sec === 1 || sec === 10) && !spin.on ? wellAt() : -1; kp.forEach((k: KeyPress, i: number) => { const v = mix(k.v, k.to, Math.min(1, dt * (k.to ? 38 : 15))), g = i === hov ? 1 : 0; if (Math.abs(v - k.v) > 0.001 || k.h !== g) { k.v = v; k.h = g; U.setKey(i, v); U.keys.setColorAt(i, black2.copy(black).lerp(hotKey, v)); if (g && v < 0.1) black2.set('#3a3d42'), U.keys.setColorAt(i, black2); ch = true; } }); if (ch) U.keys.instanceColor!.needsUpdate = true; cv.style.cursor = spin.on ? 'grabbing' : hov >= 0 ? 'pointer' : ''; }
    if (t > 2.95 && t < 6.1) snap(at(2), t, Math.min(dt, 0.02)); notch(t, at(3), dt); if (t > 11.2 && t < 14.1) copies(t, at(6)); if (t > 13.2 && t < 16.1) clean(t, at(7), dt); if (t > 15.2 && t < 18.1) shelfOf(t, at(8), dt); if (t > 17.2 && t < 20.1) dockStep(at(9), dt);
    if (t > 7.4 && t < 9) { const d = Math.round(ang) + '°'; if (lidW.w.text !== d) { if (lidW.w.text) sound('cog', ang / 118); lidW.w.set(d, lidW.o); } lidW.w.color(shut > 0.02 ? new THREE.Color(INK).lerp(new THREE.Color('#ff5a1f'), clamp(shut * 1.6)) : INK); $('#shut-l').style.color = shut > 0.4 ? '#fff' : INK; $('#shut-l').textContent = ang < 3 ? 'Lid shut. Still working.' : 'Close it.'; }
    if (t > 10.14 && t < 10.9 && !auto) { auto = true; slapIt(VW * 0.5, VH * 0.55); }
    $('#copy-l').style.color = $('#slap-l').style.color = $('.foot').style.color = INK; $('#all-l').style.color = $('#touch-l').style.color = $('#clean-l').style.color = '#fff'; 
    // words come and go
    const up = ptr.in && fine ? unit() : null; for (const w of words) { const on = t >= w.from && t < w.to; if (on && !w.on) { w.on = true; if (w !== toolW || !w.w.text) w.w.set(w.text, w.o); if (w === toolW && tool >= 0) w.w.set(TOOLS[tool][0], w.o); w.w.enter(calm ? 'wide' : w.swap === 'out' && t > (w.from + w.to) / 2 ? 'fromLeft' : w.swap === 'in' && t > w.from + 0.5 ? 'rise' : w.mode, w.step); if (w !== toolW) sound('word'); } else if (!on && w.on) { w.on = false; w.w.leave(t >= w.to ? (w.swap === 'out' ? 'left' : 1) : w.swap === 'in' ? 'right' : -1); if (t > 2 * w.sec + 1.98) w.w.hide(); } w.w.shift = t > 2 * w.sec + 1 ? Math.min(1.2, t - 2 * w.sec - 1) / stage.asp : 0; for (let s = 0; s < steps; s++) w.w.step(dt / steps, up); }
    if (t < 2.1) heroT.forEach((e) => (e.style.opacity = String(1 - span(t, 0.35, 0.7))));
    // the glass word opens as you go in
    const letters = t < 1.15; stage.title.open = calm ? 0 : Math.pow(span(t, 0.02, 1.05), 1.25) * 3.1; if (letters) for (let s = 0; s < steps; s++) stage.title.step(dt / steps, now, up!);
    // the Mac
    if (!spin.on) { spin.yaw += spin.v; spin.v *= Math.pow(0.04, dt); if (sec !== 0 && sec !== 10) { spin.yaw *= Math.pow(0.02, dt); spin.pitch *= Math.pow(0.02, dt); } }
    if (t > 11.3 && jolt.tf) { jolt.f -= Math.round(jolt.f / (2 * PI)) * 2 * PI; jolt.tf = 0; } // past the slaps no flip is still to come
    jolt.vy += (-jolt.y * 300 - jolt.vy * 13) * dt; jolt.y += jolt.vy * dt; jolt.vr += (-jolt.r * 260 - jolt.vr * 11) * dt; jolt.r += jolt.vr * dt; jolt.cam *= Math.pow(0.002, dt); jolt.vf += ((jolt.tf - jolt.f) * 26 - jolt.vf * 8.6) * dt; jolt.f += jolt.vf * dt;
    toolLid = mix(toolLid, sec === 9 && TOOLS[tool]?.[0] === 'HINGE' && !calm ? 88 + 24 * Math.cos((now - toolT) * 1.5) : ang, Math.min(1, dt * 7)); const lidNow = t > 17 && t < 19.4 ? toolLid : ang;
    const lean = sec === 1 ? 0.25 : 1, lx = (ptr.x / VW - 0.5) * lean, ly = (ptr.y / VH - 0.5) * lean, S = stage.size(pz![3] * (tall() ? 1.55 : 1)); rig.position.set(pz![1] * stage.vw, pz![2] * stage.vh + jolt.y * 0.12 + Math.sin(now * 0.9) * 0.22 * lean, 0); rig.scale.setScalar(S); rig.rotation.set(pz![4] + ly * 0.10 + spin.pitch + jolt.f, 0, pz![6] + jolt.r * 0.06); turn.rotation.y = pz![5] + lx * 0.22 + spin.yaw; U.lid.rotation.x = -((lidNow - 90) * Math.PI) / 180 + jolt.r * 0.03; rig.visible = !(t > 3.9 && t < 6.95) && !(t > 13.69 && t < 15.31) && !(t > 16.71 && t < 17.01) && !(t > 8.46 && t < 9.51); scr.mat.color.setScalar(mix(1, 0.02, dusk) * clamp(Math.abs(t - 1.3) / 0.12) * clamp(Math.abs(t - 19.4) / 0.1));
    // into the menu bar: the corner of the screen comes to the corner of the window (on a phone, the open menu to its middle)
    const zk = zoomOf(t); if (zk > 0) { const sm = tall(), Sz = sm ? stage.vw / (400 * PT) : Math.min(stage.vw / (820 * PT), (stage.vh * 0.83) / (405 * PT)); mX = mix(mX || menuMid(0), menuMid(Math.max(0, mAt)), Math.min(1, dt * 7)); rig.scale.setScalar(S * Math.pow(Sz / S, zk)); rig.rotation.x = mix(rig.rotation.x - Math.round(jolt.f / (2 * PI)) * 2 * PI, 0.314 + ly * 0.015, zk); /* whole flips left over from the slaps do not count */ turn.rotation.y = mix(turn.rotation.y, lx * 0.02, zk); rig.updateMatrixWorld(true);
      v3.set(sm ? MAC.SW / 2 - (MW2 - mX) * PT : MAC.SW / 2, MAC.CHIN + MAC.SH, 0); U.lid.localToWorld(v3); rig.position.x += ((sm ? 0 : stage.vw * 0.44) - v3.x) * zk; rig.position.y += (stage.vh * 0.355 - v3.y) * zk; rig.position.z -= v3.z * zk; }
    // the other display, and the Mac that goes to stand beside it
    mon.visible = t > 8.4 && t < 9.99; dmac.visible = t > 8.46 && t < 9.99; if (mon.visible) {
      const p4 = at(4), mo = ease(span(p4, 0.46, 0.64)), sm = tall(), out = q && i === 4 ? q : 0, s = ((stage.size(0.68 * 1.36) * 31.26) / MW) * (sm ? 1.12 : 0.84), lit4 = Math.pow(span(p4, 0.855, 0.925), 2); drawMon(); layDock(sm); mon.scale.setScalar(s);
      mon.position.set(sm ? 0 : -stage.vw * 0.12, stage.vh * 1.45 * (mix(-1.15, 0.13, mo) + out), -45); mon.rotation.set(0.07 + ly * 0.05, mix(-0.4, 0.1, ease(span(p4, 0.46, 0.8))) + lx * 0.22, 0);
      spill.intensity = 60 * lit4 * s; glow.material.opacity = lit4 * 0.8; refl.material.color.setScalar(lit4); refl.material.opacity = 0.55 * (1 - span(out, 0, 0.14)); monS.mat.color.setScalar(lit4 * (0.96 + 0.04 * Math.sin(now * 40) * (1 - span(p4, 0.9, 0.95))));
      const wire = ease(span(p4, 0.765, 0.855)), ix = cable.geometry.index!.count; cable.geometry.setDrawRange(0, Math.floor((wire * ix) / 60) * 60); cable.visible = wire > 0; plug.visible = p4 > 0.74; pulseT.offset.x = -now * 0.5; plug.position.x = -MAC.W / 2 - 1.1 - 3 * (1 - ease(span(p4, 0.74, 0.775)));
      rig.updateMatrixWorld(); mon.updateMatrixWorld(); const k = inOut(span(p4, 0.47, 0.645)), fall = span(p4, 0.66, 0.735), hang = fall < 0.7 ? 1 - Math.pow(fall / 0.7, 2) : 0.045 * Math.sin(((fall - 0.7) / 0.3) * PI);
      mac.matrixWorld.decompose(dA.p, dA.q, dA.s); seat.matrixWorld.decompose(dB.p, dB.q, dB.s); dockG.getWorldQuaternion(dC); dB.p.addScaledVector(v3.set(0, 1, 0).applyQuaternion(dC), hang * 13 * dB.s.x); // first above the stand, clear of it; then straight down between its walls, with a small bounce
      dmac.position.lerpVectors(dA.p, dB.p, k); dmac.position.y += Math.sin(k * PI) * stage.vh * 0.2; dmac.position.z += Math.sin(k * PI) * 14; dmac.quaternion.slerpQuaternions(dA.q, dB.q, inOut(clamp(k * 1.12))); const down1 = fall >= 0.7; if (down1 !== frameWas.sat) { if (down1 && frameWas.sat != null && !out) sound('snap'); frameWas.sat = down1; } dmac.scale.lerpVectors(dA.s, dB.s, k);
      const inn = p4 > 0.775; if (inn !== frameWas.dock) { if (inn && frameWas.dock != null && !out) sound('plug'); frameWas.dock = inn; }
    }
    // shake, ring, shock
    if (ringT >= 0) { ringT += dt * 1.55; stage.f.ring.value.set(ringXY[0], ringXY[1], Math.pow(ringT, 1.5) * 1.7); if (ringT > 1.25) { ringT = -1; stage.f.ring.value.z = 0; slapAt = (slapAt + 1) % SLAPS.length; cur = null; if (i === 5 || q) { const f2 = FL[floorOf(i, p)]; stage.floor('a', ...f2); } } } if (shockT >= 0) { shockT += dt * 1.3; stage.u.shock.value.set(ringXY[0], ringXY[1], shockT, 1); if (shockT >= 1) { shockT = -1; stage.u.shock.value.z = 0; } }
    if (sec !== 5 && ringT >= 0 && (t < 9 || t > 12)) { ringT = -1; stage.f.ring.value.z = 0; }
    stage.cam.position.x = Math.sin(ms * 0.09) * jolt.cam * 1.1; stage.cam.position.y = Math.cos(ms * 0.11) * jolt.cam * 1.1;
    stage.cam.updateMatrixWorld(); stage.scene.updateMatrixWorld();
    // glass: what is on the page now, and the drop
    const list = []; for (const el of glassEls) { const r = el.getBoundingClientRect(); if (r.bottom < -40 || r.top > VH + 40 || r.right < -40 || r.left > VW + 40 || !r.width || ((el.closest('.end-c') || el) as HTMLElement).style.visibility === 'hidden') continue; const g = el.classList.contains('win') ? GL.win : el.id === 'dock' ? GL.dock : GL.pill; list.push({ x: r.left, y: r.top, w: r.width, h: r.height, r: el.classList.contains('win') ? 30 : el.id === 'dock' ? 26 : 99, tint: g[0], frost: g[1], zoom: g[2] }); }
    let dx = ptr.x, dy = ptr.y, dr = ptr.in && fine ? 34 : 0; const small = tall() ? 0.5 : 1; if (t > 1.75 && t < 3.25) { v3.set((fx - 0.5) * U.padW, U.padY + 0.1, U.padZ + (fy - 0.5) * U.padD); mac.localToWorld(v3); const s = stage.project(v3); dx = s.x; dy = s.y; dr = holo.visible ? 0 : 11 * small; } else if (sec === 2) dr *= 0.8; if (big > 0.5 || spin.on) dr = spin.on ? 26 : 0; if ((ptr.over as HTMLElement)?.closest?.('.pill,.notch,.dock,.wr,.fcard')) dr = 0;
    const K = 420, C = 27, h = dt / steps; for (let s = 0; s < steps; s++) { drop.vx += ((dx - drop.x) * K - drop.vx * C) * h; drop.vy += ((dy - drop.y) * K - drop.vy * C) * h; drop.x += drop.vx * h; drop.y += drop.vy * h; } drop.r += (dr - drop.r) * Math.min(1, dt * 14);
    { const g = ease(span(zoomOf(t), 0.55, 0.95)); mbar.style.opacity = String(menuM.visible ? g : 0); if (g > 0 && menuM.visible) { const at = (a: number, b: number) => stage.project(menuM.localToWorld(v3.set(a * PT - (MW2 * PT) / 2, (MH2 / 2 - b) * PT, 0))), l = mItems[0].x - 5, a = at(l, -1), b = at(MW2 - 9, 37), w = (b.x - a.x) * mix(0.3, 1, g), h = (b.y - a.y) * mix(0.5, 1, g); list.push({ x: (a.x + b.x - w) / 2, y: (a.y + b.y - h) / 2, w, h, r: 99, tint: 0.22 * g, frost: 1.2 * g, zoom: 0 }); const o = at(0, 0), e = at(MW2, 0); mbar.style.transform = `translate(${o.x.toFixed(2)}px,${o.y.toFixed(2)}px) rotate(${Math.atan2(e.y - o.y, e.x - o.x).toFixed(5)}rad) scale(${(Math.hypot(e.x - o.x, e.y - o.y) / MW2).toFixed(4)})`; } }
    if (drop.r > 2) { const sp = clamp(Math.hypot(drop.vx, drop.vy) / 5200, 0, 0.35), hor = Math.abs(drop.vx) > Math.abs(drop.vy), a = drop.r * (hor ? 1 + sp : 1 - sp * 0.6), b = drop.r * (hor ? 1 - sp * 0.6 : 1 + sp); list.push({ x: drop.x - a, y: drop.y - b, w: a * 2, h: b * 2, r: Math.min(a, b), tint: 0.02, frost: 0, zoom: 0.7 }); }
    stage.shapes(list);
    // the notch says what is going on
    if (say) { say[1] -= dt; if (say[1] <= 0) say = null; } if (sec !== frameWas.sec) { if (frameWas.sec != null) sound(sec > frameWas.sec ? 'whoosh' : 'sink'); frameWas.sec = sec; frameWas.at = ms; } const fresh = ms - frameWas.at! < 3200;
    if (ang < 2 !== frameWas.shut) { if (frameWas.shut != null && t > 8 && t < 9.5) sound('lid'); frameWas.shut = ang < 2; } const mOn = t > 8.8 && t < 9.9; if (mOn && !frameWas.mon) sound('on'); frameWas.mon = mOn; const pst = at(6) > 0.74; if (pst !== frameWas.pst && t > 11.9 && t < 13.2) sound('riffle'); frameWas.pst = pst;
    ui.status(say ? { k: 'say', ic: 'copy', t: say[0], v: '', c: '#ffb020' } : sec === 1 ? (pad.act ? { k: 'draw', ic: 'draw', t: pad.done ? 'Screenshot' : 'Circle', v: pad.done ? 'Saved' : 'Drawing', c: '#ffb020' } : pad.edge ? (pad.edge === 'top' ? { k: 'trk', ic: 'pad', t: 'Track', v: pad.song, c: '#ffb020' } : { k: 'e' + pad.edge, ic: pad.edge === 'right' ? 'vol' : 'pad', t: EDGES[pad.edge][0], v: '', m: { right: pad.vol, left: pad.light, bottom: pad.seek }[pad.edge], c: '#fff' }) : { k: 'pad', ic: 'pad', t: 'Control pad', v: PADS[Math.max(0, pad.hot)][1].split(' ')[0], c: '#ff5a1f' }) : sec === 2 ? { k: 'snap', ic: 'snap', t: 'Snapped', v: NAMES[Math.max(0, lay)], c: '#6cc4ff' } : sec === 4 ? (t > 8.8 ? { k: 'ext', ic: 'screen', t: 'External display', v: '4K', c: '#ffb020' } : { k: 'lid', ic: 'lid', t: 'Lid', v: Math.round(ang) + '°', m: ang / 180, c: '#6cc4ff' }) : sec === 5 ? { k: 'slap', ic: 'hand', t: slaps === 1 ? '1 slap' : slaps + ' slaps', v: (1.2 + ((slaps * 0.73) % 2.4)).toFixed(1) + ' g', c: '#ff5a1f' } : sec === 6 ? { k: 'cl', ic: 'copy', t: 'Clipboard', v: ((n) => (n === 1 ? '1 item' : n + ' items'))(COPIES.filter((s) => p > s + STEP * 0.72).length), c: '#ffb020' } : sec === 7 ? { k: 'sto', ic: 'shelf', t: `${gig} GB free`, v: '', m: gig / 494, c: '#ffb020' } : sec === 8 ? { k: 'wid', ic: 'tools', t: t < 16.62 ? 'Menu bar' : 'Widgets', v: t < 16.62 ? MENUS[Math.max(0, mAt)][1] : '43', c: '#6cc4ff' } : sec === 9 ? { k: 'all', ic: 'grid', t: TOOLS[Math.max(0, tool)][0].toLowerCase().replace(/^./, (c) => c.toUpperCase()), v: `${tool + 1} of ${TOOLS.length}`, c: '#6cc4ff' } : sec === 10 && t > 20.6 ? { k: 'plug', ic: 'bolt', t: 'Plugged in', v: '140 W', c: '#ffb020' } : null);
    if (big < 0.995) stage.render(now, letters);
    ui.step(ms, dt, cv);
  }
  if (location.search.includes('dbg')) window.__t = { stage, mac, film: (v: number) => (ft = v) };
  const soon = (p: Promise<PromiseSettledResult<void>[]>, ms: number) => Promise.race([p, new Promise((r) => setTimeout(r, ms))]); // a slow connection does not hold the page for long
  Promise.allSettled([document.fonts.load('900 40px Archivo'), soon(Promise.allSettled([...$$('main img'), icon].map((im) => { (im as HTMLImageElement).loading = 'eager'; return (im as HTMLImageElement).decode(); })), 3000)]).then(() => requestAnimationFrame(frame));
}
