// Writes the landing page's MacBook out as plain triangles, for the app's own 3D page. Run by scripts/make_mac_model.sh.
import * as THREE from 'three';
import { BODIES, macbook, materials } from '../src/scene/macbook';

interface Part { name: string; mat: string; lid: boolean; m: number[]; v: number; n: number; i: number; k: number; uv: boolean }
for (const [body, MAC] of Object.entries(BODIES)) {
const mats = materials(), screen = new THREE.MeshBasicMaterial(), mac = macbook(mats, screen, MAC);
const { lid, keys, caps, pad, screen: glass, well } = mac.userData;
lid.rotation.x = 0; mac.updateMatrixWorld(true);
const nameOf = (m: THREE.Material): string => m === screen ? 'screen' : Object.entries(mats).find(([, x]) => x === m)?.[0] ?? ((m as THREE.MeshBasicMaterial).map ? ((m as THREE.MeshBasicMaterial).opacity < 1 ? 'grille' : 'legends') : 'black');
const floats: number[] = [], ints: number[] = [], parts: Part[] = [], pictures: Record<string, string> = {};
const add = (o: THREE.Mesh, name: string, inLid: boolean) => {
  const g = o.geometry, p = g.attributes.position, nn = g.attributes.normal, uv = g.attributes.uv, mat = nameOf(o.material as THREE.Material);
  const map = (o.material as THREE.MeshBasicMaterial).map; if (map) pictures[mat] = (map.image as HTMLCanvasElement).toDataURL('image/png');
  const withUv = mat === 'screen' || mat === 'grille', idx = g.index ? Array.from(g.index.array) : Array.from({ length: p.count }, (_, i) => i);
  parts.push({ name, mat, lid: inLid, m: (inLid ? o.matrix : o.matrixWorld).toArray(), v: floats.length, n: p.count, i: ints.length, k: idx.length, uv: withUv });
  for (let i = 0; i < p.count; i++) { floats.push(p.getX(i), p.getY(i), p.getZ(i), nn.getX(i), nn.getY(i), nn.getZ(i)); if (withUv) floats.push(uv.getX(i), 1 - uv.getY(i)); }
  ints.push(...idx);
};
mac.traverse((o) => {
  const m = o as THREE.Mesh; if (!m.isMesh || m === well) return;
  if (nameOf(m.material as THREE.Material) === 'legends') { pictures.legends = ((m.material as THREE.MeshBasicMaterial).map!.image as HTMLCanvasElement).toDataURL('image/png'); return; }
  add(m, m === keys ? 'key' : m === pad ? 'pad' : m === glass ? 'screen' : '', m.parent === lid);
});
const head = JSON.stringify({ mac: { ...Object.fromEntries(Object.entries(MAC).filter(([, x]) => typeof x === 'number')), PORT: MAC.ports[0][2], WEB: MAC.web ? 1 : 0, wellZ: mac.userData.wellZ, deep: mac.userData.deep }, hinge: lid.position.toArray(), caps: caps.map((c: { x: number; z: number; w: number; d: number }) => [c.x, c.z, c.w, c.d]), padZ: mac.userData.padZ, parts, pictures });
const text = new TextEncoder().encode(head), pad4 = (4 - (text.length % 4)) % 4, size = 16 + text.length + pad4 + floats.length * 4 + ints.length * 4;
const out = new DataView(new ArrayBuffer(size)); let at = 0; const u32 = (x: number) => { out.setUint32(at, x, true); at += 4; };
u32(0x3343414d); u32(text.length + pad4); u32(floats.length); u32(ints.length);
text.forEach((b) => out.setUint8(at++, b)); for (let i = 0; i < pad4; i++) out.setUint8(at++, 32);
floats.forEach((f) => { out.setFloat32(at, f, true); at += 4; }); ints.forEach(u32);
let s = ''; new Uint8Array(out.buffer).forEach((b) => { s += String.fromCharCode(b); });
document.body.append(`MODEL:${body}:${btoa(s)}:END\n`);
}
