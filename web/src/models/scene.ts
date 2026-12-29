/* The shapes of things on the stage: letters, keys, the pad and the glass over the page. */
import type * as THREE from 'three';

/** Where a letter is, or how fast it moves. */
export interface Pose { x: number; y: number; r: number; sx: number; sy: number }
export interface GlassPose { x: number; y: number; z: number; rx: number; ry: number; r: number; p: number }

export type LetterMesh = THREE.Mesh<THREE.BufferGeometry, THREE.MeshBasicMaterial>;
/** A letter's middle in the word before the word is scaled, then its place on the stage. */
interface Placed { ax: number; bx: number; by: number }
/** One letter of a giant word: where it is, how fast it moves, where it goes. */
export interface DrawnLetter extends Pose, Placed {
  ch: string;
  gap?: undefined;
  m: LetterMesh;
  v: Pose;
  to: Pose;
  wait: number;
  press: number;
}
export type Letter = DrawnLetter | { ch: string; gap: true; v?: undefined; ax?: number };
/** One letter of the opening word, poured in glass. */
export interface GlassLetter extends GlassPose, Placed {
  ch: string;
  m: THREE.Mesh<THREE.BufferGeometry, THREE.ShaderMaterial>;
  v: GlassPose;
  wait: number;
}
/** How a word sits: `w` share of the width, `h` most cap height, `x`/`y` its centre. */
export interface WordPlace { w?: number; h?: number; x?: number; y?: number }
export type WordEntrance = 'rise' | 'drop' | 'squash' | 'slam' | 'wide' | 'fromRight' | 'fromLeft';
/** 1 up, -1 down, or swiped off to a side */
export type WordExit = 1 | -1 | 'left' | 'right';

/** A floor: four colours, and how liquid it is. */
export type Floor = [colors: string[], liquid: number];
export type FloorLayer = 'a' | 'b' | 'c';
export interface Uniform<T> { value: T }
export type FloorUniforms = { [name: string]: Uniform<unknown> } & Record<FloorLayer, Uniform<THREE.Color[]>> & Record<`l${FloorLayer}`, Uniform<number>> & {
  wipe: Uniform<number>; t: Uniform<number>; asp: Uniform<number>; dim: Uniform<number>;
  ring: Uniform<THREE.Vector3>; ptr: Uniform<THREE.Vector2>;
};
/** The glyphs in use: the wide cut or the narrow one, each letter's width and outline. */
export type Cut = 'g' | 'n';
export type Glyph = [width: number, path: string];
/** One piece of liquid glass over the page, in css pixels from the top left. */
export interface GlassShape { x: number; y: number; w: number; h: number; r: number; tint: number; frost: number; zoom: number }
export interface Point { x: number; y: number }

/** What is printed on a key. */
export interface Legend {
  /** one centred letter; `small` for the arrows */
  c?: string; small?: boolean;
  /** the shifted symbol over the key's own */
  t?: string; b?: string;
  /** a word or sign on the left or right */
  l?: string; r?: string; text?: string; led?: boolean;
  /** a function key: its picture and its name */
  ic?: string; fn?: string;
  /** a modifier: its sign over its word, `end` for the ones right of the space bar */
  sign?: string; word?: string; end?: boolean;
  touch?: boolean; bar?: boolean; globe?: boolean; arrows?: boolean;
}
export type KeyRow = [width: number, legend: Legend][];
/** A key cap: its centre from the top left of the well, its size and its legend. */
export interface KeyCap { x: number; z: number; w: number; d: number; lg: Legend }
/** How far a key is down, and where it goes. */
export interface KeyPress { v: number; to: number; h?: number }
/** The parts of the MacBook that the page moves. */
export interface MacParts {
  /** the hollow the keyboard lies in */
  well: THREE.Object3D;
  lid: THREE.Group;
  screen: THREE.Mesh;
  pad: THREE.Mesh;
  keys: THREE.InstancedMesh;
  caps: KeyCap[];
  setKey: (i: number, down: number) => void;
  /** which key is at a point of the keyboard, in the Mac's own cm; -1 for none */
  keyAt: (x: number, z: number) => number;
  padZ: number; padY: number; padW: number; padD: number;
  /** the middle of the keyboard's hollow */
  wellZ: number;
}
/** A giant word of the page: when it shows, on which chapter, how it comes and goes. */
export interface PageWord<W> {
  from: number; to: number; sec: number; text: string;
  o: WordPlace; color: string; mode: WordEntrance; step: number; swap?: 'in' | 'out';
  w: W; on?: boolean;
}
export type Edge = 'top' | 'bottom' | 'left' | 'right';

/** The trackpad as a control pad: which cell is hot, and what its sliders say. */
export interface PadFace { hot: number; tapped: number;
  vol: number; light: number; seek: number; song: string;
  edge: string | null;
}
/** The pad while it is used: `act` 0 for the buttons, 1 for drawing, with the line drawn so far. */
export interface PadState extends PadFace {
  act: number; trail: number[][]; done: boolean;
  x: number; y: number; flash?: number;
  /** how far it is open, 0 to 1 */
  k?: number;
}
