/* What our own code keeps on an element of the page, so it can find it again. */
export {};
declare global {
  interface HTMLElement {
    _k?: number;
    _t?: { name: string; by: string; beat: number; chords: number[][]; c: string[] };
    _v?: number;
    _h?: string;
  }
}
