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
    files = args.files or sorted(pathlib.Path(__file__).resolve().parent.glob("Qiu*.lean"))
    if not files:
        raise SystemExit("No Qiu Lean modules selected")
    for path in files:
        print(f"--- {path.name}", flush=True)
        with tempfile.TemporaryDirectory() as working:
            check = pathlib.Path(working) / path.name
            check.write_text("import Lean\n" + path.read_text() + "\n" + AUDIT)
            p = subprocess.run(["lake", "env", "lean", str(check)],
                cwd=args.mathlib.resolve(), capture_output=True, text=True)
            print(p.stdout, end="")
            print(p.stderr, end="")
            if (p.returncode or "sorryAx" in p.stdout or "sorryAx" in p.stderr or
                "uses 'sorry'" in p.stdout or "uses 'sorry'" in p.stderr or
                "QIU_AXIOM_AUDIT" not in p.stdout):
                raise SystemExit(f"FAILED: {path.name}")
    print(f"PASS: {len(files)} files; only standard Lean axioms")
if __name__ == "__main__":
    main()
