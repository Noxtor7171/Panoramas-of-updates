#!/usr/bin/env sh
# Rebuild the resource-pack zip from src/.
set -eu
cd "$(dirname "$0")"
NAME="${1:-current}"
mkdir -p dist
rm -f "dist/$NAME.zip"
python3 - "$NAME" <<'PY'
import sys, zipfile
from pathlib import Path
name = sys.argv[1]
root = Path('src')
out = Path('dist') / f'{name}.zip'
with zipfile.ZipFile(out, 'w', zipfile.ZIP_DEFLATED) as z:
    for p in sorted(root.rglob('*')):
        if p.is_file():
            z.write(p, p.relative_to(root))
print(out)
PY
