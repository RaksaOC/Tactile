#!/usr/bin/env python3
"""Reads the app's own pages and writes down every setting on them, for the search in the sidebar.

Each `case .page: SomePage(` of MainWindow.swift is followed into its view and the views inside it. Every switch, slider,
picker, button, field and heading with a written name lands in Sources/Tactile/App/SearchIndex.swift, with its section.
build.sh runs this, so a new switch can be found as soon as it exists. `--check` only says whether the file is up to date."""
import glob, re, sys
ROOT = __file__.rsplit('/scripts/', 1)[0] if '/scripts/' in __file__ else '.'
SRC, OUT = ROOT + '/Sources/Tactile', ROOT + '/Sources/Tactile/App/SearchIndex.swift'
SKIP = {'PageForm', 'Hero', 'DashboardPage', 'MacPage', 'LibraryPage', 'ActionEditor', 'PageFloor', 'Footnote', 'PlaceTabs', 'Pill', 'Page', 'BigValue'}
CONTROLS = 'Toggle|Section|Picker|ChipPicker|Chips|HueRow|SliderRow|Button|Stepper|LabeledContent|TextField|HeroButton|DisclosureGroup|ActionEditor|DatePicker|ColorPicker|Label|Text|Footnote|HeroLine|Link|SecureField'
# says something only under a heading
BARE = {'sound', 'speed', 'strength', 'after', 'text', 'name', 'device', 'message', 'key'}
DULL = {'button', 'try it', 'check', 'show me', 'allow…', 'ok', 'stop', 'start', 'play', 'show', 'remove', 'cancel', 'add', 'done', 'open', 'choose…', 'now', 'delete', 'close', 'off', 'on', 'save', 'retry', 'back', 'next', 'again', 'yes', 'no'}

def blank(s):
    """The code with comments gone and the insides of strings kept aside, same length."""
    out, i, n = list(s), 0, len(s)
    while i < n:
        if s.startswith('//', i):
            j = s.find('\n', i); j = n if j < 0 else j
            out[i:j] = ' ' * (j - i); i = j
        elif s.startswith('/*', i):
            j = s.find('*/', i) + 2; out[i:j] = [c if c == '\n' else ' ' for c in s[i:j]]; i = j
        elif s[i] == '"':
            three = s.startswith('"""', i); q = '"""' if three else '"'; j = i + len(q); depth = 0
            while j < n:
                if s.startswith('\\(', j): depth += 1; j += 2; continue
                if s[j] == '\\': j += 2; continue
                if depth:
                    if s[j] == '"':   # a string inside an interpolation
                        j += 1
                        while j < n and s[j] != '"': j += 2 if s[j] == '\\' else 1
                    depth += (s[j] == '(') - (s[j] == ')') if j < n else 0
                    j += 1; continue
                if s.startswith(q, j): break
                j += 1
            out[i + len(q):j] = '_' * (j - i - len(q)); i = j + len(q)
        else: i += 1
    return ''.join(out)

def match(code, i, a='{', b='}'):
    d = 0
    for j in range(i, len(code)):
        if code[j] == a: d += 1
        elif code[j] == b:
            d -= 1
            if not d: return j
    return len(code) - 1

files = {f: open(f).read() for f in sorted(glob.glob(SRC + '/App/*.swift') + glob.glob(SRC + '/Features/**/*.swift', recursive=True)) if f != OUT}
code = {f: blank(s) for f, s in files.items()}
shown = {m for c in code.values() for m in re.findall(r'\bstruct (\w+)[^{\n]*:[^{\n]*\bView\b', c)}
views = {}
for f, c in code.items():
    for m in re.finditer(r'\b(?:struct|extension) (\w+)[^{\n]*\{', c):
        if re.search(r':[^{]*\bView\b', m.group(0)) or m.group(0).startswith('extension') and m.group(1) in shown: views.setdefault(m.group(1), []).append((f, m.end() - 1, match(c, m.end() - 1)))

