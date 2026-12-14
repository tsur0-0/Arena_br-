#!/bin/sh
set -eu
cd "$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
PARTS="arena_br.py.gz.b64.part??"
for part in $PARTS; do
  [ -f "$part" ] || { echo "Parte ausente: $part" >&2; exit 1; }
done
cat arena_br.py.gz.b64.part?? | base64 -d | gzip -t
cat arena_br.py.gz.b64.part?? | base64 -d | gzip -dc > arena_br.py
python3 -m py_compile arena_br.py
exec python3 arena_br.py "$@"
