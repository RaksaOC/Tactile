// The 24 tools: the word it shows, a short line, the tile's colour, the drawing.
import type { Tool } from '../models/content';
const T='#ff5a1f',A='#f59a00',S='#2a9df0',K='#26292c',G='#7d868d',R='#e8321c';
export const TOOLS: Tool[]=[
['TOUCH','Your trackpad is a control pad',T,'M4 5h16v14H4zM9 5v14M15 5v14M4 12h16'],
['NOTCH','It finally does something',K,'M3 5h18v14H3zM8 5v3.500h8V5'],
['SLAP','Slap it. Things happen',R,'M7 12V6.500a1.500 1.500 0 0 1 3 0V11M10 10V4.500a1.500 1.500 0 0 1 3 0V11M13 10V6a1.500 1.500 0 0 1 3 0v6M16 10a1.500 1.500 0 0 1 3 0v4a6 6 0 0 1-6 6c-4 0-5.500-2-8-6.500 1-1 2.300-.8 3 .5'],
['KNOCK','A secret rhythm runs an action',A,'M5 12h.01M10 12h.01M17 12h.01M5 7v-.01M5 17v.01M10 7v-.01M10 17v.01M17 7v-.01M17 17v.01'],
['HINGE','The lid is a dial',S,'M4 19h16M5 19L9 5h11'],
['CLEAN','Swipe big files away',T,'M4 13h16v6H4zM6 13l2-8h8l2 8M16.500 16.200h.01'],
['SNAP','Windows that know their place',S,'M4 5h16v14H4zM12 5v14M12 12h8'],
['SCROLL','Your mouse, your direction',G,'M7 8a5 5 0 0 1 10 0v8a5 5 0 0 1-10 0zM12 7v4'],
['COPY','Every copy, remembered',T,'M8 8h11v12H8zM5 16V4h11'],
['STATS','CPU, memory and more, up top',K,'M4 20V12M9 20V5M14 20v-9M19 20V8'],
['WIDGETS','Forty-three of them, on your desktop',A,'M4 4h7v7H4zM13 4h7v7h-7zM4 13h16v7H4z'],
['AWAKE','Lid shut, still working',A,'M5 9h11v5a5 5 0 0 1-5 5h-1a5 5 0 0 1-5-5zM16 10h2a2 2 0 0 1 0 4h-2M8 3v2.500M12 3v2.500'],
['QUICK','macOS without the waiting',R,'M13 3L5 13.500h6L10 21l8-11h-6z'],
['ALARM','Move it and it screams',R,'M6 16V11a6 6 0 0 1 12 0v5l2 2H4zM10 21h4'],
['LIGHT','It knows when the room goes dark',A,'M12 8a4 4 0 1 0 0 8 4 4 0 0 0 0-8zM12 2.500v2M12 19.500v2M2.500 12h2M19.500 12h2M5.300 5.300l1.400 1.400M17.300 17.300l1.400 1.400M18.700 5.300l-1.400 1.400M6.700 17.300l-1.400 1.400'],
['WEIGH','Your trackpad is a scale',G,'M4 9h16l-1.500 11h-13zM12 9V4M8 4h8'],
['CLAP','Two claps, one command',T,'M3 12h2M7 8v8M11 4v16M15 8v8M19 10v4'],
['WAVE','A palm to the camera is enough',S,'M4 7h11v10H4zM15 11l5-3v8l-5-3z'],
['TICK','Time you can feel',K,'M12 4a8 8 0 1 0 0 16 8 8 0 0 0 0-16zM12 8v4.500l3 2'],
['PORTS','Every cable, from above',S,'M9 3v5M15 3v5M6.500 8h11v4a5.500 5.500 0 0 1-11 0zM12 17.500V21'],
['POWER','Watts, heat and battery',A,'M3 8h15v8H3zM21 11v2M10.500 9.500L8.500 12h3l-2 2.500'],
['PODS','Left, right and case',G,'M7 4a3.500 3.500 0 0 1 3.500 3.500V20M17 4a3.500 3.500 0 0 0-3.500 3.500V20M7 4a3.500 3.500 0 0 0 0 7M17 4a3.500 3.500 0 0 1 0 7'],
['WI-FI','Walk around, find the best spot',S,'M3 9.500a13 13 0 0 1 18 0M6 13a8.500 8.500 0 0 1 12 0M9 16.300a4.300 4.300 0 0 1 6 0M12 20h.01'],
['DISKS','See every read and write',K,'M4 6h16v12H4zM4 14h16M16.500 16.200h.01'],
];
