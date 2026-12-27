// All the sound is made here, nothing is downloaded: a quiet generated tune with air under it,
// wind that follows the scroll, switches for the keys, and small sounds for what happens.
// Browsers allow none of it before the first click, tap or key.
// On phones a flick scrolls through a lot at once and the small speakers turn air into hiss, so there it leaves out the wind and the swooshes.
import type { Track } from '../models/content';
const TOUCH = matchMedia('(hover: none), (pointer: coarse)').matches;
let ac: AudioContext | null, out: DynamicsCompressorNode, music: GainNode, fx: GainNode, wind: GainNode, windF: BiquadFilterNode, noise: AudioBuffer, ana: AnalyserNode, bins: Uint8Array<ArrayBuffer>, timer: number, next = 0, step = 0, muted = false, playing = true, t0 = 0, pos = 0;
const hz = (n: number) => 440 * Math.pow(2, (n - 69) / 12), R = Math.random;
export const TRACKS: Track[] = [
  { name: 'Dawn', by: 'Tactile', beat: 0.62, chords: [[50, 57, 61, 66], [47, 54, 62, 66], [43, 55, 59, 66], [45, 57, 61, 64]], c: ['#ff5a1f', '#ffe0ae', '#2f9df2'] },
  { name: 'Clear Glass', by: 'Tactile', beat: 0.5, chords: [[52, 59, 63, 68], [49, 56, 64, 68], [45, 57, 61, 68], [47, 59, 63, 66]], c: ['#2596ee', '#eaf8ff', '#ffb020'] },
  { name: 'Lid Shut', by: 'Tactile', beat: 0.8, chords: [[45, 52, 60, 64], [41, 53, 57, 64], [48, 55, 60, 64], [43, 55, 59, 62]], c: ['#0d1a25', '#ff5a1f', '#ffb020'] },
];
export const LENGTH = 96; // seconds a tune runs before the next one
let track = 0;
const env = (g: GainNode, t: number, a: number, v: number, d: number) => { g.gain.setValueAtTime(0.0001, t); g.gain.exponentialRampToValueAtTime(Math.max(v, 0.0002), t + a); g.gain.exponentialRampToValueAtTime(0.0001, t + a + d); };
declare namespace boot { let m: GainNode; let dl: DelayNode; }
function boot() {
  if (ac) return; ac = new AudioContext(); out = ac.createDynamicsCompressor(); const m = (boot.m = ac.createGain()); m.gain.value = muted ? 0 : 1; out.connect(m).connect(ac.destination);
  music = ac.createGain(); music.gain.value = 0.0001; ana = ac.createAnalyser(); ana.fftSize = 256; ana.smoothingTimeConstant = 0.78; bins = new Uint8Array(ana.frequencyBinCount); music.connect(ana); music.connect(out); fx = ac.createGain(); fx.connect(out);
  const dl = (boot.dl = ac.createDelay(1)), fb = ac.createGain(), df = ac.createBiquadFilter(); dl.delayTime.value = 0.41; fb.gain.value = 0.42; df.type = 'lowpass'; df.frequency.value = 1700; dl.connect(df).connect(fb).connect(dl); df.connect(music);
  noise = ac.createBuffer(1, ac.sampleRate * 3, ac.sampleRate); const d = noise.getChannelData(0); let b = 0; for (let i = 0; i < d.length; i++) { const w = R() * 2 - 1; b = (b + 0.02 * w) / 1.02; d[i] = b * 2.6 + w * 0.12; }
  const loop = (g: number, f: number, q: number, type: BiquadFilterType) => { const s = ac!.createBufferSource(), bf = ac!.createBiquadFilter(), gg = ac!.createGain(); s.buffer = noise; s.loop = true; bf.type = type; bf.frequency.value = f; bf.Q.value = q; gg.gain.value = g; s.connect(bf).connect(gg); s.start(0, R() * 2); return [gg, bf] as [GainNode, BiquadFilterNode]; };
  const [air] = loop(TOUCH ? 0.02 : 0.05, 620, 0.2, 'lowpass'); air.connect(out); [wind, windF] = loop(0, 500, 0.9, 'bandpass'); wind.connect(out);
  music.gain.setTargetAtTime(playing ? 0.5 : 0, ac.currentTime, 1.4); next = ac.currentTime + 0.1; t0 = performance.now(); timer = setInterval(tune, 200);
}
function tune() {
  if (ac!.state !== 'running' || document.hidden) return; if (!playing) { next = ac!.currentTime + 0.1; return; }
  const T = TRACKS[track]; if (next < ac!.currentTime - 1) next = ac!.currentTime + 0.05; pos += 0.2; if (pos > LENGTH) skip(1);
  while (next < ac!.currentTime + 0.5) {
    const ch = T.chords[((step / 8) | 0) % T.chords.length], t = next, k = step % 8;
    if (k === 0) ch.forEach((n, i) => [-5, 6].forEach((det) => { const o = ac!.createOscillator(), f = ac!.createBiquadFilter(), g = ac!.createGain(); o.type = i ? 'triangle' : 'sine'; o.frequency.value = hz(n); o.detune.value = det; f.type = 'lowpass'; f.frequency.setValueAtTime(320, t); f.frequency.linearRampToValueAtTime(900, t + T.beat * 4); f.frequency.linearRampToValueAtTime(320, t + T.beat * 9); env(g, t, T.beat * 2.5, i ? 0.034 : 0.07, T.beat * 7); o.connect(f).connect(g).connect(music); o.start(t); o.stop(t + T.beat * 10); }));
    if ([0, 3, 5, 6].includes(k) && R() < 0.72) { const n = ch[1 + ((R() * 3) | 0)] + (R() < 0.5 ? 12 : 24), o = ac!.createOscillator(), g = ac!.createGain(); o.frequency.value = hz(n); env(g, t, 0.012, 0.045, 1.5); o.connect(g); g.connect(music); g.connect(boot.dl); o.start(t); o.stop(t + 1.7); }
    next += T.beat; step++;
  }
}
export const player = { get track() { return TRACKS[track]; }, get pos() { return pos; }, get playing() { return playing && !muted; }, get on() { return !!ac; }, toggle() { boot(); if (muted) { mute(false); playing = true; } else playing = !playing; music.gain.setTargetAtTime(playing ? 0.5 : 0, ac!.currentTime, 0.25); }, skip, seek(k: number) { pos = k * LENGTH; } };
function skip(d: number) { track = (track + d + TRACKS.length) % TRACKS.length; pos = 0; step = 0; }
/** n levels of what is really playing, 0 to 1; null when there is no sound */
export function levels(n: number) { if (!ac || muted || !playing || ac.state !== 'running') return null; ana.getByteFrequencyData(bins); return Array.from({ length: n }, (_, i) => Math.min(1, (bins[1 + Math.floor((i / n) * 9)] / 255) * (0.8 + (i / n) * 1.1))); }
export function mute(v: boolean) { muted = v; if (ac) boot.m.gain.setTargetAtTime(v ? 0 : 1, ac.currentTime, 0.05); onState(); }
export const isMuted = () => muted;
/** the wind of scrolling: v from 0 to 1 */
export function gust(v: number) { if (!ac || TOUCH) return; const t = ac.currentTime; wind.gain.setTargetAtTime(v * v * 0.5, t, 0.08); windF.frequency.setTargetAtTime(260 + v * 1500, t, 0.1); }
const ok = () => ac && !muted && !document.documentElement.classList.contains('boot') && ac.state === 'running' && !document.hidden, last: Record<string, number> = {};
const tone = (f: number, f2: number, d: number, g: number, type: OscillatorType = 'sine', at = 0, a = 0.004) => { const o = ac!.createOscillator(), v = ac!.createGain(), n = ac!.currentTime + at; o.type = type; o.frequency.setValueAtTime(f, n); o.frequency.exponentialRampToValueAtTime(f2, n + d); env(v, n, a, g, d); o.connect(v).connect(fx); o.start(n); o.stop(n + d + 0.05); };
const hiss = (f: number, f2: number, d: number, g: number, q = 1, type: BiquadFilterType = 'bandpass', at = 0, a = 0.004) => { const s = ac!.createBufferSource(), b = ac!.createBiquadFilter(), v = ac!.createGain(), n = ac!.currentTime + at; s.buffer = noise; b.type = type; b.Q.value = q; b.frequency.setValueAtTime(f, n); b.frequency.exponentialRampToValueAtTime(f2, n + a + d); env(v, n, a, g, d); s.connect(b).connect(v).connect(fx); s.start(n, R() * 2); s.stop(n + a + d + 0.05); };
const PENTA = [0, 2, 4, 7, 9], S: Partial<Record<string, (v?: number) => void>> = {
  key: () => { const r = 0.92 + R() * 0.16; hiss(3400 * r, 1800, 0.035, 0.9, 1.1); hiss(900 * r, 500, 0.05, 0.6, 1.4); tone(170 * r, 82, 0.06, 0.16); },
  up: () => { hiss(4300, 3000, 0.022, 0.42, 1.4); tone(300, 210, 0.025, 0.03); },
  space: () => { hiss(1500, 700, 0.07, 1.1, 0.9); tone(120, 58, 0.11, 0.3); },
  // one tooth of the hinge: v is how far the lid is open, 0 to 1
  cog: (v = 1) => { const p = 0.9 + 0.1 * v; hiss(9500, 8200, 0.004, 0.5, 1.6, 'bandpass', 0, 0.0004); for (const [f, d, g] of [[4300, 0.022, 0.05], [6870, 0.016, 0.034], [10400, 0.01, 0.018]]) tone(f * p, f * p * 0.985, d, g, 'sine', 0, 0.0005); },
  tick: () => hiss(5200, 3800, 0.014, 0.35, 2), hover: () => { hiss(2600, 4200, 0.05, 0.16, 1.2); },
  pop: () => tone(330 + R() * 90, 760, 0.07, 0.09), snap: () => { hiss(900, 260, 0.12, 0.6, 0.8); tone(210, 74, 0.13, 0.3); tone(1240, 1240, 0.2, 0.018, 'triangle', 0.03); },
  whoosh: () => hiss(240, 1500, 0.42, 0.55, 0.8, 'bandpass', 0, 0.28), sink: () => hiss(1400, 180, 0.5, 0.5, 0.8, 'bandpass', 0, 0.2),
  word: () => { if (!TOUCH) hiss(380, 1100, 0.16, 0.34, 0.8, 'bandpass', 0, 0.07); tone(96, 52, 0.2, 0.2, 'sine', 0.1); },
  plug: () => { tone(hz(69), hz(69), 0.35, 0.09, 'triangle'); tone(hz(76), hz(76), 0.7, 0.09, 'triangle', 0.13); }, pods: () => [62, 69, 74, 78].forEach((n, i) => tone(hz(n + 12), hz(n + 12), 0.6, 0.05, 'sine', i * 0.07)),
  lid: () => { [[0, 1, 0.9], [0.13, 0.8, 1.25]].forEach(([at, p, g]) => { hiss(5200 * p, 2400 * p, 0.012, 1.5 * g, 2.2, 'bandpass', at, 0.001); hiss(1900 * p, 900 * p, 0.03, 1.1 * g, 1.6, 'bandpass', at + 0.004, 0.001); tone(1500 * p, 620 * p, 0.022, 0.16 * g, 'triangle', at); tone(230 * p, 90 * p, 0.05, 0.26 * g, 'sine', at); }); tone(96, 40, 0.16, 0.34, 'sine', 0.135); }, on: () => [50, 57, 66, 74].forEach((n, i) => tone(hz(n), hz(n), 1.5, 0.06, 'triangle', i * 0.035)),
  smack: () => { hiss(2600, 300, 0.2, 2.2, 0.5, 'lowpass'); tone(190, 38, 0.34, 0.8); }, shutter: () => { hiss(4200, 2400, 0.03, 0.9, 1); hiss(2600, 1600, 0.05, 0.7, 1, 'bandpass', 0.075); }, paper: () => hiss(1900 + R() * 1500, 900, 0.09, 0.36, 0.7), riffle: () => { for (let i = 0; i < 9; i++) hiss(2100 + i * 180, 1200, 0.05, 0.3, 0.8, 'bandpass', i * 0.038); },
}, GAP: Partial<Record<string, number>> = { word: 160, whoosh: 500, sink: 500, tick: 24, cog: 34, pop: 60, snap: 90, hover: 80, lid: 600, on: 900 };
export function sound(k: string, v?: number) { if (TOUCH && (k === 'whoosh' || k === 'sink')) return; if (ac && !muted && ac.state !== 'running' && !document.hidden) { const at = performance.now(); ac.resume()?.then?.(() => performance.now() - at < 250 && ok() && sound(k, v), () => {}); return; } // still waking: play it as soon as it is awake
  if (!ok()) return; const n = performance.now(); if (n - (last[k] || -1e4) < (GAP[k] || 0)) return; last[k] = n; if (k === 'note') { const m = 69 + PENTA[v! % 5] + 12 * ((v! / 5) | 0) - 12; tone(hz(m), hz(m), 0.42, 0.07, 'triangle'); hiss(3800, 2600, 0.02, 0.3, 1.4); } else S[k]!(v); }
