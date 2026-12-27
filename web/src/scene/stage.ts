// The stage: one fixed canvas with the floor, the giant words, the MacBook and, over it all, liquid glass.
// Pass A: floor, words, devices. Pass B (only for the opening): the glass letters, bending A.
// Last pass: every glass element of the page is a rounded shape here. Shapes near each other melt together,
// and what is under them is bent at the rim, split a little into colours, and lit from above.
import type { Cut, DrawnLetter, Floor, FloorLayer, FloorUniforms, GlassLetter, GlassPose, GlassShape, Glyph, Letter, Point, Pose, WordEntrance, WordExit, WordPlace } from '../models/scene';
import * as THREE from 'three';
import { SVGLoader } from 'three/examples/jsm/loaders/SVGLoader.js';
import { toCreasedNormals } from 'three/examples/jsm/utils/BufferGeometryUtils.js';
import { RoomEnvironment } from 'three/examples/jsm/environments/RoomEnvironment.js';
import GLYPHS from './glyphs.json';

export const FOV = 26, DIST = 100, MAXG = 12;
const FULL = 'varying vec2 vUv;void main(){vUv=position.xy*.5+.5;gl_Position=vec4(position.xy,0.,1.);}';
const lin = (hex: string) => new THREE.Color(hex);

/* ---------- the floor ---------- */
const FLOOR = /* glsl */`
precision highp float;varying vec2 vUv;
uniform vec3 a[4],b[4],c[4];uniform float la,lb,lc,wipe,t,asp,dim;uniform vec3 ring;uniform vec2 ptr;
vec3 liquid(vec2 p,vec3 k[4],float l){
  vec2 q=p*vec2(asp,1.)*1.15;q+=(ptr-.5)*.12;
  q+=.42*vec2(sin(q.y*2.1+t*.16),cos(q.x*1.7-t*.13));
  q+=.26*vec2(sin(q.y*3.3-t*.21+1.7),cos(q.x*3.1+t*.17+.6));
  q+=.12*vec2(sin(q.y*6.1+t*.3),cos(q.x*5.7-t*.26));
  float m=.5+.5*sin(q.x*1.9+q.y*2.6),n=.5+.5*sin(q.x*2.7-q.y*1.5+2.2),o=.5+.5*sin(q.y*3.7+q.x*.8+4.);
  vec3 r=mix(k[0],k[1],smoothstep(.12,.88,m));r=mix(r,k[2],smoothstep(.5,1.,n)*.6);float z=smoothstep(.55,.95,o)*smoothstep(.15,.7,1.-m);r=mix(r,k[2],smoothstep(0.,.5,z));r=mix(r,k[3],smoothstep(.38,1.,z));
  float ridge=pow(1.-abs(2.*m-1.),7.)*.10+pow(1.-abs(2.*n-1.),9.)*.08;
  return mix(k[0],r*(1.+ridge*2.6)+ridge*.12,l);
}
void main(){
  vec3 col=liquid(vUv,a,la)*dim;
  // a slap throws a new colour out in a ring
  if(ring.z>0.){float d=length((vUv-ring.xy)*vec2(asp,1.));float an=atan(vUv.y-ring.y,(vUv.x-ring.x)*asp);
    d+=.03*sin(an*9.+t*3.)*smoothstep(0.,.5,ring.z)+.02*sin(an*17.);col=mix(col,liquid(vUv,c,lc),1.-smoothstep(-.002,.002,d-ring.z));}
  // the next floor rises like a liquid
  float edge=wipe*1.24-.12+.045*sin(vUv.x*7.+t*1.1)*sin(wipe*3.1416)+.03*sin(vUv.x*15.-t*1.6)*sin(wipe*3.1416);
  float w=1.-smoothstep(-.0012,.0012,vUv.y-edge);if(wipe<=0.)w=0.;
  if(w>0.)col=mix(col,liquid(vUv,b,lb),w);
  gl_FragColor=vec4(col,1.);
}`;

