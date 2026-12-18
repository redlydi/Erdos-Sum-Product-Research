#!/usr/bin/env bash
# Run after the arithmetic-only workflow has built the pinned PrimeCover.
set -euo pipefail
qiu=$(realpath "$1")
port=$(realpath "$2")
cd "$qiu"
lean --version | grep -F 'version 4.34.1'
(cd "$port"; sha256sum --check --quiet SHA256-physical-verification.txt)
build=$(mktemp -d)
log=$(mktemp)
trap 'rm -rf -- "$build"; rm -f -- "$log"' EXIT
mapfile -t roots < <(awk '/^import Mathlib\./{print $2}' "$port"/*.lean | sort -u)
if (("${#roots[@]}")); then
  lake exe cache get "${roots[@]}"
fi
run_lean() {
  lake env bash -c 'export LEAN_PATH="$1${LEAN_PATH:+:$LEAN_PATH}"; shift; exec lean "$@"' _ "$build" "$@"
}
while read -r hash file; do
  run_lean -j2 -DwarningAsError=true --root="$port" \
    -o "$build/${file%.lean}.olean" "$port/$file"
done < "$port/SHA256-physical-verification.txt"
run_lean -j2 -DwarningAsError=true --root="$port" "$port/ACNativeShiftsV9Audit.lean"

run_lean -j2 -DwarningAsError=true --stdin <<'LEAN' | tee "$log"
import PrimeCover
import ACNativeShiftsV9Endpoint

theorem qiuPhysicalShiftsClosed (B m : ℕ) (hm : 0 < m) :
    Dot3AC.ShiftsUniformEventually B m :=
  Dot3AC.PhysicalShifts.Monomialization.physical_threshold_of_qiuCover
    Erdos52.Cover.covering B m hm

#print axioms qiuPhysicalShiftsClosed
LEAN
python3 - "$log" <<'PY'
import re,sys
s=open(sys.argv[1]).read()
m=re.search(r"'qiuPhysicalShiftsClosed' depends on axioms:\s*\[([^\]]*)\]",s)
assert m, "No axiom report for the closed Shifts endpoint"
assert set(m[1].split(', ')) <= {'propext','Classical.choice','Quot.sound',''}, m[1]
print("Closed physical Shifts: standard axioms only.")
PY
