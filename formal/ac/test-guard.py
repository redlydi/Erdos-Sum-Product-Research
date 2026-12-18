#!/usr/bin/env python3
"""Lean guard regression checks, including negative tests that must fail."""
from pathlib import Path
import os
import subprocess
import sys
import tempfile

project = Path(__file__).resolve().parent
# Resolve the selected compiler while still inside the pinned Lake project.
# A bare elan shim in the isolated fixture directory has no toolchain file.
selector = sys.argv[1] if len(sys.argv) > 1 else 'lean'
prefix = Path(subprocess.run(
    [selector, '--print-prefix'], cwd=project, check=True,
    text=True, capture_output=True,
).stdout.strip())
lean = prefix / 'bin' / ('lean.exe' if os.name == 'nt' else 'lean')
if not prefix.is_absolute() or not lean.is_file():
    raise SystemExit(f'Cannot resolve Lean compiler from {prefix}')
source = project / 'ACDependencyGuard.lean'
with tempfile.TemporaryDirectory(prefix='dot3-guard-') as name:
    path = Path(name)
    env = dict(os.environ, LEAN_PATH=str(path))
    def run(file, src, flags=(), failure=None):
        (path/file).write_text(src)
        process = subprocess.run([lean, *flags, file], cwd=path, env=env,
                                 text=True, capture_output=True)
        output = process.stdout + process.stderr
        if failure is None:
            ok = process.returncode == 0
        else:
            ok = process.returncode != 0 and failure in output
        if not ok:
            raise SystemExit(f'{file}: unexpected exit {process.returncode}\n{output}')
        print(f'{file}: observed expected {"rejection " + failure if failure else "acceptance"}')
    run(source.name, source.read_text(), ('-DwarningAsError=true', '-o', 'ACDependencyGuard.olean'))
    start = 'import ACDependencyGuard\n'
    run('Good.lean', start+'''
theorem gold : ∀ a : Nat, a = a := fun _ => rfl
#dot3_guard_imports [Init, Lean, Std] [ACDependencyGuard]
#dot3_guard_theorem gold : ∀ a : Nat, a = a
''', ('-DwarningAsError=true',))
    run('HiddenPremise.lean', start+'''
theorem fake : True → True := id
#dot3_guard_theorem fake : True
''', failure='DOT3_THEOREM_TYPE')
    run('Axiom.lean', start+'''
axiom invented : True
theorem fake : True := invented
#dot3_guard_theorem fake : True
''', failure='DOT3_AXIOM_DENIED')
    run('Sorry.lean', start+'''
theorem fake : True := by sorry
#dot3_guard_theorem fake : True
''', failure='DOT3_AXIOM_DENIED')
    run('Missing.lean', start+'''
def notATheorem : True := True.intro
#dot3_guard_theorem notATheorem : True
''', failure='DOT3_THEOREM_MISSING')
    run('FinishedExternal.lean', 'theorem finished : True := True.intro\n',
        ('-o', 'FinishedExternal.olean'))
    run('InnocentAdapter.lean', 'import FinishedExternal\ntheorem adapter : True := finished\n',
        ('-o', 'InnocentAdapter.olean'))
    run('TransitiveImport.lean', start+'''
import InnocentAdapter
#dot3_guard_imports [Init, Lean, Std] [ACDependencyGuard, InnocentAdapter]
#dot3_guard_theorem adapter : True
''', failure='DOT3_IMPORT_DENIED: module FinishedExternal')
