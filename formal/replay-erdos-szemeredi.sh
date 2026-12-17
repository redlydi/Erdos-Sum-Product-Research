#!/bin/bash
# Replay the published proof export for the readable Alpoge/anon project-03.
# Usage: bash replay-erdos-szemeredi.sh [working_directory]
set -euo pipefail
D=${1:-"$PWD/erdos-szemeredi-replay"}
mkdir -p "$D"; cd "$D"
url=https://math.mit.edu/~drew/alpoge-anon-claude/exports/03-effective-mordell-skolem-ridout/ErdosSzemerediProved.solution.ndjson.zst
curl -fsSL --retry 2 "$url" | zstd -dc > ErdosSzemerediProved.solution.ndjson
echo '1b14421dc5dd16cff69cd8f79ede1b56279ae5aec1cbb47fd192270fd2ad5343  ErdosSzemerediProved.solution.ndjson' | sha256sum -c -
curl -fsSL --retry 2 https://github.com/leanprover/lean4/releases/download/v4.36.0/lean-4.36.0-linux.tar.zst \
 | tar --zstd -x --strip-components=2 --wildcards '*/bin/nanoda_bin'
echo '8241c5e6baa29490aa118d382f97961b208ae730fdb96545c2abed74c9ece5a8  nanoda_bin' | sha256sum -c -
THREADS=${LEAN_REPLAY_THREADS:-6}
[[ "$THREADS" =~ ^[1-9][0-9]*$ ]] || { echo 'LEAN_REPLAY_THREADS must be a positive integer' >&2; exit 2; }
cat > es-nanoda.json <<EOF
{"export_file_path":"ErdosSzemerediProved.solution.ndjson","permitted_axioms":["propext","Classical.choice","Quot.sound"],"unpermitted_axiom_hard_error":true,"nat_extension":true,"string_extension":true,"unknown_pp_declar_hard_error":true,"pp_declars":["ErdosSzemerediProof.theoremProved"],"pp_to_stdout":true,"pp_options":{"proofs":false},"print_success_message":true,"num_threads":$THREADS}
EOF
./nanoda_bin es-nanoda.json