/* ---------- the last pass ---------- */
const FINAL = /* glsl */`
precision highp float;varying vec2 vUv;uniform sampler2D src;uniform vec2 res;uniform float t,dpr;
uniform vec4 g[${MAXG}],h[${MAXG}];uniform int n;uniform vec4 shock;
float box(vec2 p,vec2 b,float r){vec2 q=abs(p)-b+r;return min(max(q.x,q.y),0.)+length(max(q,0.))-r;}
float smin(float a,float b,float k){float x=max(k-abs(a-b),0.)/k;return min(a,b)-x*x*k*.25;}
float field(vec2 p){float d=1e5;for(int i=0;i<${MAXG};i++){if(i>=n)break;d=smin(d,box(p-g[i].xy,g[i].zw,h[i].x),34.*dpr);}return d;}
vec3 tone(vec3 c){c=max(c,0.);c=mix(c,.78+.22*tanh((c-.78)/.22),step(.78,c));return mix(c*12.92,1.055*pow(c,vec3(1./2.4))-.055,step(.0031308,c));}
float hash(vec2 p){return fract(sin(dot(p,vec2(12.9898,78.233)))*43758.5453);}
void main(){
  vec2 p=vUv*res;vec2 uv=vUv;
  if(shock.z>0.){vec2 q=(vUv-shock.xy)*vec2(res.x/res.y,1.);float d=length(q),r=shock.z*1.7,w=exp(-pow((d-r)*9.,2.))*shock.w*(1.-shock.z);uv-=normalize(q+1e-5)*w*vec2(res.y/res.x,1.)*.11;}
  float d=field(p);vec3 col;
  if(d>42.*dpr||n==0){col=textureLod(src,uv,0.).rgb;}
  else{
    float e=1.5*dpr;vec2 nr=vec2(field(p+vec2(e,0.))-field(p-vec2(e,0.)),field(p+vec2(0.,e))-field(p-vec2(0.,e)));nr/=max(length(nr),1e-4);
    // which shape are we in: its tint, its frost, its lens
    vec3 look=vec3(0.);float sum=0.;float bev=22.*dpr;vec2 c0=p;float bw=0.;
    for(int i=0;i<${MAXG};i++){if(i>=n)break;float di=box(p-g[i].xy,g[i].zw,h[i].x);float w=exp(-max(di,0.)/(9.*dpr)-(di<0.?0.:.0));look+=h[i].yzw*w;sum+=w;if(w>bw){bw=w;c0=g[i].xy;bev=clamp(min(g[i].z,g[i].w)*.62,9.*dpr,34.*dpr);}}
    look/=max(sum,1e-4);
    float a=1.-smoothstep(-.75*dpr,.75*dpr,d);
    vec3 under=textureLod(src,uv,0.).rgb;
    float sh=exp(-max(d,0.)/(13.*dpr))*.20*smoothstep(-1.,1.,p.y>0.?1.:0.);
    under*=1.-sh*(1.-a);
    float k=clamp(1.+d/bev,0.,1.);float lens=1.-sqrt(max(1.-k*k,0.));
    float zoom=look.z;vec2 mag=(c0-p)*zoom*(1.-k*k)*.32;
    vec2 off=-nr*lens*bev*1.55+mag;float lod=look.y;
    vec3 gl;gl.r=textureLod(src,uv+off*1.10/res,lod).r;gl.g=textureLod(src,uv+off/res,lod).g;gl.b=textureLod(src,uv+off*.90/res,lod).b;
    // tint: above zero milky, below zero smoky
    float ti=look.x;gl=ti>0.?mix(gl,vec3(1.),ti):mix(gl,vec3(.012,.013,.015),-ti);
    float up=dot(nr,normalize(vec2(-.45,.9)));
    float line=smoothstep(-2.6*dpr,-.6*dpr,d)*(1.-smoothstep(-.6*dpr,.6*dpr,d));
    gl+=line*(pow(max(up,0.),1.6)*.85+pow(max(-up,0.),3.)*.5+.10);
    gl+=pow(k,5.)*max(up,0.)*.16;gl*=1.-pow(k,4.)*max(-up,0.)*.10;
    col=mix(under,gl,a);
  }
  col=tone(col);col+=(hash(floor(p/max(dpr*.75,1.))+floor(t*24.)*.37)-.5)*.042;gl_FragColor=vec4(col,1.);
}`;

