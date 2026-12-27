# Turns Archivo (OFL) into plain outlines for the 3D letters: src/glyphs.json
# run: uv run --with fonttools --with brotli fonts/glyphs.py
import json
from fontTools.ttLib import TTFont
from fontTools.varLib.instancer import instantiateVariableFont
from fontTools.pens.svgPathPen import SVGPathPen
from fontTools.pens.transformPen import TransformPen
SRC = 'node_modules/@fontsource-variable/archivo/files/archivo-latin-standard-normal.woff2'
out = {'g': {}, 'n': {}}  # g: wide, n: narrow (phones)
for key, wdth in (('g', 116), ('n', 66)):
  f = instantiateVariableFont(TTFont(SRC), {'wght': 900, 'wdth': wdth})
  gs, cmap, upm = f.getGlyphSet(), f.getBestCmap(), f['head'].unitsPerEm
  out['cap'] = round(f['OS/2'].sCapHeight / upm, 4)
  for ch in 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789.,!?&°%-+/':
      n = cmap.get(ord(ch))
      if not n: print('missing', ch); continue
      p = SVGPathPen(gs, ntos=lambda v: ('%.4f' % v).rstrip('0').rstrip('.'))
      gs[n].draw(TransformPen(p, (1/upm, 0, 0, 1/upm, 0, 0)))
      out[key][ch] = [round(gs[n].width/upm, 4), p.getCommands()]
json.dump(out, open('src/glyphs.json', 'w'), separators=(',', ':'), ensure_ascii=False)
print(len(out['g']), len(out['n']), 'cap', out['cap'])