def literal(f, i):
    """The written part of the string that starts at i, up to the first number or name put into it."""
    s, c = files[f], code[f]
    if c[i] != '"': return None
    j = c.find('"', i + 1); t = s[i + 1:j]
    t = t.split('\\(')[0]
    t = re.sub(r'\\u\{(\w+)\}', lambda m: chr(int(m.group(1), 16)), t).replace('\\"', '"').replace('\\n', ' ')
    return t.strip(' :(·,')

def read(name, home, seen, section, out):
    if name in seen or name in SKIP: return
    seen = seen | {name}
    spots = views.get(name, []); own = [v for v in spots if v[0] == home]
    for f, a, b in own or spots:
        c = code[f]; sections = []
        for m in re.finditer(r'\bSection\b', c[a:b]):   # its reach, and its name in front or behind
            i = a + m.end(); t = None
            if c[i] == '(':
                t = literal(f, i + 1); i = match(c, i, '(', ')') + 1
            k = c.find('{', i, i + 4)
            if k < 0: continue
            e = match(c, k); h = re.match(r'\s*header:\s*\{\s*(?:Text|Label)\("', c[e + 1:e + 400])
            tail = e
            while True:   # header and footer belong to it as well
                x = re.match(r'\s*(?:header|footer):\s*\{', c[tail + 1:tail + 200])
                if not x: break
                tail = match(c, tail + x.end())
            if h: t = literal(f, e + h.end())
            sections.append((k, tail, t or ''))
        def at(i):
            w = [s for s in sections if s[0] <= i <= s[1]]
            return max(w)[2] if w else section
        for m in re.finditer(r'(?<![\w.])(' + CONTROLS + r')\((?:title: |_ )?(?=")|(?<![\w.])([A-Z]\w+)\(|(?<![\w.])(?:Button|Toggle)\([^"()]{1,60}\? (?=")', c[a:b]):
            i = a + m.start()
            if m.group(2):
                if m.group(2) in views and m.group(2) != name: read(m.group(2), f, seen, at(i), out)
                continue
            for q in ([a + m.end()] if m.group(1) else [a + m.end(), c.find('"', c.find('"', a + m.end() + 1) + 1)]):
                t = literal(f, q); kind = m.group(1) or 'Button'
                if not t or len(t) < 3 or t.lower() in DULL or t.lower() in BARE and not at(i) or not re.search(r'[A-Za-z]{2}', t): continue
                if re.fullmatch(r'[%.\d\w]*%[%.\dfd\w]*', t): continue
                if kind in ('Text', 'Footnote', 'Label', 'HeroLine') or len(t) > 90:
                    if len(t) >= 8: out.append(('n', at(i), t))
                else: out.append(('s' if kind == 'Section' else 'c', at(i) if kind != 'Section' else t, t))
        for s in sections:
            if s[2]: out.append(('s', s[2], s[2]))

main = files[SRC + '/App/MainWindow.swift']; lines, seen = [], set()
for page, view in re.findall(r'case \.(\w+): (\w+Page)\(', main):
    out = []; read(view, None, frozenset(), '', out)
    named = {t.lower() for k, _, t in out if k != 'n'}
    for k, s, t in out:
        if k == 'n' and t.lower() in named: continue
        key = (page, k, t.lower())
        if key in seen: continue
        seen.add(key); lines.append('\t'.join([page, k, s, t]).replace('\\', '\\\\'))
text = '// Written by scripts/make_search_index.py. Don\'t change it by hand.\n\nextension SettingIndex {\n    /// page, kind (c a control, s a section, n words around them), section, name\n    static let written = #"""\n' + '\n'.join(l.replace('\\\\', '\\') for l in lines) + '\n"""#\n}\n'
old = open(OUT).read() if glob.glob(OUT) else ''
if '--check' in sys.argv: sys.exit(0 if old == text else 'the search index is old: run scripts/make_search_index.py')
if old != text: open(OUT, 'w').write(text)
print(f'search index: {sum(l.split(chr(9))[1] == "c" for l in lines)} settings, {sum(l.split(chr(9))[1] == "s" for l in lines)} sections, {sum(l.split(chr(9))[1] == "n" for l in lines)} notes')
