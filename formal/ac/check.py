#!/usr/bin/env python3
"""Build original AC modules in import order and audit every local declaration."""
import argparse
import concurrent.futures
import hashlib
import pathlib
import os
import tomllib
import re
import subprocess
import tempfile

ROOT = pathlib.Path(__file__).resolve().parent
CLEAN_ENV = {k: v for k, v in os.environ.items() if k != "LEAN_PATH"}
MATHLIB_REV = "c44e0c8ee63ca166450922a373c7409c5d26b00b"
AUDIT = r"""
open Lean Elab Command in
elab "#dot3_ac_audit" : command => do
  let env ← getEnv
  let names := env.constants.foldStage2 (fun (ns : Array Name) n _ => ns.push n) #[]
  let mut checked := 0
  for n in names do
    if (env.getModuleIdxFor? n).isNone && (match env.find? n with
      | some (.thmInfo _) | some (.axiomInfo _) | some (.defnInfo _) | some (.opaqueInfo _) => true
      | _ => false) then
      let as ← Lean.collectAxioms n
      for a in as do
        unless a == `propext || a == `Classical.choice || a == `Quot.sound do
          throwError "disallowed axiom {a} in {n}"
      checked := checked + 1
  logInfo m!"DOT3_AC_AXIOM_AUDIT {checked} local declarations"
#dot3_ac_audit
"""

def capture(args, cwd):
    return subprocess.run(args, cwd=cwd, env=CLEAN_ENV, text=True, capture_output=True, check=True).stdout.strip()

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--workspace", type=pathlib.Path, default=ROOT)
    parser.add_argument("--jobs", type=int, default=3)
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error("--jobs must be positive")
    ws = args.workspace.resolve()
    version = capture(["lake", "env", "lean", "--version"], ws)
    rev = capture(["git", "-C", str(ws / ".lake/packages/mathlib"), "rev-parse", "HEAD"], ws)
    if "version 4.19.0," not in version or rev != MATHLIB_REV:
        raise SystemExit("Incorrect Lean/Mathlib toolchain")
    print(version)
    print("Mathlib " + rev)
    paths = {p.stem: p for p in ROOT.glob("*.lean")}
    if not paths:
        raise SystemExit("No local modules")
    # The explicit roots make Lake 4.19 build these flat namespaces.
    # Fail closed if a new source is omitted from either list.
    manifest = tomllib.loads((ROOT / "lakefile.toml").read_text())
    libs = [cfg for cfg in manifest.get("lean_lib", []) if cfg.get("name") == "DOT3All"]
    if len(libs) != 1 or sorted(libs[0].get("roots", [])) != sorted(paths):
        raise SystemExit("DOT3All Lake roots do not match all local Lean files")
    imports = re.findall(r"^import\s+([^\s]+)", paths["DOT3All"].read_text(), re.M)
    if sorted(imports) != sorted(set(paths) - {"DOT3All"}):
        raise SystemExit("DOT3All does not import all local Lean modules exactly once")

    deps = {n: set(re.findall(r"^import\s+([^\s]+)", p.read_text(), re.M)).intersection(paths)
            for n, p in paths.items()}
    todo, done = set(paths), set()
    with tempfile.TemporaryDirectory(prefix="dot3-ac-build-") as t:
        build = pathlib.Path(t)
        def run(name, flags):
            raw = subprocess.run(
                ["lake", "env", "bash", "-c",
                 'export LEAN_PATH="$1${LEAN_PATH:+:$LEAN_PATH}"; shift; exec lean "$@"',
                 "dot3-check", t, "--root=" + t, "-DwarningAsError=true", *flags, str(build / name)],
                cwd=ws, env=CLEAN_ENV, text=True, capture_output=True,
            )
            clean = (raw.stdout + raw.stderr).replace(t + "/", "")
            status = f"{name}: exit {raw.returncode}\n"
            return clean + status, (raw.returncode == 0 and
                "sorryAx" not in clean and "uses 'sorry'" not in clean)
        def verify(n):
            source = paths[n].read_bytes()
            summary = f"--- {n}.lean SHA256 {hashlib.sha256(source).hexdigest()}\n"
            name = n + ".lean"
            (build / name).write_bytes(source)
            # Build the unaltered source so downstream imports use precisely that module.
            transcript, ok = run(name, ["-o", str(build / (n + ".olean"))])
            if not ok:
                return summary + transcript, False
            check = "Audit_" + name
            (build / check).write_text("import Lean\n" + source.decode() + "\n" + AUDIT)
            audited, ok = run(check, [])
            return summary + transcript + audited, ok and "DOT3_AC_AXIOM_AUDIT" in audited
        with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
            while todo:
                ready = sorted(n for n in todo if deps[n] <= done)
                if not ready:
                    raise SystemExit(f"Local import cycle: {todo}")
                for n, (log, ok) in zip(ready, pool.map(verify, ready)):
                    print(log, end="", flush=True)
                    if not ok:
                        raise SystemExit(f"FAILED: {n}.lean")
                    todo.remove(n)
                    done.add(n)
    print(f"PASS: {len(done)} checked source modules; only standard Lean axioms")

if __name__ == "__main__":
    main()
