#!/usr/bin/env bash
# Independent native auxiliary replay, not an end-to-end Slopes theorem.
set -euo pipefail
qiu=$(realpath "$1")
src=$(realpath "$2")
cd "$qiu"
lean --version | grep -F 'version 4.34.1'
(cd "$src"; sha256sum --check SHA256-native.txt)
build=$(mktemp -d)
log=$(mktemp)
trap 'rm -rf -- "$build"; rm -f -- "$log"' EXIT
mapfile -t roots < <(awk '/^import Mathlib\./{print $2}' "$src"/*.lean | sort -u)
if (("${#roots[@]}")); then
  lake exe cache get "${roots[@]}"
fi
run_lean() {
  lake env bash -c 'export LEAN_PATH="$1${LEAN_PATH:+:$LEAN_PATH}"; shift; exec lean "$@"' _ "$build" "$@"
}
for module in QiuRelativeBlockSampling QiuRelativeDigits SlopesNativeFiber SlopesNativeMoment SlopesNativeRead; do
  run_lean -j2 -DwarningAsError=true --root="$src" \
    -o "$build/$module.olean" "$src/$module.lean" | tee -a "$log"
done
run_lean -j2 -DwarningAsError=true --root="$src" "$src/QiuCoreDependencyAuditV9Only.lean" | tee -a "$log"
python3 - "$log" <<'PY'
import re,sys
s=open(sys.argv[1]).read()
required = {
  'Dot3AC.QiuV11.relativeBlockSampling',
  'Dot3AC.QiuV11.relativeLimitedBlockSampling',
  'Dot3AC.NativeSlopes.exactQuotientFiber_cap',
  'Dot3AC.NativeSlopes.lowerPlanarMoment_of_finiteSpectrum',
  'Dot3AC.NativeSlopes.nativeRead_cell_fiber_cap',
}
found = {n: set(re.split(r',\s*',a.strip())) for n,a in re.findall(
    r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]", s)}
found.update((n,set()) for n in re.findall(r"'([^']+)' does not depend on any axioms",s))
assert required <= found.keys(), f"Missing checks: {required-found.keys()}"
allowed = {'propext', 'Classical.choice', 'Quot.sound', ''}
assert all(a <= allowed for a in found.values()), {n: a-allowed for n,a in found.items() if not a <= allowed}
print("Native table, moment, and fibre auxiliaries: standard Lean axioms only.")
PY
