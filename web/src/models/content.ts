/* The shapes of what the page shows: tunes, tools and the notch. */

export interface Track { name: string; by: string; beat: number; chords: number[][]; c: string[] }
export type SoundName =
  | 'key' | 'up' | 'space' | 'cog' | 'tick' | 'hover' | 'pop' | 'snap' | 'whoosh' | 'sink' | 'word' | 'plug' | 'pods'
  | 'lid' | 'on' | 'smack' | 'shutter' | 'paper' | 'riffle' | 'note';

/** One of the 35 tools: the word it shows, a short line, the tile's colour, the drawing. */
export type Tool = [name: string, line: string, color: string, path: string];

export type Rect = [x: number, y: number, w: number, h: number];
/** Something that can be copied in the clipboard scene, and where it goes. */
export interface CopyItem { n: string; k: string; src: Rect; dst: Rect | null; d: (a: number, b: number, w: number, h: number, o?: number) => void }

/** A row of the live numbers: its name, what it says, and how full its bar is. */
export type LiveRow = [name: string, value: string, share: number];
/** What the notch tells beside itself. */
export interface NotchNote { k: string; ic: string; t: string | number; v: string; c: string; m?: number }
export interface NotchPage { chapters: string[][]; mirror: () => boolean; live: () => LiveRow[] }
