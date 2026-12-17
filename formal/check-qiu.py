#!/usr/bin/env python3
"""Check all local theorem/axiom dependencies against Lean's standard allowlist.
Files under test are independent Lean 4.19 modules. This verifies only the
statements actually present, not the truth of assumed hypotheses.
"""
import argparse
import pathlib
import subprocess
import tempfile

AUDIT = r"""
open Lean Elab Command in
elab "#qiu_audit_local" : command => do
  let env ← getEnv
  let names := env.constants.foldStage2 (fun (ns : Array Name) n _ => ns.push n) #[]
  let mut checked := 0
  for n in names do
    if (env.getModuleIdxFor? n).isNone && (match env.find? n with
      | some (.thmInfo _) | some (.axiomInfo _) => true
      | _ => false) then
      let as ← Lean.collectAxioms n
      for a in as do
        unless a == `propext || a == `Classical.choice || a == `Quot.sound do
          throwError "disallowed axiom {a} in {n}"
      checked := checked + 1
  logInfo m!"QIU_AXIOM_AUDIT {checked} local theorem/axiom declarations"
#qiu_audit_local
"""

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--mathlib", type=pathlib.Path,
        default=pathlib.Path(__file__).resolve().parent,
        help="Lake workspace with matching Mathlib and Lean toolchain")
    parser.add_argument("files", nargs="*", type=pathlib.Path)
    args = parser.parse_args()
    base_dir = pathlib.Path(__file__).resolve().parent
    default_files = sorted(base_dir.glob("Qiu*.lean"))
    default_files += [base_dir / name for name in ("ComparatorSignature.lean", "DirectIntegerBridge.lean", "ComparatorSignatureBridge.lean") if (base_dir / name).exists()]
    files = args.files or default_files
    if not files:
        raise SystemExit("No Qiu Lean modules selected")
    if len({p.name for p in files}) != len(files):
        raise SystemExit("Duplicate source basenames")
    # Keep compiled, *unmodified* dependency modules in one temporary directory.
    # Supply files in topological import order (default names sort that way).
    with tempfile.TemporaryDirectory() as working:
        base = pathlib.Path(working)
        for path in files:
            print(f"--- {path.name}", flush=True)
            original = base / path.name
            original.write_text(path.read_text())
            check = base / ("Audit_" + path.name)
            check.write_text("import Lean\n" + path.read_text() + "\n" + AUDIT)
            def run(source, output=None):
                command = ['export LEAN_PATH="$1${LEAN_PATH:+:$LEAN_PATH}"; shift; exec lean "$@"']
                args = ["lake", "env", "bash", "-c", command[0], "qiu-check", working]
                if output is not None:
                    args += ["--root=" + working, "-o", str(output)]
                args += [str(source)]
                p = subprocess.run(args, cwd=args_workspace, capture_output=True, text=True)
                print(p.stdout, end="")
                print(p.stderr, end="")
                if (p.returncode or "sorryAx" in p.stdout or "sorryAx" in p.stderr or
                    "uses 'sorry'" in p.stdout or "uses 'sorry'" in p.stderr):
                    raise SystemExit(f"FAILED: {path.name}")
                return p
            args_workspace = args.mathlib.resolve()
            audited = run(check)
            if "QIU_AXIOM_AUDIT" not in audited.stdout:
                raise SystemExit(f"NO AUDIT: {path.name}")
            # Only compile an original module if a later file imports it.
            if any(path.stem in line.split() for other in files for line in
                   other.read_text().splitlines() if line.startswith("import ")):
                run(original, original.with_suffix(".olean"))
    print(f"PASS: {len(files)} files; only standard Lean axioms")
if __name__ == "__main__":
    main()
