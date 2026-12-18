#!/usr/bin/env bash
set -euo pipefail

readonly repo=redlydi/Erdos-Sum-Product-Research tag=v1.0.1 draft_id=488252271
readonly branch=release/zenodo-v1.0.1
readonly source=e1df9e096b13d41ac884b9b9ea4572777725c8af
readonly author_commit=5643bfd8c13f40eacc0011bf9607d0afe95bf94d
readonly main=aa6b7967ad4c7366e6460b9c78f31640902c10ce
readonly proof=1148ab07104e6960c2d54eb55b975543b3a05809
readonly file=Erdos-Szemeredi-v1.0.1.pdf
tree=$(realpath "${1:?checkout}")
out=$(realpath -m "${2:?temporary directory}")
assets="$out/assets"

test "$(git -C "$tree" rev-parse HEAD)" = "$source"
test "$(gh api "repos/$repo/git/ref/heads/main" --jq .object.sha)" = "$main"
test -z "$(git -C "$tree" ls-remote --refs origin "refs/tags/$tag")"
git -C "$tree" diff --quiet "$proof" "$source" -- SumProduct SumProduct.lean SOURCE.sha256 lean-toolchain lake-manifest.json lakefile.toml scripts
(cd "$tree"; sha256sum --strict --check --quiet SOURCE.sha256; python3 scripts/check-release-tree.py)
gh api "repos/$repo/releases/$draft_id" |
  jq -e --arg sha "$author_commit" '.draft and .tag_name=="v1.0.1" and .target_commitish==$sha' >/dev/null

mkdir -p "$assets"
gh release download "$tag" --repo "$repo" --dir "$assets" --pattern '*'
(cd "$assets"; sha256sum --strict --check SHA256SUMS)
test "$(cat "$assets/COMMIT")" = "$author_commit"
pdfinfo "$assets/$file" | grep -Eq '^Author:[[:space:]]+Ivan Blondin[[:space:]]*$'
pdftotext -layout "$assets/$file" "$out/paper.txt"
grep -Fq 'Independent Researcher' "$out/paper.txt"
grep -Fq 'blondivan52@gmail.com' "$out/paper.txt"

cp "$assets/$file" "$tree/paper/manuscript.pdf"
test "$(git -C "$tree" ls-remote --refs origin "refs/heads/$branch" | cut -f1)" = "$source"
pdf_blob=$(base64 -w0 "$assets/$file" | jq -Rs '{content:., encoding:"base64"}' |
  gh api --method POST "repos/$repo/git/blobs" --input - --jq .sha)
test "$pdf_blob" = "$(git -C "$tree" hash-object paper/manuscript.pdf)"
root_tree=$(git -C "$tree" rev-parse 'HEAD^{tree}')
tree_sha=$(jq -n --arg base "$root_tree" --arg pdf "$pdf_blob" \
  '{base_tree:$base,tree:[{path:"paper/manuscript.pdf",mode:"100644",type:"blob",sha:$pdf}]}' |
  gh api --method POST "repos/$repo/git/trees" --input - --jq .sha)
[[ "$tree_sha" =~ ^[0-9a-f]{40}$ ]]
target=$(jq -n --arg parent "$source" --arg tree "$tree_sha" \
  '{message:"Attach the verified author-attributed PDF to the manuscript-only archival candidate",parents:[$parent],tree:$tree}' |
  gh api --method POST "repos/$repo/git/commits" --input - --jq .sha)
[[ "$target" =~ ^[0-9a-f]{40}$ ]]
# Leave the candidate untagged and do not move any repo ref before approval.

curl -fsSL --retry 4 --retry-all-errors --max-time 25 \
  "https://codeload.github.com/$repo/zip/$target" -o "$out/Zenodo-Archive-Preview.zip"
python3 - "$tree" "$out/Zenodo-Archive-Preview.zip" <<'PY'
from pathlib import Path
import json, sys, zipfile
base=Path(sys.argv[1])
expected={'.zenodo.json','LICENSES/CC-BY-4.0.txt','README-ZENODO.md','paper/main.tex','paper/manuscript.pdf'}
expected |= {str(f.relative_to(base)) for f in (base/'paper/sections').glob('*.tex')}
with zipfile.ZipFile(sys.argv[2]) as z:
    files={i.filename.partition('/')[2]: i for i in z.infolist() if not i.is_dir()}
    assert set(files)==expected, f'Unexpected archive paths: {set(files)^expected}'
    for name in sorted(files):
        assert z.read(files[name]) == (base/name).read_bytes(), f'Mismatched archived bytes: {name}'
        print(name)
    d=json.loads(z.read(files['.zenodo.json']))
    assert d['license']=='cc-by-4.0' and d['upload_type']=='publication' and d['publication_type']=='preprint'
    assert d['creators']==[{'name':'Blondin, Ivan','affiliation':'Independent Researcher'}]
    print('AUTO_ZENODO_ARCHIVE_VERIFIED: exact manuscript-only allowlist; no Lean software or excluded adapters')