/* ---------- the glass letters ---------- */
const LV = 'varying vec3 vN,vP;varying vec4 vC;void main(){vN=normalize(normalMatrix*normal);vec4 m=modelViewMatrix*vec4(position,1.);vP=position;vC=projectionMatrix*m;gl_Position=vC;}';
const LF = /* glsl */`
precision highp float;varying vec3 vN,vP;varying vec4 vC;uniform sampler2D src;uniform float t,seed,press;uniform vec2 res;
void main(){
  vec3 n=normalize(vN);vec2 uv=vC.xy/vC.w*.5+.5;
  // the face is not quite flat: poured, not cut
  vec2 q=vP.xy*5.+seed*3.7;vec2 wv=vec2(sin(q.y*1.6+t*.5)+.6*sin(q.x*2.3-t*.4),cos(q.x*1.5-t*.45)+.6*cos(q.y*2.1+t*.35));
  vec3 m=normalize(n+vec3(wv*.10*n.z*n.z,0.));
  float f=pow(1.-clamp(n.z,0.,1.),2.2);
  vec2 off=m.xy*(.075+.05*press)*vec2(res.y/res.x,1.)*-1.;float lod=.6+f*2.2;
  vec3 c;c.r=textureLod(src,uv+off*1.22,lod).r;c.g=textureLod(src,uv+off,lod).g;c.b=textureLod(src,uv+off*.78,lod).b;
  c=mix(c,vec3(1.,.985,.96),.30+.12*press);
  // a bright room above and behind, a dark floor under
  vec3 r=reflect(vec3(0.,0.,-1.),m);float sky=smoothstep(.05,.95,r.y);float strip=smoothstep(.55,.62,r.y)*(1.-smoothstep(.80,.88,r.y));
  c+=vec3(1.,.985,.96)*(strip*.9+sky*.18)*(.25+f);c+=vec3(1.)*pow(max(dot(m,normalize(vec3(-.5,.72,.5))),0.),46.)*1.25;c+=vec3(1.,.86,.7)*pow(max(dot(m,normalize(vec3(.7,-.5,.5))),0.),24.)*.32;
  c*=1.-f*.55*smoothstep(.25,-.7,r.y);
  gl_FragColor=vec4(min(c,vec3(1.25)),1.);
}`;

/* ---------- letters ---------- */
const CUTS = GLYPHS as unknown as { cap: number } & Record<Cut, Partial<Record<string, Glyph>>>;
let cut: Cut = 'g'; // wide letters, or the narrow cut on tall screens
const shapes: Partial<Record<string, THREE.Shape[]>> = {}, flat: Partial<Record<string, THREE.ShapeGeometry>> = {};
const glyphShapes = (ch: string) => (shapes[cut + ch] ??= (() => {
  const d = CUTS[cut][ch]?.[1]; if (!d) return [];
  const out = [];
  for (const p of new SVGLoader().parse(`<svg xmlns="http://www.w3.org/2000/svg"><path d="${d}"/></svg>`).paths) out.push(...SVGLoader.createShapes(p));
  return out;
})());
export const flatGeo = (ch: string) => (flat[cut + ch] ??= new THREE.ShapeGeometry(glyphShapes(ch), 14));
export const adv = (ch: string) => (ch === ' ' ? 0.24 : (CUTS[cut][ch]?.[0] ?? 0.5));
const TRACK = -0.035;
export const CAP = GLYPHS.cap;

