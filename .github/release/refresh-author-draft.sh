#!/usr/bin/env bash
set -euo pipefail

readonly repo=redlydi/Erdos-Sum-Product-Research tag=v1.0.1
readonly source=5643bfd8c13f40eacc0011bf9607d0afe95bf94d
readonly source_tree=cff2b034c67ae930d14bad813b749f86ebbd16cb
readonly licensed=aa6b7967ad4c7366e6460b9c78f31640902c10ce
readonly proof=1148ab07104e6960c2d54eb55b975543b3a05809 draft_id=488252271
readonly name=Erdos-Szemeredi-v1.0.1
readonly omit_a=SumProduct/Arithmetic/RelativeBlockSampling.lean
readonly omit_b=SumProduct/Arithmetic/RelativeDigits.lean
tooling=$(realpath "$(dirname "$0")")
tree=$(realpath "${1:?expected source checkout}")
out=$(realpath -m "${2:?expected output path}")
assets="$out/assets"

test "$(git -C "$tree" rev-parse HEAD)" = "$source"
test "$(git -C "$tree" rev-parse 'HEAD^{tree}')" = "$source_tree"
test "$(gh api "repos/$repo/git/ref/heads/main" --jq .object.sha)" = "$licensed"
git -C "$tree" diff --quiet "$proof" "$source" -- SumProduct SumProduct.lean SOURCE.sha256 lean-toolchain lake-manifest.json lakefile.toml scripts
(cd "$tree"; sha256sum --strict --check --quiet SOURCE.sha256; python3 scripts/check-release-tree.py)
test -z "$(git -C "$tree" ls-remote --refs origin "refs/tags/$tag")"

mkdir -p "$assets" "$out/latex" "$out/code"
git -C "$tree" archive "$source:paper" | tar -xf - -C "$out/latex"
(cd "$out/latex"; env -u GH_TOKEN latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error main.tex)
test -s "$out/latex/main.bbl"
pdftotext -layout "$out/latex/main.pdf" "$out/paper.txt"
grep -Fq 'Ivan Blondin' "$out/paper.txt"
grep -Fq 'Independent Researcher' "$out/paper.txt"
grep -Fq 'blondivan52@gmail.com' "$out/paper.txt"
cp "$out/latex/main.pdf" "$assets/$name.pdf"
cp "$tree/LICENSES/CC-BY-4.0.txt" "$assets/CC-BY-4.0.txt"
tar --sort=name --owner=0 --group=0 -cf - -C "$out/latex" main.tex main.bbl references.bib sections |
  gzip -n >"$assets/$name-LaTeX.tar.gz"

git -C "$tree" archive "$source" -- SumProduct SumProduct.lean scripts .github/workflows lakefile.toml lean-toolchain lake-manifest.json LICENSE LICENSES NOTICE |
  tar -xf - -C "$out/code"
test ! -e "$out/code/$omit_a" && test ! -e "$out/code/$omit_b"
cat >"$out/code/README-APACHE-SUBSET.md" <<'NOTE'
# Apache-2.0 software subset

This is not a complete or autonomous build distribution. RelativeBlockSampling.lean
and RelativeDigits.lean are omitted because no grant was established for
redistributing the upstream-derived passages under the project's Apache
license. Imports and separately fetched dependencies retain their own terms.

Use the precise Git revision in the release COMMIT and the reproduction
instructions to locate the verification checkout, rather than expecting this
subset to build. No new license over the omitted adapters is implied.
NOTE
tar --sort=name --owner=0 --group=0 -cf - -C "$out/code" . |
  gzip -n >"$assets/$name-Apache-source-subset.tar.gz"
tar -tzf "$assets/$name-Apache-source-subset.tar.gz" >"$out/subset-list"
if grep -Fx -e "./$omit_a" -e "./$omit_b" "$out/subset-list"; then exit 1; fi

