#!/usr/bin/env bash
# Usage: bash formal/native-ac/replay.sh /path/to/disposable/pinned-qiu
# Run after the pinned standalone arithmetic replay. No 4.19 object is used.
set -euo pipefail

qiu=$(realpath "$1")
repo=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
manifest="$repo/formal/native-ac/SOURCE.sha256"
native="$qiu/dot3-native"
out=$(mktemp)
trap 'rm -f -- "$out"' EXIT
(cd "$repo"; sha256sum --check --quiet "$manifest")

cd "$qiu"
lean --version | grep -F 'version 4.34.1'
test ! -e "$native"
mkdir "$native"
while read -r hash file; do
  [[ "$hash" =~ ^[0-9a-f]{64}$ ]]
  [[ "$file" == formal/*/*.lean ]]
  test ! -e "$native/${file##*/}"
  cp "$repo/$file" "$native/${file##*/}"
done < "$manifest"

mapfile -t roots < <(awk '/^import Mathlib\./{print $2}' "$native"/*.lean | sort -u)
if (("${#roots[@]}")); then
  lake exe cache get "${roots[@]}"
fi

# The disposable upstream workspace is used strictly as a Lake project
# backed by its pinned manifest. Its default Answer and Review targets
# are deliberately not built. Local reused definitions appear once.
python3 - <<'PY'
from pathlib import Path
import json,re
p=Path("lakefile.toml")
s=p.read_text()
s, n=re.subn(r'^defaultTargets\s*=.*$', 'defaultTargets = ["Dot3Native"]', s, count=1, flags=re.M)
if n != 1:
    raise SystemExit("Unexpected upstream Lake layout")
roots=sorted(f.stem for f in Path("dot3-native").glob("*.lean"))
need={"ACClosedNative","ACClosedNativeBoundary","ESClosedNative","ESClosedNativeBoundary"}
if not need <= set(roots):
    raise SystemExit(f"Missing native closure modules: {need-set(roots)}")
p.write_text(s.rstrip() + '\n\n[[lean_lib]]\nname = "Dot3Native"\nsrcDir = "dot3-native"\nroots = '
    + json.dumps(roots) + '\nleanOptions = {warningAsError = true}\n')
PY

lake build 2>&1 | tee "$out"
# Do not hide lost guards if an umbrella or Lake root changes.
grep -F 'DOT3_THEOREM_AUDIT qiuPhysicalShiftsClosed (exact type; only standard axioms)' "$out"
grep -F 'DOT3_THEOREM_AUDIT Dot3AC.slopesUniform_closed (exact type; only standard axioms)' "$out"
grep -F 'DOT3_THEOREM_AUDIT Dot3AC.affineCollision_closed (exact type; only standard axioms)' "$out"
grep -F 'Dot3AC.affineCollision_closed:' "$out" | grep -F 'no final external estimate'
grep -F 'DOT3_THEOREM_AUDIT Dot3AC.integer_sum_product_closed (exact type; only standard axioms)' "$out"
grep -F 'DOT3_THEOREM_AUDIT Dot3AC.positive_integer_sum_product_closed (exact type; only standard axioms)' "$out"
grep -F 'Dot3AC.positive_integer_sum_product_closed:' "$out" | grep -F 'no final external estimate'
