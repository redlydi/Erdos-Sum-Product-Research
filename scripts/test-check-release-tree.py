#!/usr/bin/env python3
"""Offline regression fixtures for release checks."""
from pathlib import Path
import hashlib
import os
import subprocess
import sys
import tempfile
import unittest

CHECK = Path(__file__).resolve().with_name("check-release-tree.py")


class Fixtures(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)

    def put(self, rel, s):
        path = self.root / rel
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(s, encoding="utf-8")
        return path

    def audit(self, *args):
        return subprocess.run([sys.executable, str(CHECK), "--root", str(self.root), *args],
                              capture_output=True, text=True, check=False)

    def git(self, *args):
        env = os.environ | {"GIT_AUTHOR_NAME": "Fixture", "GIT_AUTHOR_EMAIL": "test@example.org",
                            "GIT_COMMITTER_NAME": "Fixture", "GIT_COMMITTER_EMAIL": "test@example.org"}
        return subprocess.check_output(["git", "-C", str(self.root), *args], env=env, text=True).strip()

    def test_existing_links_anchors_refs_and_fenced_examples(self):
        self.put("README.md", """# Proof
[notes](docs/README.md#preuve-écrite-1)
[alpha][ref]
[read the sample](docs/a(b).md#intro)
<a href="docs/a%28b%29.md#intro">sample</a>
[Lean](Code.lean#L1-L2)
[ref]: <docs/a(b).md#intro> "a title"
'''md
[not a link](absent.md)
'''
[external](https://example.org/cite)
""".replace("'''", chr(96)*3))
        self.put("docs/README.md", "# Preuve écrite\n\n## Preuve écrite\n")
        self.put("docs/a(b).md", "# intro\n")
        self.put("Code.lean", "def Player := Bool\ndef field (cursor : Nat) := cursor\n")
        proc = self.audit()
        self.assertEqual(proc.returncode, 0, proc.stdout + proc.stderr)

    def test_bad_path_unknown_anchor_and_reference_fail(self):
        self.put("README.md", "[file](missing.md)\n[anchor](#bad)\n[unknown][ref]\n")
        proc = self.audit()
        self.assertEqual(proc.returncode, 1, proc.stdout + proc.stderr)
        for msg in ("missing local target", "missing Markdown anchor", "undefined reference"):
            self.assertIn(msg, proc.stdout)

    def test_tex_graphics_and_references(self):
        self.put("paper.tex", r"\input{part}" + "\n" + r"\includegraphics[width=.4\textwidth]{fig}" +
                 "\n" + r"\eqref{eq:one}\cite{primary}\addbibresource{refs.bib}")
        self.put("part.tex", r"\label{eq:one}" + "\n" + r"%\input{absent}")
        self.put("fig.svg", "<svg></svg>")
        self.put("refs.bib", "@article{primary, title={Primary}}")
        proc = self.audit()
        self.assertEqual(proc.returncode, 0, proc.stdout + proc.stderr)
        self.put("paper.tex", r"\input{absent}\Cref{eq:two}\citep{secondary}")
        proc = self.audit()
        self.assertEqual(proc.returncode, 1, proc.stdout + proc.stderr)
        for msg in ("missing LaTeX target", "missing LaTeX label", "missing bibliography key"):
            self.assertIn(msg, proc.stdout)

    def test_staffing_history_and_local_paths_flagged_but_math_is_not(self):
        self.put("README.md", "The dot product and the ultra-metric define this object.\n"
                 "A Player acts in the Lean game. Lowercase cursor is a parser position.\n")
        self.assertEqual(self.audit().returncode, 0)
        self.put("README.md", "Agent " + "Player 6" + " used reasoning " + "level " + "UL" + "TRA.\n"
                 "M" + "af left /workspace/" + "scratch/private.\n")
        proc = self.audit()
        self.assertEqual(proc.returncode, 1, proc.stdout + proc.stderr)
        self.assertIn("release terminology", proc.stdout)
        self.assertIn("private or workspace reference", proc.stdout)

    def test_verified_manifest_and_archive_ref(self):
        self.git("init", "-q")
        src = self.put("Old.lean", "def v := 3\n")
        h = hashlib.sha256(src.read_bytes()).hexdigest()
        self.put("evidence/SOURCE.sha256", f"{h}  Old.lean\n")
        self.git("add", ".")
        self.git("commit", "-qm", "snapshot")
        sha = self.git("rev-parse", "HEAD")
        self.git("tag", "archive-verified")
        opts = ("--proof-ref", sha, "--proof-manifest", "evidence/SOURCE.sha256",
                "--archive", f"{sha}=refs/tags/archive-verified")
        proc = self.audit(*opts)
        self.assertEqual(proc.returncode, 0, proc.stdout + proc.stderr)
        self.assertIn(f"archived {sha}", proc.stdout)
        proc = self.audit("--archive", f"{sha}=refs/tags/nonexistent")
        self.assertEqual(proc.returncode, 1, proc.stdout + proc.stderr)
        self.assertIn("archive ref", proc.stdout)

    def test_immutable_archive_url_does_not_flag_historical_slug(self):
        old_name = "dot" + "3-historical.md"
        self.put("README.md", "[Historical proof](https://github.com/x/y/blob/" + "a"*40 + "/" + old_name + ")\n")
        proc = self.audit()
        self.assertEqual(proc.returncode, 0, proc.stdout + proc.stderr)
        self.put("README.md", "[Historical proof](https://github.com/x/y/blob/main/" + old_name + ")\n")
        self.assertIn("release terminology", self.audit().stdout)

    def test_release_link_cannot_leave_root(self):
        self.put("README.md", "[outside](../private.txt)\n")
        proc = self.audit()
        self.assertEqual(proc.returncode, 1, proc.stdout + proc.stderr)
        self.assertIn("local link escapes tree", proc.stdout)


if __name__ == "__main__":
    unittest.main()
