#!/usr/bin/env python3
"""Exercise the shell proof gate with controlled processes, not the mathematics."""
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

DRIVER = Path(__file__).with_name("verify.sh")
QIU = "67a22bf6cdb6f6bd178eb767e6d0948750d474d6"
MATHLIB = "d13f23b723b8a846827a245b89c10fc7d3f11612"
AFFINE = (
    "AffineCollision.slopesUniform_closed",
    "AffineCollision.shiftsUniform_closed",
    "AffineCollision.affineCollision_closed",
)
INTEGER = ("SumProduct.erdos_szemeredi_integers", "SumProduct.erdos_szemeredi_positive_integers")


class VerifyDriverTest(unittest.TestCase):
    def setUp(self):
        scope = tempfile.TemporaryDirectory(prefix="sum-product-driver-test-")
        self.addCleanup(scope.cleanup)
        self.root = Path(scope.name) / "fixture with spaces"
        self.root.mkdir()
        (self.root / "scripts").mkdir()
        shutil.copyfile(DRIVER, self.root / "scripts/verify.sh")
        self.bin = self.root / "fake toolchain" / "bin"
        self.bin.mkdir(parents=True)
        self.logs = Path(scope.name) / "logs with spaces"
        self.trace = Path(scope.name) / "commands"
        self.env = dict(os.environ, PATH=f"{self.bin}:{os.environ['PATH']}",
                        STUB_TRACE=str(self.trace))
        (self.root / "lean-toolchain").write_text("leanprover/lean4:v4.34.1\n")
        (self.root / "lakefile.toml").write_text('name = "sum-product-test"\n')
        self.pins()
        for name in ("AffineCollision", "Dependencies"):
            source = self.root / f"SumProduct/Audit/{name}.lean"
            source.parent.mkdir(parents=True, exist_ok=True)
            source.touch()
        (self.root / "SumProduct.lean").touch()
        files = [self.root / "SumProduct.lean", *(self.root / "SumProduct").rglob("*.lean")]
        (self.root / "SOURCE.sha256").write_text("".join(
            f"{hashlib.sha256(f.read_bytes()).hexdigest()}  {f.relative_to(self.root)}\n"
            for f in files))
        self.make_tool("leanchecker", "#!/usr/bin/env bash\nexit 46\n")
        self.make_tool("lean", '''#!/usr/bin/env bash
case "$1" in
  --print-prefix) cd "$(dirname "$0")/.." && pwd ;;
  --version)
    echo "Lean (version ${STUB_LEAN_VERSION:-4.34.1}, fixture, commit 5045d0056413266e57c625dcd7c365b10e377c52, Release)"
    ;;
  *) exit 44 ;;
esac
''')
        for name in ("sumproduct", "mathlib"):
            (self.root / ".lake/packages" / name).mkdir(parents=True)
        self.make_tool("git", f'''#!/usr/bin/env bash
case "$*" in
  *"diff --quiet HEAD --") exit 0 ;;
  *"sumproduct rev-parse --verify HEAD") echo {QIU} ;;
  *"mathlib rev-parse --verify HEAD") echo {MATHLIB} ;;
  "rev-parse --verify HEAD") echo "fixture" ;;
  *) exit 44 ;;
esac
''')
        self.make_tool("sha256sum", '''#!/usr/bin/env bash
if [[ "$*" == "--strict --check" ]]; then cat >/dev/null; exit 0; fi
if [[ "$*" == *--check* ]]; then exit 0; fi
printf '%s\n' 'fixture digest'
''')
        markers = lambda names: "\n".join(f'''if [[ "${{STUB_DROP:-}}" != '{n}' ]]; then
  printf '%s\\n' 'SUM_PRODUCT_THEOREM_AUDIT {n} (exact type; only standard axioms)'
fi
if [[ "${{STUB_DROP_SCAN:-}}" != '{n}' ]]; then
  printf '%s\\n' '{n}: 100 transitive constants; only standard axioms, no final external estimate'
fi''' for n in names)
        self.make_tool("lake", '''#!/usr/bin/env bash
printf '%s\n' "$*" >>"$STUB_TRACE"
if [[ -v LEAN_PATH || -v ELAN_TOOLCHAIN || -v PYTHONOPTIMIZE ]]; then exit 55; fi
if [[ "$1" == build || "$1 $2" == "--rehash build" ]]; then exit "${STUB_BUILD_RC:-0}"; fi
if [[ "$1 $2" == "env true" ]]; then exit 0; fi
if [[ "$*" == *" --stdin" ]]; then cat >/dev/null; exit 0; fi
if [[ "$1 $2" == "env leanchecker" ]]; then exit "${STUB_KERNEL_RC:-0}"; fi
if [[ "$*" == *SumProduct/Audit/AffineCollision.lean ]]; then
''' + markers(AFFINE) + '''
  exit 0
fi
if [[ "$*" == *SumProduct/Audit/Dependencies.lean ]]; then
''' + markers(INTEGER) + '''
  exit "${STUB_PROOF_AUDIT_RC:-0}"
fi
exit 43
''')

    def make_tool(self, name, data):
        file = self.bin / name
        file.write_text(data)
        file.chmod(0o755)

    def pins(self, qiu=QIU):
        (self.root / "lake-manifest.json").write_text(json.dumps({"packages": [
            {"name": "sumproduct", "type": "git", "url": "https://github.com/jxzd123452/erdos-52-lean.git", "rev": qiu},
            {"name": "mathlib", "type": "git", "url": "https://github.com/leanprover-community/mathlib4.git", "rev": MATHLIB},
        ]}))

    def verify(self, *args, **stub_overrides):
        return subprocess.run(
            ["bash", str(self.root / "scripts/verify.sh"), "--log-dir", str(self.logs), *args],
            cwd=self.root.parent, env={**self.env, **stub_overrides}, text=True,
            stdout=subprocess.PIPE, stderr=subprocess.STDOUT, check=False)

    def assert_failure(self, result, why):
        self.assertNotEqual(result.returncode, 0, result.stdout)
        self.assertNotIn("SUM_PRODUCT_VERIFIED", result.stdout)
        self.assertIn(why, result.stdout)

    def test_from_other_directory_and_clean_environment(self):
        result = self.verify(LEAN_PATH="/look/alike/olean", ELAN_TOOLCHAIN="wrong", PYTHONOPTIMIZE="2")
        self.assertEqual(result.returncode, 0, result.stdout)
        self.assertIn("SUM_PRODUCT_VERIFIED", result.stdout)
        self.assertIn("env leanchecker SumProduct.ErdosSzemeredi", self.trace.read_text())
        self.assertTrue((self.logs / "summary.txt").is_file())

    def test_fresh_kernel_is_explicit(self):
        result = self.verify("--fresh")
        self.assertEqual(result.returncode, 0, result.stdout)
        self.assertIn("env leanchecker --fresh SumProduct.Audit.Dependencies", self.trace.read_text())

    def test_source_only_cannot_claim_verification(self):
        result = self.verify("--source-only")
        self.assertEqual(result.returncode, 0, result.stdout)
        self.assertIn("SOURCE_PINS_CHECKED", result.stdout)
        self.assertNotIn("SUM_PRODUCT_VERIFIED", result.stdout)
        self.assertNotIn("leanchecker", self.trace.read_text())
        self.assertFalse((self.logs / "summary.txt").exists())

    def test_wrong_pinned_lean_fails(self):
        self.assert_failure(self.verify(STUB_LEAN_VERSION="4.19.0"), "Lean compiler pin mismatch")
        self.assertFalse(self.trace.exists())

    def test_unlisted_lean_file_cannot_sneak_into_audit(self):
        (self.root / "SumProduct/Undeclared.lean").touch()
        self.assert_failure(self.verify(), "Lean source manifest does not match")
        self.assertFalse(self.trace.exists())

    def test_changed_lean_source_is_rejected(self):
        (self.root / "SumProduct.lean").write_text("-- changed")
        self.assert_failure(self.verify(), "Lean source hash mismatch")
        self.assertFalse(self.trace.exists())

    def test_wrong_qiu_manifest_pin_fails_before_build(self):
        self.pins("a" * 40)
        self.assert_failure(self.verify(), "Qiu source pin mismatch")
        self.assertFalse(self.trace.exists())

    def test_missing_literal_positive_endpoint_is_a_failure(self):
        self.assert_failure(self.verify(STUB_DROP=INTEGER[-1]), "Missing exact theorem marker")
        self.assertNotIn("leanchecker", self.trace.read_text())

    def test_missing_proof_provenance_is_a_failure(self):
        self.assert_failure(self.verify(STUB_DROP_SCAN=INTEGER[-1]), "Missing proof ancestry marker")

    def test_failed_lean_audit_fails_even_with_all_expected_lines(self):
        self.assert_failure(self.verify(STUB_PROOF_AUDIT_RC="9"), "Verification step failed")
        self.assertNotIn("leanchecker", self.trace.read_text())

    def test_failed_kernel_replay_cannot_be_reported_as_success(self):
        self.assert_failure(self.verify(STUB_KERNEL_RC="7"), "Verification step failed")

    def test_nonempty_evidence_directory_is_not_reused(self):
        self.logs.mkdir()
        (self.logs / "stale").touch()
        self.assert_failure(self.verify(), "Log directory is not empty")
        self.assertFalse(self.trace.exists())


if __name__ == "__main__":
    unittest.main()