/** what a spring moves: a number of a thing, and the same number of its speed */
const spring = <K extends string>(s: { [P in K]: number } & { v: { [P in K]: number } }, k: K, target: number, dt: number, K = 190, C = 15) => { s.v[k] += ((target - s[k]) * K - s.v[k] * C) * dt; (s as Record<K, number>)[k] += s.v[k] * dt; };
const ZERO = { x: 0, y: 0, r: 0, sx: 1, sy: 1 };

/** A giant word behind the MacBook. Every letter is its own thing: it can fall in, be pressed, be thrown. */
export class Word {
  declare stage: Stage;
  declare root: THREE.Group<THREE.Object3DEventMap>;
  declare mat: THREE.MeshBasicMaterial;
  declare letters: Letter[];
  declare text: string | null;
  declare state: string;
  declare shift: number;
  declare opt: { w?: number; h?: number; x?: number; y?: number };
  declare order: number;
  declare em: number;
  declare width: number;
 
  constructor(stage: Stage, color = '#fff') {
    this.stage = stage; this.root = new THREE.Group(); this.mat = new THREE.MeshBasicMaterial({ color, depthTest: false, depthWrite: false, side: THREE.DoubleSide });
    this.letters = []; this.text = null; this.state = 'off'; this.shift = 0; this.opt = {}; this.order = -500;
    stage.words.add(this.root); this.root.visible = false; stage.wordList.push(this);
  }
  /** o: { w: share of the width to fill, h: most cap height as a share of the height, x, y: centre } */
  set(text: string, o = this.opt) {
    this.opt = { w: 0.94, h: 0.5, x: 0, y: 0, ...o }; this.text = text; this.root.clear(); this.letters = [];
    for (const ch of text) { if (ch === ' ') { this.letters.push({ gap: true, ch }); continue; }
      const m = new THREE.Mesh(flatGeo(ch), this.mat); m.renderOrder = this.order; m.frustumCulled = false; this.root.add(m);
      this.letters.push({ ch, m, x: 0, y: 0, r: 0, sx: 1, sy: 1, v: { x: 0, y: 0, r: 0, sx: 0, sy: 0 }, to: { ...ZERO }, wait: 0, press: 0 } as Partial<DrawnLetter> as DrawnLetter); }
    this.layout(); return this;
  }
  layout() {
    if (!this.letters.length) return;
    const { asp } = this.stage, o = this.opt; let w = 0;
    this.letters.forEach((l, i) => { l.ax = w; w += adv(l.ch) + (i < this.letters.length - 1 ? TRACK : 0); });
    this.em = Math.min(o.w! / w, (o.h! / asp) / CAP); this.width = w * this.em;
    const x0 = (o.x || 0) - this.width / 2, y0 = (o.y || 0) / asp - (CAP * this.em) / 2;
    for (const l of this.letters) if (!l.gap) { l.bx = x0 + (l.ax + adv(l.ch) / 2) * this.em; l.by = y0; }
  }
  color(c: THREE.Color | string) { this.mat.color.set(c); return this; }
  enter(mode: WordEntrance = 'rise', step = 0.045) {
    this.state = 'on'; this.root.visible = true; const H = 1 / this.stage.asp;
    this.letters.filter((l) => !l.gap).forEach((l, i, a) => {
      const s = { ...ZERO }, rnd = Math.random() - 0.5, mid = i - (a.length - 1) / 2;
      if (mode === 'rise') { s.y = -H * 1.1; s.r = rnd * 0.8; }
      if (mode === 'drop') { s.y = H * 1.2; s.r = rnd * 1.4; }
      if (mode === 'squash') { s.sy = 0; s.sx = 1.5; }
      if (mode === 'slam') { s.x = mid < 0 ? -1.2 : 1.2; s.sx = 1.6; }
      if (mode === 'wide') { s.sx = 0; }
      if (mode === 'fromRight' || mode === 'fromLeft') { s.x = mode === 'fromRight' ? 1.25 : -1.25; s.sx = 1.25; }
      Object.assign(l, s, { v: { x: 0, y: 0, r: 0, sx: 0, sy: 0 }, to: { ...ZERO }, wait: i * step });
    });
    return this;
  }
  /** dir: 1 up, -1 down; or swiped off to a side: 'left', 'right' */
  leave(dir: number | string = 1) {
    if (this.state !== 'on') return; this.state = 'out'; const H = 1 / this.stage.asp;
    this.letters.forEach((l, i) => { if (!l.gap && typeof dir === 'string') { l.wait = (dir === 'left' ? i : this.letters.length - 1 - i) * 0.03; l.to = { ...ZERO, x: dir === 'left' ? -1.5 : 1.5, sx: 1.2 }; } else if (!l.gap) { l.wait = i * 0.02; l.to = { ...ZERO, y: (dir as number) * H * 1.25, r: (Math.random() - 0.5) * 0.9 }; } });
  }
  hide() { this.state = 'off'; this.root.visible = false; }
  /** throw the letters, away from a point (in width units) */
  kick(px: number, py: number, f = 1) { for (const l of this.letters) if (!l.gap) { const dx = l.bx - px, dy = l.by - py, d = Math.hypot(dx, dy) + 0.12; l.v.x += (dx / d) * f * 1.1 / (0.5 + d); l.v.y += (0.5 + Math.random() * 0.8) * f * 1.5; l.v.r += (Math.random() - 0.5) * f * 26; l.v.sy += (Math.random() - 0.5) * 8 * f; } }
  step(dt: number, ptr: { x: number; y: number } | null) {
    if (this.state === 'off') return; let far = true; const e = this.em;
    for (const l of this.letters) { if (l.gap) continue;
      if (l.wait > 0) { l.wait -= dt; far = false; } else {
        const near = ptr && this.state === 'on' ? Math.max(0, 1 - Math.hypot(ptr.x - l.bx, (ptr.y - l.by - this.shift - CAP * e * 0.5) * 0.8) / (e * 0.75)) : 0;
        l.press += (near - l.press) * Math.min(1, dt * 12);
        spring(l, 'x', l.to.x, dt); spring(l, 'y', l.to.y, dt); spring(l, 'r', l.to.r, dt, 150, 11);
        spring(l, 'sx', l.to.sx + l.press * 0.05, dt, 320, 17); spring(l, 'sy', l.to.sy - l.press * 0.2, dt, 320, 15);
        if (this.state === 'out' && Math.abs(l.y) + Math.abs(l.x) < (Math.abs(l.to.y) + Math.abs(l.to.x)) * 0.9) far = false; }
      const m = l.m, a = adv(l.ch), c = Math.cos(l.r), s = Math.sin(l.r), ox = -a / 2 * e * l.sx, oy = -CAP * e / 2 * Math.max(0.2, l.sy);
      m.position.set(l.bx + l.x + ox * c - oy * s, l.by + l.y + this.shift + CAP * e / 2 * Math.max(0.2, l.sy) + ox * s + oy * c, 0);
      m.rotation.z = l.r; m.scale.set(e * l.sx, e * Math.max(0.0001, l.sy), 1);
    }
    if (this.state === 'out' && far) this.hide();
  }
}