// Waking up. A browser lets sound start only inside a click, tap or key, and which of their events count differs from one to the next,
// so every one of them tries. It may also stop the sound by itself (another tab, a call, headphones going), so the next one starts it again.
let heard = false, seenT = -1, seenAt = 0, onState = () => {};
export const audible = () => !!ac && ac.state === 'running' && !muted;
/** was there sound just before the click or key that is being handled? */
export const wasAudible = () => heard;
export const onSound = (fn: () => void) => { onState = fn; fn(); };
const wake = () => { if (!ac || document.hidden || ac.state === 'running') return; ac.resume()?.then?.(() => onState(), () => {}); };
function gesture(e: Event) {
  if (e.type === 'pointerdown' || e.type === 'keydown') heard = audible();
  // running, yet its clock stands still: the output is gone. Start over
  if (ac && ac.state === 'running') { const n = performance.now(); if (seenT === ac.currentTime && n - seenAt > 400) { clearInterval(timer); ac.close(); ac = null; } else if (n - seenAt > 400) { seenT = ac.currentTime; seenAt = n; } }
  if (!ac) { boot(); ac!.onstatechange = () => { onState(); wake(); }; } wake(); onState();
}
['pointerdown', 'pointerup', 'mousedown', 'mouseup', 'touchend', 'click', 'keydown'].forEach((n) => addEventListener(n, gesture, { capture: true, passive: true }));
document.addEventListener('visibilitychange', () => { if (!ac) return; seenT = -1; document.hidden ? ac.suspend() : wake(); });
['focus', 'pageshow'].forEach((n) => addEventListener(n, wake));
