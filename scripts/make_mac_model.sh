#!/bin/zsh
# Turns the landing page's MacBook (web/src/scene/macbook.ts) into Resources/Mac, one file for each MacBook. Needs web/node_modules and Chrome.
set -euo pipefail
cd "${0:A:h}/.."
T=$(mktemp -d)
web/node_modules/.bin/esbuild web/model/export.ts --bundle --format=iife --target=es2022 --outfile="$T/export.js" --log-level=warning
print '<!doctype html><meta charset="utf-8"><body><script src="export.js"></script></body>' > "$T/index.html"
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --disable-gpu --allow-file-access-from-files --user-data-dir="$T/chrome" --dump-dom "file://$T/index.html" 2>/dev/null \
  > "$T/out.html"
python3 - "$T/out.html" <<'PY'
import sys, re, base64, zlib, pathlib
out = pathlib.Path("Resources/Mac"); out.mkdir(exist_ok=True)
for name, data in re.findall(r"MODEL:(\w+):(.*?):END", open(sys.argv[1]).read(), re.S):
    c = zlib.compressobj(9, zlib.DEFLATED, -15); (out / f"{name}.model").write_bytes(c.compress(base64.b64decode(data)) + c.flush())
PY
ls -l Resources/Mac
