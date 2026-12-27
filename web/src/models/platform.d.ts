/* The platform turns these into text by itself; the built-in types only allow text. */
interface Element { setAttribute(name: string, value: string | number | boolean): void }
interface CSSStyleDeclaration { setProperty(name: string, value: string | number | null, priority?: string): void }
interface CanvasText { fillText(text: string | number, x: number, y: number, maxWidth?: number): void; strokeText(text: string | number, x: number, y: number, maxWidth?: number): void }
/* Chrome only, so not in the built-in types. */
interface BatteryManager { readonly level: number }
interface Navigator { getBattery?(): Promise<BatteryManager> }
/* Set by the page itself: what opens it if the 3D can't start. `__t` is for looking at one moment while testing (?dbg). */
interface Window { __open?: () => void; __t?: object }
