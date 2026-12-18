#!/usr/bin/env python3
"""Real Lean regression tests for literal type, axiom, and import guards."""
import argparse
import os
from pathlib import Path
import subprocess
import tempfile


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("compiler", nargs="?", default="lean")
    parser.add_argument("--project", type=Path, default=Path(__file__).resolve().parents[1])
    opt = parser.parse_args()
    project = opt.project.resolve()
    selector = opt.compiler
    if "/" in selector or os.sep in selector or (os.altsep and os.altsep in selector):
        selector = str(Path(selector).expanduser().resolve())
    env = dict(os.environ)
    for k in ("LEAN_PATH", "LEAN_SRC_PATH", "LEAN_SYSROOT", "ELAN_TOOLCHAIN"):
        env.pop(k, None)
    root = Path(subprocess.run([selector, "--print-prefix"], cwd=project, env=env,
                               check=True, text=True, capture_output=True).stdout.strip())
    lean = root / "bin" / ("lean.exe" if os.name == "nt" else "lean")
    if not root.is_absolute() or not lean.is_file():
        raise SystemExit(f"Cannot resolve a real Lean executable: {root}")
    version = subprocess.run([lean, "--version"], env=env, check=True, text=True,
                             capture_output=True).stdout.strip()
    if "version 4.34.1," not in version or "commit 5045d0056413266e57c625dcd7c365b10e377c52," not in version:
        raise SystemExit(f"Unexpected Lean toolchain: {version}")
    print(version)
    source = project / "SumProduct/Audit/Guard.lean"
    module = "SumProduct/Audit/Guard.lean"

    with tempfile.TemporaryDirectory(prefix="sum-product-guard-") as name:
        work = Path(name)
        (work / module).parent.mkdir(parents=True)
        env["LEAN_PATH"] = str(work)

        def run(file, code, *, flags=(), failure=None, check_warnings=True):
            (work / file).write_text(code, encoding="utf-8")
            cmd = [lean, "--root=" + str(work)]
            if check_warnings:
                cmd.append("-DwarningAsError=true")
            result = subprocess.run([*cmd, *flags, file], cwd=work, env=env,
                                    text=True, capture_output=True)
            out = result.stdout + result.stderr
            if failure is None:
                exact = result.returncode == 0
            else:
                errors = [line for line in out.splitlines() if "error:" in line]
                exact = result.returncode == 1 and len(errors) == 1 and failure in errors[0]
            if not exact:
                raise SystemExit(f"{file}: unexpected result {result.returncode}\n{out}")
            label = "acceptance" if failure is None else f"rejection ({failure})"
            print(f"{file}: observed expected {label}")

        run(module, source.read_text(encoding="utf-8"),
            flags=("-o", "SumProduct/Audit/Guard.olean"))
        start = "import SumProduct.Audit.Guard\n"
        run("Good.lean", start + """
abbrev Literal := ∀ n : Nat, n = n
theorem gold : Literal := fun _ => rfl
#sum_product_guard_imports [Init, Lean, Std] [SumProduct.Audit.Guard]
#sum_product_guard_theorem gold : ∀ n : Nat, n = n
""")
        run("HiddenPremise.lean", start + """
theorem fake : True → True := id
#sum_product_guard_theorem fake : True
""", failure="SUM_PRODUCT_THEOREM_TYPE")
        run("HiddenImplicit.lean", start + """
abbrev Hidden := {_n : Nat} → True
theorem fake : Hidden := fun {_} => True.intro
#sum_product_guard_theorem fake : True
""", failure="SUM_PRODUCT_THEOREM_TYPE")
        run("Axiom.lean", start + """
axiom invented : True
theorem fake : True := invented
#sum_product_guard_theorem fake : True
""", failure="SUM_PRODUCT_AXIOM_DENIED")
        run("Sorry.lean", start + """
theorem fake : True := by sorry
#sum_product_guard_theorem fake : True
""", failure="SUM_PRODUCT_AXIOM_DENIED", check_warnings=False)
        run("NotTheorem.lean", start + """
def fake : Nat := 0
#sum_product_guard_theorem fake : True
""", failure="SUM_PRODUCT_THEOREM_MISSING")
        run("WrappedAxiom.lean", """
axiom inventedInsideImport : True
theorem first : True := inventedInsideImport
theorem second : True := first
""", flags=("-o", "WrappedAxiom.olean"))
        run("TransitiveAxiom.lean", start + """import WrappedAxiom
#sum_product_guard_imports [Init, Lean, Std] [SumProduct.Audit.Guard, WrappedAxiom]
theorem fake : True := second
#sum_product_guard_theorem fake : True
""", failure="SUM_PRODUCT_AXIOM_DENIED: fake depends on inventedInsideImport")
        run("ForbiddenProof.lean", "theorem outside : True := True.intro\n",
            flags=("-o", "ForbiddenProof.olean"))
        run("InnocentAdapter.lean", "import ForbiddenProof\ntheorem adapter : True := outside\n",
            flags=("-o", "InnocentAdapter.olean"))
        run("TransitiveImport.lean", start + """import InnocentAdapter
#sum_product_guard_imports [Init, Lean, Std] [SumProduct.Audit.Guard, InnocentAdapter]
#sum_product_guard_theorem adapter : True
""", failure="SUM_PRODUCT_IMPORT_DENIED: module ForbiddenProof")


if __name__ == "__main__":
    main()