printf '%s\n' "$source" >"$assets/COMMIT"
{
  printf '# Reproduction from a complete Git checkout\n\n'
  printf 'This Apache deposit is a non-buildable subset. Obtain the verification checkout using a Git clone and check out commit `%s`. Generated source archives do not include the two excluded adapters. Their upstream-derived expression is not licensed by this release. Fetch the external packages at the pins recorded in the lockfile.\n\n' "$source"
  printf 'Reference instructions: https://github.com/%s/blob/%s/docs/reproducibility.md\n\n' "$repo" "$source"
  cat "$tree/docs/reproducibility.md"
} >"$assets/REPRODUCIBILITY.md"
{
  printf 'Exact dependency and provenance record: https://github.com/%s/blob/%s/docs/dependencies.md\n\n' "$repo" "$source"
  cat "$tree/docs/dependencies.md"
} >"$assets/DEPENDENCIES.md"
cp "$tooling/zenodo-manuscript.json" "$assets/Zenodo-Manuscript-Metadata.json"
cp "$tooling/zenodo-software.json" "$assets/Zenodo-Software-Metadata.json"
(cd "$assets"; sha256sum "$name.pdf" "$name-LaTeX.tar.gz" CC-BY-4.0.txt >Manuscript-SHA256SUMS)
(cd "$assets"; sha256sum "$name-Apache-source-subset.tar.gz" REPRODUCIBILITY.md DEPENDENCIES.md COMMIT >Software-SHA256SUMS)
files=("$name.pdf" "$name-LaTeX.tar.gz" "$name-Apache-source-subset.tar.gz" CC-BY-4.0.txt COMMIT REPRODUCIBILITY.md DEPENDENCIES.md Zenodo-Manuscript-Metadata.json Zenodo-Software-Metadata.json Manuscript-SHA256SUMS Software-SHA256SUMS)
(cd "$assets"; sha256sum "${files[@]}" >SHA256SUMS; sha256sum --strict --check SHA256SUMS)

cat >"$out/notes.md" <<NOTES
# A spectral affine-collision proof of the integer sum–product bound

**Author and corresponding author:** Ivan Blondin (Independent Researcher),
[blondivan52@gmail.com](mailto:blondivan52@gmail.com).

This draft is awaiting the author's confirmation before publication. It
provides the CC BY 4.0 manuscript and a separate Apache-2.0 software subset.
The software subset is not a complete build: the two rights-excluded Qiu
adapters are omitted. See the [rights review](https://github.com/$repo/blob/$source/docs/licensing.md).

A clean [Lean 4.34.1 verification](https://github.com/$repo/actions/runs/50344346362)
checked the exact rational Affine Collision proposition and the integer
endpoints, with only propext, Classical.choice and Quot.sound. The credited
manuscript changes no proof, theorem, or pinned dependency. AI systems
substantially assisted mathematical research, proof development and Lean
formalization. The article credits Xihe Qiu and the other external
mathematical sources. No independent peer review or priority is claimed.

**Zenodo:** manuscript (preprint, CC BY 4.0) and software (Apache-2.0 subset)
are separate deposits. Their related identifiers are to be linked after
reservation of the two draft DOIs. No DOI has been assigned by this job.
NOTES

draft_json="$out/old-draft.json"
gh api "repos/$repo/releases/$draft_id" >"$draft_json"
jq -e --arg sha "$licensed" '.draft and .tag_name=="v1.0.1" and .target_commitish==$sha' "$draft_json" >/dev/null
args=()
for f in "${files[@]}" SHA256SUMS; do args+=("$assets/$f"); done
gh release upload "$tag" "${args[@]}" --repo "$repo" --clobber
gh release edit "$tag" --repo "$repo" --draft=true --target "$source" \
  --title 'v1.0.1: Rational affine collisions and the integer sum–product theorem' --notes-file "$out/notes.md"
gh api "repos/$repo/releases/$draft_id" >"$out/new-draft.json"
jq -e --arg sha "$source" '.draft and .tag_name=="v1.0.1" and .target_commitish==$sha and (.assets | length==12)' "$out/new-draft.json" >/dev/null
mkdir "$out/recheck"
gh release download "$tag" --repo "$repo" --dir "$out/recheck" --pattern '*'
(cd "$out/recheck"; sha256sum --strict --check SHA256SUMS)
cmp "$assets/SHA256SUMS" "$out/recheck/SHA256SUMS"
jq '{html_url,id,target_commitish,draft,assets:[.assets[]|{name,size,digest}]}' "$out/new-draft.json"