/** The opening word, poured in glass. */
class GlassWord {
  declare stage: Stage;
  declare root: THREE.Group<THREE.Object3DEventMap>;
  declare text: string;
  declare open: number;
  declare cut: string;
  declare letters: GlassLetter[];
  declare o: { w: number; h: number; y: number };
  declare em: number;
 
  constructor(stage: Stage, text: string) {
    this.stage = stage; this.root = new THREE.Group(); this.text = text; this.open = 0; stage.glass.add(this.root); this.build();
  }
  build() {
    const u = this.stage.letterU; this.cut = cut; this.root.clear(); this.letters = [];
    [...this.text].forEach((ch, i) => {
      let geo: THREE.BufferGeometry = new THREE.ExtrudeGeometry(glyphShapes(ch), { depth: 0.1, bevelEnabled: true, bevelThickness: 0.075, bevelSize: 0.034, bevelOffset: -0.02, bevelSegments: 9, curveSegments: 16 });
      geo.translate(-adv(ch) / 2, -CAP / 2, -0.05); geo = toCreasedNormals(geo, 0.7);
      const mat = new THREE.ShaderMaterial({ vertexShader: LV, fragmentShader: LF, uniforms: { ...u, seed: { value: i }, press: { value: 0 } } });
      const m = new THREE.Mesh(geo, mat); m.frustumCulled = false; this.root.add(m);
      this.letters.push({ ch, m, x: 0, y: -1, z: 0, rx: 0, ry: 0, r: 0, p: 0, v: { x: 0, y: 0, z: 0, rx: 0, ry: 0, r: 0, p: 0 }, wait: 0.25 + i * 0.07 } as GlassLetter);
    });
  }
  layout(o: { w: number; h: number; y: number }) { if (this.cut !== cut) this.build(); this.o = o; const { asp } = this.stage; let w = 0; this.letters.forEach((l, i) => { l.ax = w; w += adv(l.ch) + (i < this.letters.length - 1 ? 0.015 : 0); });
    this.em = Math.min(o.w / w, (o.h / asp) / CAP); for (const l of this.letters) { l.bx = (l.ax + adv(l.ch) / 2 - w / 2) * this.em; l.by = o.y / asp; } }
  hit(p: { x: number; y: number }) { for (const [i, l] of this.letters.entries()) if (Math.abs(p.x - l.bx) < adv(l.ch) * this.em * 0.5 && Math.abs(p.y - l.by) < CAP * this.em * 0.6) return i; return -1; }
  tap(i: number) { this.letters.forEach((l, j) => { const d = Math.abs(i - j); setTimeout(() => { l.v.z -= 1.5 / (1 + d * 0.5); l.v.rx += (j === i ? 9 : 5) / (1 + d * 0.4); }, d * 55); }); }
  step(dt: number, t: number, ptr: { x: number; y: number }) {
    const n = this.letters.length, o = this.open, e = this.em;
    this.letters.forEach((l, i) => { if (l.wait > 0) { l.wait -= dt; l.m.visible = false; return; } l.m.visible = true;
      const near = ptr ? Math.max(0, 1 - Math.hypot(ptr.x - l.bx, ptr.y - l.by) / (e * 0.95)) : 0, mid = (i - (n - 1) / 2) / (n / 2);
      const dx = ptr ? (ptr.x - l.bx) / e : 0, dy = ptr ? (ptr.y - l.by) / e : 0;
      spring(l, 'x', mid * o * 0.75, dt, 120, 13); spring(l, 'y', Math.sin(t * 0.8 + i * 0.7) * 0.004 - Math.abs(mid) * o * 0.12 - o * 0.1, dt, 130, 12);
      spring(l, 'z', -near * 0.085 + o * 0.35, dt, 260, 13); spring(l, 'rx', dy * near * 0.55 + o * 0.5 * (i % 2 ? 1 : -1), dt, 200, 11);
      spring(l, 'ry', -dx * near * 0.6 - mid * o * 1.2 + Math.sin(t * 0.5 + i) * 0.035, dt, 200, 11); spring(l, 'r', mid * o * -0.7, dt, 120, 12);
      l.p += (near - l.p) * Math.min(1, dt * 10); l.m.material.uniforms.press.value = l.p;
      l.m.position.set(l.bx + l.x, l.by + l.y, l.z); l.m.rotation.set(l.rx, l.ry, l.r); l.m.scale.setScalar(e); });
  }
}

