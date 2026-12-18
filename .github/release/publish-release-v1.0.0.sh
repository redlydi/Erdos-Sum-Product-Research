#!/usr/bin/env bash
set -euo pipefail

readonly repo=redlydi/Erdos-Sum-Product-Research
readonly tag=v1.0.0
readonly target=1148ab07104e6960c2d54eb55b975543b3a05809
readonly checked_tree=37e859bc2a915a23b0c9d550df7439535a9a51ea
readonly lean_run=50344346362 manuscript_run=50344346493 hygiene_run=50344346477
tree=$(realpath "${1:?expected checked-out main revision}")
out=$(realpath "${2:?expected temporary output directory}")
readonly base=Erdos-Szemeredi-v1.0.0

assert_main() {
  test "$(gh api "repos/$repo/git/ref/heads/main" --jq .object.sha)" = "$target"
}
check_run() {
  local id=$1 name=$2
  gh api "repos/$repo/actions/runs/$id" | jq -e --arg sha "$target" --arg name "$name" '
    .name == $name and .head_branch == "main" and .head_sha == $sha and
    .event == "push" and .status == "completed" and .conclusion == "success"
  ' >/dev/null
}

test "$(git -C "$tree" rev-parse HEAD)" = "$target"
test "$(git -C "$tree" rev-parse 'HEAD^{tree}')" = "$checked_tree"
assert_main
check_run "$lean_run" 'Lean proof verification'
check_run "$manuscript_run" 'Manuscript'
check_run "$hygiene_run" 'Release tree hygiene'
(cd "$tree"; sha256sum --strict --check --quiet SOURCE.sha256)

mkdir -p "$out/download" "$out/assets" "$out/latex"
bundle="$out/download"
assets="$out/assets"
gh run download "$manuscript_run" --repo "$repo" --name "scientific-edition-$target" --dir "$bundle"
test "$(cat "$bundle/COMMIT")" = "$target"
(cd "$bundle"; sha256sum --strict --check SHA256SUMS)
gzip -dc "$bundle/source.tar.gz" | cmp - <(git -C "$tree" archive --format=tar --prefix=erdos-szemeredi/ "$target")
test "$(head -c 5 "$bundle/manuscript.pdf")" = '%PDF-'

cp "$bundle/source.tar.gz" "$assets/$base-source.tar.gz"
cp "$bundle/manuscript.pdf" "$assets/$base.pdf"
cp "$bundle/COMMIT" "$assets/COMMIT"
cp "$tree/docs/reproducibility.md" "$assets/REPRODUCIBILITY.md"

git -C "$tree" archive "$target:paper" | tar -xf - -C "$out/latex"
(cd "$out/latex"; env -u GH_TOKEN latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error main.tex)
test -s "$out/latex/main.bbl"
tar --sort=name --owner=0 --group=0 -cf - -C "$out/latex" main.tex main.bbl references.bib sections |
  gzip -n >"$assets/$base-LaTeX.tar.gz"
(cd "$assets"; sha256sum "$base.pdf" "$base-source.tar.gz" "$base-LaTeX.tar.gz" REPRODUCIBILITY.md COMMIT >SHA256SUMS; sha256sum --strict --check SHA256SUMS)

if [[ ${PREPARE_ONLY:-0} == 1 ]]; then exit 0; fi

assert_main
if [[ -n $(git -C "$tree" ls-remote --refs origin "refs/tags/$tag") ]]; then
  echo "Refusing to overwrite an existing release tag." >&2
  exit 1
fi

cat >"$out/notes.md" <<NOTES
# A spectral affine-collision proof of the integer sum–product bound

This edition publishes the original rational Affine Collision formalization
and the positive and signed integer Erdős–Szemerédi endpoints. The release
tree is byte-for-byte identical to the verified scientific candidate. The
Lean proofs, theorem statements, and pinned dependencies are unchanged.

- [Main commit](https://github.com/$repo/commit/$target)
- [Lean verification](https://github.com/$repo/actions/runs/$lean_run)
- [Manuscript build](https://github.com/$repo/actions/runs/$manuscript_run)
- [Release tree hygiene](https://github.com/$repo/actions/runs/$hygiene_run)

The full source archive includes the Lean and LaTeX sources, dependency
locks, rights notice, citation metadata, and reproduction instructions.
The standalone LaTeX archive also includes the generated bibliography.
Verify downloaded assets with \`sha256sum --strict --check SHA256SUMS\`.

AI systems assisted with research, formalization, and documentation; see
[Acknowledgments](https://github.com/$repo/blob/$target/ACKNOWLEDGMENTS.md)
and [Dependencies](https://github.com/$repo/blob/$target/docs/dependencies.md).
Machine verification is not peer review. This release makes no claim of
priority or independent scientific recognition. The repository rights
notice is unchanged.
NOTES

files=("$base.pdf" "$base-source.tar.gz" "$base-LaTeX.tar.gz" REPRODUCIBILITY.md COMMIT SHA256SUMS)
args=()
for f in "${files[@]}"; do args+=("$assets/$f"); done
gh release create "$tag" "${args[@]}" --repo "$repo" --draft --target "$target" \
  --title 'v1.0.0: Rational affine collisions and the integer sum–product theorem' --notes-file "$out/notes.md"
draft_id=$(gh release view "$tag" --repo "$repo" --json databaseId --jq .databaseId)
[[ "$draft_id" =~ ^[0-9]+$ ]]
gh api "repos/$repo/releases/$draft_id" >"$out/draft.json"
jq -e --arg sha "$target" '.draft and .target_commitish == $sha and (.assets | length == 6)' "$out/draft.json" >/dev/null
for f in "${files[@]}"; do
  jq -e --arg f "$f" --argjson size "$(stat -c %s "$assets/$f")" \
    'any(.assets[]; .name == $f and .size == $size and .state == "uploaded")' "$out/draft.json" >/dev/null
done
mkdir "$out/recheck"
gh release download "$tag" --repo "$repo" --dir "$out/recheck" --pattern '*'
(cd "$out/recheck"; sha256sum --strict --check SHA256SUMS)
cmp "$assets/SHA256SUMS" "$out/recheck/SHA256SUMS"
assert_main
gh release edit "$tag" --repo "$repo" --draft=false --latest
gh release view "$tag" --repo "$repo" --json isDraft,isPrerelease,tagName,url,assets |
  jq -e --arg tag "$tag" '.tagName == $tag and (.isDraft | not) and (.isPrerelease | not) and (.assets | length == 6)'
test "$(git -C "$tree" ls-remote origin "refs/tags/$tag" | cut -f1)" = "$target"