PY
cp "$tree/.zenodo.json" "$out/Zenodo-Metadata.json"
cp "$tree/.zenodo.json" "$assets/Zenodo-Manuscript-Metadata.json"
printf '%s\n' "$target" | tee "$out/COMMIT" >"$assets/COMMIT"
{
  printf '# Reproduction from a complete Git checkout\n\n'
  printf 'The verified checkout is commit `%s`. Use a Git clone, not the manuscript-only generated archive. The separately attached Apache code subset is not a full build and omits the two Qiu adapters.\n\n' "$target"
  cat "$tree/docs/reproducibility.md"
} >"$assets/REPRODUCIBILITY.md"
{
  printf 'Canonical dependency and provenance record: https://github.com/%s/blob/%s/docs/dependencies.md\n\n' "$repo" "$target"
  cat "$tree/docs/dependencies.md"
} >"$assets/DEPENDENCIES.md"

(cd "$assets"
  rm -- Zenodo-Software-Metadata.json
  sha256sum "$file" Erdos-Szemeredi-v1.0.1-LaTeX.tar.gz CC-BY-4.0.txt Zenodo-Manuscript-Metadata.json >Manuscript-SHA256SUMS
  sha256sum Erdos-Szemeredi-v1.0.1-Apache-source-subset.tar.gz REPRODUCIBILITY.md DEPENDENCIES.md COMMIT >Software-SHA256SUMS
  sha256sum "$file" Erdos-Szemeredi-v1.0.1-LaTeX.tar.gz Erdos-Szemeredi-v1.0.1-Apache-source-subset.tar.gz CC-BY-4.0.txt COMMIT REPRODUCIBILITY.md DEPENDENCIES.md Zenodo-Manuscript-Metadata.json Manuscript-SHA256SUMS Software-SHA256SUMS >SHA256SUMS
  sha256sum --strict --check SHA256SUMS
)
cat >"$out/notes.md" <<NOTES
# A spectral affine-collision proof of the integer sum–product bound

**Author and corresponding author:** Ivan Blondin (Independent Researcher),
[blondivan52@gmail.com](mailto:blondivan52@gmail.com).

This release is prepared to archive **one manuscript record** through the
GitHub–Zenodo integration. GitHub's generated source ZIP is manifest-checked:
it contains the CC BY 4.0 manuscript PDF and original LaTeX text, rights
notice, and deposit metadata. It contains **no Lean code or Qiu adapters**.
Zenodo archives that ZIP, not the assets attached below. No separate software
deposit is represented by that DOI. The [full Git checkout](https://github.com/$repo/tree/$target)
and its [reproduction instructions](https://github.com/$repo/blob/$target/docs/reproducibility.md)
are distinct from the manuscript-only export.

The GitHub attachments include the full LaTeX bundle and a separate
Apache-2.0 code subset. The latter is not a complete build and excludes the
two rights-reserved Qiu adapters. No new license is granted over any
third-party content. `SHA256SUMS` records the release-attachment checksums.

The Lean proofs, statement types and dependency pins are unchanged from the
[verified baseline](https://github.com/$repo/actions/runs/50344346362).
The manuscript and acknowledgments describe substantial AI assistance in
research, proof development and Lean formalization; named external results
are attributed. No claim is made of independent peer review or priority.

**Review status:** this is a draft. It has not been published or assigned a
release DOI. Publication awaits confirmation that this specific repository
is enabled in Zenodo and that this manuscript-only archive is approved.
NOTES

gh api "repos/$repo/releases/$draft_id" |
  jq -e --arg sha "$author_commit" '.draft and .tag_name=="v1.0.1" and .target_commitish==$sha' >/dev/null
gh release upload "$tag" --repo "$repo" --clobber \
  "$assets/COMMIT" "$assets/REPRODUCIBILITY.md" "$assets/DEPENDENCIES.md" \
  "$assets/Zenodo-Manuscript-Metadata.json" "$assets/Manuscript-SHA256SUMS" "$assets/Software-SHA256SUMS" "$assets/SHA256SUMS"
gh release delete-asset "$tag" Zenodo-Software-Metadata.json --repo "$repo" --yes
gh release edit "$tag" --repo "$repo" --draft=true --target "$target" \
  --title 'v1.0.1: Rational affine collisions and the integer sum–product theorem' --notes-file "$out/notes.md"
gh api "repos/$repo/releases/$draft_id" >"$out/release.json"
jq -e --arg sha "$target" '.draft and .tag_name=="v1.0.1" and .target_commitish==$sha and (.assets | length==11)' "$out/release.json" >/dev/null
mkdir "$out/recheck"
gh release download "$tag" --repo "$repo" --dir "$out/recheck" --pattern '*'
(cd "$out/recheck"; sha256sum --strict --check SHA256SUMS)
cmp "$assets/SHA256SUMS" "$out/recheck/SHA256SUMS"
jq '{html_url,id,target_commitish,draft,assets:[.assets[]|{name,size,digest}]}' "$out/release.json"
