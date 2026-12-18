#!/usr/bin/env bash
# Verify the public Lean proof, exact theorem types, and proof dependencies.
set -euo pipefail

usage() {
  cat <<'HELP'
Usage: bash scripts/verify.sh [--cache] [--fresh] [--log-dir PATH]
       bash scripts/verify.sh --source-only [--log-dir PATH]

  --cache         Prefetch only the Mathlib imports used by the proof.
  --fresh         Replay the public proof and its imports with leanchecker --fresh.
  --source-only   Verify sources and dependency pins only; no proof is claimed.
  --log-dir PATH  Write evidence to a new or empty directory (default: a new temp dir).
HELP
}

die() { printf '%s\n' "$*" >&2; exit 1; }

cache=false
fresh=false
source_only=false
log_arg=''
while (($#)); do
  case $1 in
    --cache) cache=true; shift ;;
    --fresh) fresh=true; shift ;;
    --source-only) source_only=true; shift ;;
    --log-dir)
      (($# >= 2)) && [[ -n $2 ]] || die 'Missing path after --log-dir'
      log_arg=$2; shift 2 ;;
    -h|--help) usage; exit 0 ;;
    *) die "Unrecognized option: $1" ;;
  esac
done

if $source_only && { $cache || $fresh; }; then
  die '--source-only cannot be combined with --cache or --fresh'
fi

# Interpret caller paths before changing working directory.
if [[ -z $log_arg ]]; then
  logs=$(mktemp -d "${TMPDIR:-/tmp}/sum-product-verification.XXXXXXXX")
else
  [[ ! -L $log_arg ]] || die "Log directory is a symbolic link: $log_arg"
  mkdir -p -- "$log_arg"
  logs=$(cd -- "$log_arg" && pwd -P)
  if [[ -n $(find "$logs" -mindepth 1 -maxdepth 1 -print -quit) ]]; then
    die "Log directory is not empty: $logs"
  fi
fi
printf 'Verification evidence: %s\n' "$logs"

repo=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
cd -- "$repo"
# Never load objects or Python startup settings from an unrelated checkout.
unset LEAN_PATH LEAN_SRC_PATH LEAN_SYSROOT ELAN_TOOLCHAIN PYTHONPATH PYTHONOPTIMIZE
export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-2}"

run_logged() {
  local name=$1
  shift
  if ! "$@" 2>&1 | tee "$logs/$name"; then
    die "Verification step failed: $name"
  fi
}

readonly lean_selector='leanprover/lean4:v4.34.1'
readonly lean_rev='5045d0056413266e57c625dcd7c365b10e377c52'
readonly qiu_rev='67a22bf6cdb6f6bd178eb767e6d0948750d474d6'
readonly mathlib_rev='d13f23b723b8a846827a245b89c10fc7d3f11612'
readonly qiu_index_sha='7ba2f5c2e6130ee4e7928e57e368563918de6ab2c706a240d5a4bafed6e77594'

[[ -f lean-toolchain && $(<lean-toolchain) == "$lean_selector" ]] ||
  die 'Lean toolchain pin mismatch'
