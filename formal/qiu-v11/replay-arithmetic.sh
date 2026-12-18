#!/usr/bin/env bash
# Reproduce the arithmetic-only adapter against pinned Qiu v11 sources.
# Usage: bash replay-arithmetic.sh /path/to/clean/qiu [/path/to/dot3/adapters]
# Without an adapter directory this just verifies the arithmetic core.
set -euo pipefail

qiu=$(realpath "$1")
adapters=""
if [ -n "${2:-}" ]; then
  adapters=$(realpath "$2")
fi
cd "$qiu"
pin=67a22bf6cdb6f6bd178eb767e6d0948750d474d6
if git rev-parse --is-inside-work-tree >/dev/null 2>&1 && [ -e .git ]; then
  test "$(git rev-parse HEAD)" = "$pin"
fi
printf '%s  %s\n' 7ba2f5c2e6130ee4e7928e57e368563918de6ab2c706a240d5a4bafed6e77594 SOURCE.sha256 |
  sha256sum --check
sha256sum --check --quiet SOURCE.sha256
lean --version | grep -F 'version 4.34.1'
export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-2}"

# Cache the Mathlib imports of the actual arithmetic closure. Do not build
# Answer, Review, or default targets.
roots=$(mktemp)
trap 'rm -f -- "$roots"' EXIT
python3 - > "$roots" <<'PY'
from pathlib import Path
import re
todo = ['PrimeCover', 'Laurent']
seen, mathlib = set(), set()
while todo:
    m = todo.pop()
    if m in seen:
        continue
    seen.add(m)
    text = Path(m.replace('.', '/') + '.lean').read_text(encoding='utf-8')
    for imp in re.findall(r'(?m)^\s*(?:(?:public|meta)\s+)?import\s+([\w.]+)', text):
        if imp.split('.')[0] == 'Mathlib':
            mathlib.add(imp)
        elif Path(imp.replace('.', '/') + '.lean').is_file():
            todo.append(imp)
assert 'Answer' not in seen and 'Review' not in seen
print('\n'.join(sorted(mathlib)))
PY
if [ -z "${QIU_NO_FETCH_CACHE:-}" ]; then
  xargs -a "$roots" lake exe cache get
fi
lake build +PrimeCover:olean +Laurent:olean
auditlog=$(mktemp)
trap 'rm -f -- "$roots" "$auditlog"' EXIT
lake env lean -j2 -DwarningAsError=true --stdin <<'LEAN' | tee "$auditlog"
import PrimeCover
import Laurent

theorem qiuCoreSimultaneous : Erdos52.Congruence.SimultaneousCongruences :=
  Erdos52.Congruence.simultaneous_of_laurent Erdos52.Cover.covering Erdos52.laurent_cancellation

#print axioms Erdos52.Cover.bounded_degree
#print axioms Erdos52.Cover.covering
#print axioms Erdos52.laurent_cancellation
#print axioms Erdos52.Record.monomial_count
#print axioms qiuCoreSimultaneous
#print axioms Erdos52.block_sampling
LEAN

python3 - "$auditlog" <<'PY_AUDIT'
import re,sys
s=open(sys.argv[1]).read()
names={
  'Erdos52.Cover.bounded_degree', 'Erdos52.Cover.covering',
  'Erdos52.laurent_cancellation', 'Erdos52.Record.monomial_count',
  'qiuCoreSimultaneous', 'Erdos52.block_sampling',
}
rows={n: set(a.split(', ')) for n,a in re.findall(
    r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]", s)}
for n in re.findall(r"'([^']+)' does not depend on any axioms",s):
    rows[n]=set()
allowed={'propext','Classical.choice','Quot.sound',''}
assert names <= rows.keys(), f"Missing checks: {names-rows.keys()}"
for n in names:
    assert rows[n] <= allowed, f"Disallowed axioms in {n}: {rows[n]-allowed}"
print("Arithmetic-only Qiu declarations: standard Lean axioms only.")
PY_AUDIT

if [ -z "$adapters" ] || [ "${QIU_REPLAY_CORE_ONLY:-0}" = "1" ]; then
  exit 0
fi

for m in Dot3QiuArithmetic Dot3QiuOneRecord Dot3QiuAudit; do
  lake env lean -j2 -DwarningAsError=true --root="$adapters" \
    -o ".lake/build/lib/lean/$m.olean" "$adapters/$m.lean"
done
if [ "${QIU_FRESH_REPLAY:-0}" = "1" ]; then
  lake env leanchecker --fresh Dot3QiuAudit
fi