export class Stage {
  declare r: THREE.WebGLRenderer;
  declare scene: THREE.Scene;
  declare glass: THREE.Scene;
  declare post: THREE.Scene;
  declare cam: THREE.PerspectiveCamera;
  declare flatCam: THREE.Camera;
  declare key: THREE.DirectionalLight;
  declare rim: THREE.DirectionalLight;
  declare words: THREE.Group<THREE.Object3DEventMap>;
  declare wordList: Word[];
  declare f: FloorUniforms;
  declare A: THREE.WebGLRenderTarget<THREE.Texture>;
  declare B: THREE.WebGLRenderTarget<THREE.Texture>;
  declare u: { src: { value: THREE.Texture | null }; res: { value: THREE.Vector2 }; t: { value: number }; dpr: { value: number }; n: { value: number }; shock: { value: THREE.Vector4 }; g: { value: THREE.Vector4[] }; h: { value: THREE.Vector4[] } };
  declare letterU: { src: { value: THREE.Texture }; t: { value: number }; res: { value: THREE.Vector2 } };
  declare title: GlassWord;
  declare quality: number;
  declare slow: number;
  declare w: number;
  declare h: number;
  declare dpr: number;
  declare asp: number;
  declare vh: number;
  declare vw: number;
 
  constructor(canvas: HTMLElement) {
    const r = (this.r = new THREE.WebGLRenderer({ canvas, antialias: false, alpha: false, powerPreference: 'high-performance', stencil: false }));
    r.toneMapping = THREE.NoToneMapping; r.autoClear = false; r.info.autoReset = false;
    this.scene = new THREE.Scene(); this.glass = new THREE.Scene(); this.post = new THREE.Scene();
    this.cam = new THREE.PerspectiveCamera(FOV, 1, 10, 260); this.cam.position.z = DIST; this.flatCam = new THREE.Camera();
    this.scene.environment = new THREE.PMREMGenerator(r).fromScene(new RoomEnvironment(), 0.04).texture; this.scene.environmentIntensity = 0.62;
    const key = (this.key = new THREE.DirectionalLight(0xffffff, 1.5)); key.position.set(-30, 50, 45);
    const rim = (this.rim = new THREE.DirectionalLight(0xffffff, 1.2)); rim.position.set(40, 12, -40); this.scene.add(key, rim);
    this.words = new THREE.Group(); this.scene.add(this.words); this.wordList = [];
    const cols = () => ({ value: [0, 0, 0, 0].map(() => new THREE.Color(0)) });
    this.f = { a: cols(), b: cols(), c: cols(), la: { value: 1 }, lb: { value: 1 }, lc: { value: 1 }, wipe: { value: 0 }, t: { value: 0 }, asp: { value: 1 }, dim: { value: 1 }, ring: { value: new THREE.Vector3() }, ptr: { value: new THREE.Vector2(0.5, 0.5) } };
    const quad = new THREE.BufferGeometry(); quad.setAttribute('position', new THREE.BufferAttribute(new Float32Array([-1, -1, 0, 3, -1, 0, -1, 3, 0]), 3));
    const floor = new THREE.Mesh(quad, new THREE.ShaderMaterial({ vertexShader: FULL, fragmentShader: FLOOR, uniforms: this.f, depthTest: false, depthWrite: false })); floor.frustumCulled = false; floor.renderOrder = -1000; this.scene.add(floor);
    const rt = (s: number) => new THREE.WebGLRenderTarget(4, 4, { type: THREE.HalfFloatType, samples: s, generateMipmaps: true, minFilter: THREE.LinearMipmapLinearFilter });
    this.A = rt(4); this.B = rt(4);
    this.u = { src: { value: null }, res: { value: new THREE.Vector2() }, t: { value: 0 }, dpr: { value: 1 }, n: { value: 0 }, shock: { value: new THREE.Vector4() },
      g: { value: Array.from({ length: MAXG }, () => new THREE.Vector4()) }, h: { value: Array.from({ length: MAXG }, () => new THREE.Vector4()) } };
    const q2 = new THREE.Mesh(quad, new THREE.ShaderMaterial({ vertexShader: FULL, fragmentShader: FINAL, uniforms: this.u, depthTest: false, depthWrite: false })); q2.frustumCulled = false; this.post.add(q2);
    this.letterU = { src: { value: this.A.texture }, t: this.f.t, res: this.u.res };
    const copy = new THREE.Mesh(quad, new THREE.ShaderMaterial({ vertexShader: FULL, fragmentShader: 'varying vec2 vUv;uniform sampler2D src;void main(){gl_FragColor=textureLod(src,vUv,0.);}', uniforms: { src: { value: this.A.texture } }, depthTest: false, depthWrite: false })); copy.frustumCulled = false; copy.renderOrder = -1; this.glass.add(copy);
    this.title = new GlassWord(this, 'TACTILE'); this.quality = 1; this.slow = 0;
  }
  floor(which: FloorLayer, cols: Floor[0], liquid = 1) { cols.forEach((c, i) => this.f[which].value[i].copy(lin(c))); this.f[('l' + which) as `l${FloorLayer}`].value = liquid; }
  resize() {
    // not innerWidth: that counts the scroll bar too
    const w = (this.w = document.documentElement.clientWidth), h = (this.h = innerHeight), dpr = (this.dpr = Math.min(devicePixelRatio || 1, 2) * this.quality);
    this.r.setPixelRatio(dpr); this.r.setSize(w, h, true); const W = Math.floor(w * dpr), H = Math.floor(h * dpr); this.A.setSize(W, H); this.B.setSize(W, H);
    this.asp = w / h; const was = cut; cut = this.asp < 0.8 ? 'n' : 'g'; this.cam.aspect = this.asp; this.cam.updateProjectionMatrix(); this.cam.updateMatrixWorld();
    this.vh = 2 * DIST * Math.tan(THREE.MathUtils.degToRad(FOV / 2)); this.vw = this.vh * this.asp;
    this.words.scale.setScalar(this.vw); this.title.root.scale.setScalar(this.vw);
    this.u.res.value.set(W, H); this.u.dpr.value = dpr; this.f.asp.value = this.asp; this.wordList.forEach((x) => { if (!x.text) return; if (was !== cut) x.set(x.text); else x.layout(); });
  }
  /** a pose is given in shares of the view; the MacBook's own width is its size */
  size(s: number) { return (s * Math.min(this.vw, this.vh * 1.62)) / 31.26; }
  /** list: { x, y, w, h (css px, top-left), r, tint, frost, zoom } */
  shapes(list: GlassShape[]) { const d = this.dpr, n = Math.min(list.length, MAXG); this.u.n.value = n;
    for (let i = 0; i < n; i++) { const s = list[i]; this.u.g.value[i].set((s.x + s.w / 2) * d, (this.h - s.y - s.h / 2) * d, (s.w / 2) * d, (s.h / 2) * d); this.u.h.value[i].set(Math.min(s.r, s.w / 2, s.h / 2) * d, s.tint || 0, s.frost ?? 1, s.zoom || 0); } }
  /** where a point of the scene is on the page, in css px */
  project(v: THREE.Vector3) { v.project(this.cam); return { x: (v.x * 0.5 + 0.5) * this.w, y: (0.5 - v.y * 0.5) * this.h }; }
  render(t: number, letters: boolean) {
    this.f.t.value = t; this.u.t.value = t; const r = this.r;
    r.setRenderTarget(this.A); r.clear(); r.render(this.scene, this.cam);
    if (letters) { r.setRenderTarget(this.B); r.clear(); r.render(this.glass, this.cam); }
    this.u.src.value = (letters ? this.B : this.A).texture; r.setRenderTarget(null); r.render(this.post, this.flatCam); r.info.reset();
  }
}