[[ -f lakefile.toml && -f lake-manifest.json ]] || die 'Missing Lake configuration or committed lockfile'
command -v lean >/dev/null || die 'Lean not found; install the pinned toolchain with Elan'
prefix=$(lean --print-prefix) || die 'Cannot locate the selected Lean compiler'
[[ $prefix == /* && -x $prefix/bin/lean && -x $prefix/bin/lake && -x $prefix/bin/leanchecker ]] ||
  die 'The selected toolchain does not provide lean, lake, and leanchecker'
export PATH="$prefix/bin:$PATH"
version=$("$prefix/bin/lean" --version)
printf '%s\n' "$version" | tee "$logs/toolchain.log"
[[ $version == *'version 4.34.1,'* && $version == *"commit $lean_rev,"* ]] ||
  die 'Lean compiler pin mismatch'

# Require the complete, exact public source tree. No omitted Lean file.
run_logged sources.log python3 - <<'PY_SOURCE'
import hashlib
from pathlib import Path
import re
manifest = Path("SOURCE.sha256")
if not manifest.is_file():
    raise SystemExit("Missing Lean source manifest")
expected = {Path("SumProduct.lean"), *Path("SumProduct").rglob("*.lean")}
entries = {}
for line in manifest.read_text(encoding="utf-8").splitlines():
    m = re.fullmatch(r"([0-9a-f]{64})  (SumProduct\.lean|SumProduct/[A-Za-z0-9_/-]+\.lean)", line)
    if not m:
        raise SystemExit(f"Invalid source manifest row: {line!r}")
    path = Path(m[2])
    if path in entries:
        raise SystemExit(f"Duplicate source manifest path: {path}")
    if not path.is_file() or path.is_symlink() or any(parent.is_symlink() for parent in path.parents):
        raise SystemExit(f"Unavailable/noncanonical source path: {path}")
    if hashlib.sha256(path.read_bytes()).hexdigest() != m[1]:
        raise SystemExit(f"Lean source hash mismatch: {path}")
    entries[path] = m[1]
if entries.keys() != expected or not all(p.is_file() for p in expected):
    raise SystemExit("Lean source manifest does not match the public source tree")
print(f"Verified Lean source files: {len(entries)}")
PY_SOURCE

# Require the committed git source/revision, not just a matching package name.
run_logged pins.log python3 - "$qiu_rev" "$mathlib_rev" "$logs/dependency-pins.tsv" <<'PY'
import json
from pathlib import Path
import re
import sys
doc = json.loads(Path("lake-manifest.json").read_text(encoding="utf-8"))
packages = doc["packages"]
for name, url, revision, label in [
    ("sumproduct", "https://github.com/jxzd123452/erdos-52-lean", sys.argv[1], "Qiu source"),
    ("mathlib", "https://github.com/leanprover-community/mathlib4", sys.argv[2], "Mathlib source"),
]:
    entry = [p for p in packages if p["name"] == name]
    if (len(entry) != 1 or entry[0].get("type") != "git"
        or entry[0].get("url", "").rstrip("/").removesuffix(".git") != url
        or entry[0].get("rev") != revision or entry[0].get("subDir") is not None):
        raise SystemExit(f"{label} pin mismatch")
    print(f"{label}: {revision}")
if doc.get("packagesDir", ".lake/packages") != ".lake/packages":
    raise SystemExit("Unexpected Lake packagesDir in the lockfile")
rows, names = [], set()
for p in packages:
    n, rev = p["name"], p["rev"]
    if (n in names or not re.fullmatch(r"[A-Za-z0-9_-]+", n)
        or p["type"] != "git" or not re.fullmatch(r"[0-9a-f]{40}", rev)):
        raise SystemExit(f"Noncanonical dependency pin: {p!r}")
    names.add(n)
    rows.append(f"{n}\t{rev}\n")
Path(sys.argv[3]).write_text("".join(sorted(rows)), encoding="utf-8")
PY

# Lake materializes the existing lock here; this is deliberately not 'lake update'.
run_logged materialize.log lake env true
while IFS=$'\t' read -r package expected; do
  path=".lake/packages/$package"
  actual=$(git -C "$path" rev-parse --verify HEAD) || die "Cannot inspect Lake checkout: $package"
  [[ $actual == "$expected" ]] || die "Lake checkout pin mismatch: $package"
  git -C "$path" diff --quiet HEAD -- || die "Modified tracked files in Lake checkout: $package"
done < "$logs/dependency-pins.tsv"
verify_qiu_source() (
  cd -- "$repo/.lake/packages/sumproduct"
  printf '%s  %s\n' "$qiu_index_sha" SOURCE.sha256 | sha256sum --strict --check
  sha256sum --strict --check --quiet SOURCE.sha256
)
run_logged upstream-source.log verify_qiu_source
if $source_only; then
  printf '%s\n' 'SOURCE_PINS_CHECKED (proof not built or replayed)'
  exit 0
fi

if $cache; then
  python3 - <<'PY' > "$logs/mathlib-roots.txt"
from pathlib import Path
import re
source = Path(".lake/packages/sumproduct")
queue = list(Path("SumProduct").rglob("*.lean")) + [Path("SumProduct.lean")]
# Explicitly include both arithmetic roots; recurse through their actual imports.
queue += [source / "PrimeCover.lean", source / "Laurent.lean"]
imports = re.compile(r"(?m)^\s*(?:(?:public|meta)\s+)?import\s+([\w.]+)")
seen, roots = set(), set()
while queue:
    p = queue.pop()
    if p in seen:
        continue
    seen.add(p)
    for name in imports.findall(p.read_text(encoding="utf-8")):
        if name == "Mathlib" or name.startswith("Mathlib."):
            roots.add(name)
        else:
            local = source.joinpath(*name.split(".")).with_suffix(".lean")
            if local.is_file():
                queue.append(local)
print("\n".join(sorted(roots)))
PY
  mapfile -t roots < "$logs/mathlib-roots.txt"
  (("${#roots[@]}")) || die 'No Mathlib roots found for cache fetch'
  run_logged mathlib-cache.log lake exe cache get "${roots[@]}"
fi

# The root default library covers the entire public package, including audits.
# Do not invoke the pinned upstream project's default Answer/Review targets.
run_logged build.log lake --rehash build
# Run the guards directly as well: cached Lake targets need not print their markers.
run_logged affine-boundary.log lake env lean -DwarningAsError=true SumProduct/Audit/AffineCollision.lean
run_logged integer-boundary.log lake env lean -DwarningAsError=true SumProduct/Audit/Dependencies.lean

check_boundary() {
  local log=$1 name=$2
  grep -Fq "SUM_PRODUCT_THEOREM_AUDIT $name (exact type; only standard axioms)" "$logs/$log" ||
    die "Missing exact theorem marker: $name"
  grep -F "$name:" "$logs/$log" | grep -F 'no final external estimate' >/dev/null ||
    die "Missing proof ancestry marker: $name"
}
check_boundary affine-boundary.log AffineCollision.slopesUniform_closed
check_boundary affine-boundary.log AffineCollision.shiftsUniform_closed
check_boundary affine-boundary.log AffineCollision.affineCollision_closed
check_boundary integer-boundary.log SumProduct.erdos_szemeredi_integers
check_boundary integer-boundary.log SumProduct.erdos_szemeredi_positive_integers

run_logged public-import.log lake env lean -DwarningAsError=true --stdin <<'LEAN'
import SumProduct
#check SumProduct.erdos_szemeredi_integers
#check SumProduct.erdos_szemeredi_positive_integers
LEAN

kernel=(lake env leanchecker)
if $fresh; then
  kernel+=(--fresh SumProduct.Audit.Dependencies)
else
  kernel+=(SumProduct.ErdosSzemeredi)
fi
run_logged kernel.log "${kernel[@]}"

revision='source archive'
git_top=$(git rev-parse --show-toplevel 2>/dev/null || true)
if [[ "$git_top" == "$repo" ]]; then
  revision=$(git rev-parse --verify HEAD)
  if ! git diff --quiet HEAD --; then
    revision+=" (tracked working tree differs)"
  fi
fi
{
  printf 'SUM_PRODUCT_VERIFIED\n'
  printf 'repository revision: %s\n' "$revision"
  printf 'compiler: %s\nQiu: %s\nMathlib: %s\nleanchecker --fresh: %s\n' \
    "$version" "$qiu_rev" "$mathlib_rev" "$fresh"
  printf '%s\n' 'Literal targets: SumProduct.erdos_szemeredi_integers; SumProduct.erdos_szemeredi_positive_integers'
  sha256sum lean-toolchain lakefile.toml lake-manifest.json SOURCE.sha256
} > "$logs/summary.txt"
cat "$logs/summary.txt"
