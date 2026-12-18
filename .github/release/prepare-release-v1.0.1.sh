#!/usr/bin/env bash
set -euo pipefail

readonly repo=redlydi/Erdos-Sum-Product-Research
readonly name=Erdos-Szemeredi-v1.0.1
readonly tag=v1.0.1
readonly sha=aa6b7967ad4c7366e6460b9c78f31640902c10ce
readonly proof=1148ab07104e6960c2d54eb55b975543b3a05809
readonly proof_run=50344346362
readonly first='SumProduct/Arithmetic/RelativeBlockSampling.lean'
readonly second='SumProduct/Arithmetic/RelativeDigits.lean'
tree=$(realpath "${1:?checkout}")
out=$(realpath "${2:?temporary directory}")
assets="$out/assets"

assert_main() { test "$(gh api "repos/$repo/git/ref/heads/main" --jq .object.sha)" = "$sha"; }
check_run() {
  gh api "repos/$repo/actions/runs/$1" | jq -e --arg sha "$2" --arg name "$3" '
    .name == $name and .head_branch == "main" and .head_sha == $sha and
    .event == "push" and .status == "completed" and .conclusion == "success"
  ' >/dev/null
}

test "$(git -C "$tree" rev-parse HEAD)" = "$sha"
assert_main
check_run "$proof_run" "$proof" 'Lean proof verification'
check_run "${PAPER_RUN:?}" "$sha" 'Manuscript'
check_run "${HYGIENE_RUN:?}" "$sha" 'Release tree hygiene'
git -C "$tree" diff --quiet "$proof" "$sha" -- SumProduct SumProduct.lean SOURCE.sha256 lean-toolchain lake-manifest.json lakefile.toml scripts
(cd "$tree"; sha256sum --strict --check --quiet SOURCE.sha256)

mkdir -p "$assets" "$out/article" "$out/code" "$out/latex"
gh run download "$PAPER_RUN" --repo "$repo" --name "scientific-edition-$sha" --dir "$out/article"
test "$(cat "$out/article/COMMIT")" = "$sha"
(cd "$out/article"; sha256sum --strict --check SHA256SUMS)
gzip -dc "$out/article/source.tar.gz" | cmp - <(git -C "$tree" archive --format=tar --prefix=erdos-szemeredi/ "$sha")
test "$(head -c 5 "$out/article/manuscript.pdf")" = '%PDF-'
cp "$out/article/manuscript.pdf" "$assets/$name.pdf"
cp "$out/article/COMMIT" "$assets/COMMIT"
cp "$tree/LICENSES/CC-BY-4.0.txt" "$assets/CC-BY-4.0.txt"

git -C "$tree" archive "$sha:paper" | tar -xf - -C "$out/latex"
(cd "$out/latex"; env -u GH_TOKEN latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error main.tex)
test -s "$out/latex/main.bbl"
tar --sort=name --owner=0 --group=0 -cf - -C "$out/latex" main.tex main.bbl references.bib sections |
  gzip -n >"$assets/$name-LaTeX.tar.gz"

git -C "$tree" archive "$sha" -- SumProduct SumProduct.lean scripts .github/workflows lakefile.toml lean-toolchain lake-manifest.json LICENSE LICENSES NOTICE |
  tar -xf - -C "$out/code"
test -f "$out/code/$first" && test -f "$out/code/$second"
rm -- "$out/code/$first" "$out/code/$second"
test ! -e "$out/code/$first" && test ! -e "$out/code/$second"
cat >"$out/code/README-APACHE-SUBSET.md" <<'NOTE'
# Apache-2.0 software subset

This is a distribution of original project code, not a complete buildable
proof checkout. Two local adapters derived in part from Xihe Qiu's V9.lean
are intentionally omitted because their redistribution/relicensing terms
have not been established. See LICENSE and NOTICE.

Only the scope identified as Apache-2.0 is covered by that grant. The
included CC BY text is for reference to the separate manuscript license;
the manuscript is not part of this software-only archive.

Dependency lockfiles record provenance and do not bundle dependencies.
Consult the repository's verification and rights review before attempting a
complete build or redistributing material outside this subset.
NOTE
tar --sort=name --owner=0 --group=0 -cf - -C "$out/code" . |
  gzip -n >"$assets/$name-Apache-source-subset.tar.gz"
tar -tzf "$assets/$name-Apache-source-subset.tar.gz" >"$out/subset-list"
if grep -Fx -e "./$first" -e "./$second" "$out/subset-list"; then exit 1; fi

files=("$name.pdf" "$name-LaTeX.tar.gz" "$name-Apache-source-subset.tar.gz" CC-BY-4.0.txt COMMIT)
(cd "$assets"; sha256sum "${files[@]}" >SHA256SUMS; sha256sum --strict --check SHA256SUMS)
[[ ${PREPARE_ONLY:-0} != 1 ]] || exit 0

assert_main
test -z "$(git -C "$tree" ls-remote --refs origin "refs/tags/$tag")"
cat >"$out/notes.md" <<NOTES
# Licensing update — v1.0.1 (draft)

This edition licenses the original software under Apache License 2.0 and
the original manuscript under Creative Commons Attribution 4.0 International.
For the precise scopes, exclusions, upstream credit and deposit choices, see
[Licensing](https://github.com/$repo/blob/$sha/docs/licensing.md).

**The Apache source asset is a subset, not a complete buildable distribution.**
Two local adapters with text matching Xihe Qiu's V9.lean are excluded and
their rights have not been cleared. The CC BY grant covers only the original
manuscript content, not third-party materials or fonts. The release is kept
as a draft pending a decision about distributing the complete repository
snapshot.

The mathematical content, Lean sources, pinned dependencies, and
[v1.0.0](https://github.com/$repo/releases/tag/v1.0.0) release assets were not
changed. [Licensing commit](https://github.com/$repo/commit/$sha).
NOTES
args=()
for f in "${files[@]}" SHA256SUMS; do args+=("$assets/$f"); done
gh release create "$tag" "${args[@]}" --repo "$repo" --draft --target "$sha" \
  --title 'v1.0.1: Scoped licenses for software and manuscript' --notes-file "$out/notes.md"
gh release view "$tag" --repo "$repo" --json isDraft,tagName,targetCommitish,url,databaseId,assets | tee "$out/release.json" |
  jq -e --arg sha "$sha" '.isDraft and .tagName=="v1.0.1" and .targetCommitish==$sha and (.assets | length == 6)'
mkdir "$out/recheck"
gh release download "$tag" --repo "$repo" --dir "$out/recheck" --pattern '*'
(cd "$out/recheck"; sha256sum --strict --check SHA256SUMS)
cmp "$assets/SHA256SUMS" "$out/recheck/SHA256SUMS"
jq '{url,databaseId,targetCommitish,isDraft}' "$out/release.json"
