#!/usr/bin/env python3
"""Offline check of scientific release paths, navigation and immutable evidence."""
from __future__ import annotations

import argparse
from collections import Counter
import hashlib
import html
import json
import os
from pathlib import Path, PurePosixPath
import re
import subprocess
from urllib.parse import unquote, urlsplit

HEX = re.compile(r"^[0-9a-f]{64}$")
MODULE = re.compile(r"^[A-Za-z_][A-Za-z_0-9]*(?:\.[A-Za-z_][A-Za-z_0-9]*)*$")
TERM = re.compile(
    r"(?i:\bdot[-_ ]?[123](?!\d)|\bastra\b|\bgrok\b|\bcursor/|\bcodex\b|"
    r"\breasoning[-_ ]+(?:level|effort)\b|\bagent[-_ ]+prompts?\b|"
    r"\b(?:subagent|multi-agent|spawn_agent)\b|\b(?:agent|worker|team)[-_ ]+player\b|"
    r"\b(?:dot|cursor)[-_ ]+(?:agent|orchestrator|subthread|review[ -]bot)\b|"
    r"\bplayer[-_ ]+\d+\b|\bresearch/(?:dot\d|astra|grok))|"
    r"\b(?:Maf|MAF|BREAKTHROUGH|ULTRA)\b")
PINNED_GITHUB = re.compile(
    r"https?://github\.com/[^/\s]+/[^/\s]+/(?:blob|tree|commit)/"
    r"[0-9a-f]{40}(?=[/\s#)\]>\x22\x27]|$)[^\s<>)\]\x22\x27]*")
PRIVATE = re.compile(r"(?i)\b(?:sandbox|skill|plugin|file):(?://)?/|"
                     r"/workspace/scratch(?:/|$)|/home/agent(?:/|$)|"
                     r"\.codex/sessions|(?:^|[\s\W])Sentinel_[0-9a-f]{12,}")
BINARY = {".olean", ".ilean", ".pyc", ".pyo", ".so", ".dylib", ".exe", ".dll", ".o"}
TEXT = {".md", ".markdown", ".tex", ".bib", ".lean", ".sh", ".py", ".js", ".json",
        ".toml", ".yaml", ".yml", ".cff", ".txt", ".log", ".sha256", ".html", ".svg"}
MD = {".md", ".markdown"}
SKIP_DIRS = {".git", ".lake", "__pycache__", "build", ".cache"}
TICK = chr(96)
FENCE = re.compile(r"^\s*(" + TICK + r"{3,}|~{3,})")
INLINE_CODE = re.compile(r"(" + TICK + r"+).*?\1")
HTML_ATTRIBUTE = re.compile(r"<[^>]*?\b(?:href|src)\s*=\s*['\"]([^'\"]+)['\"][^>]*>",
                            re.IGNORECASE)
REFDEF = re.compile(r"^\s{0,3}\[([^\]]+)\]:\s*(\S.*)$")
LINE_RANGE = re.compile(r"^L(\d+)(?:-L?(\d+))?$")
TXCMD = re.compile(r"\\(href|url|input|include|subfile|includegraphics|"
                   r"lstinputlisting|verbatiminput|addbibresource|bibliography|"
                   r"label|ref|eqref|autoref|pageref|cref|Cref|cite|citep|citet|textcite|"
                   r"parencite|nocite|bibitem)\*?(?:\s*\[[^\]\n]*\])*\s*\{")

def git(repo, *args):
    return subprocess.run(["git", "-C", str(repo), *args], capture_output=True, check=False)

def commit(repo, spec):
    p = git(repo, "rev-parse", "--verify", "--end-of-options", spec + "^{commit}")
    return p.stdout.decode("ascii").strip() if p.returncode == 0 else None

def git_blob(repo, sha, rel):
    p = git(repo, "show", f"{sha}:{rel}")
    return p.stdout if p.returncode == 0 else None

def digest(data):
    return hashlib.sha256(data).hexdigest()

def safe_rel(rel):
    p = PurePosixPath(rel)
    return bool(rel) and not p.is_absolute() and ".." not in p.parts and "\\" not in rel

def strip_spans(s, regexp):
    return regexp.sub(lambda m: " " * len(m.group(0)), s)

def markdown_lines(text):
    """Preserve line numbers; ignore fenced code and multiline HTML comments."""
    text = re.sub(r"<!--.*?(?:-->|$)", lambda m: re.sub(r"[^\n]", " ", m.group()), text,
                  flags=re.S)
    fenced = None
    for i, line in enumerate(text.splitlines(), 1):
        m = FENCE.match(line)
        if fenced:
            if m and m[1][0] == fenced[0] and len(m[1]) >= fenced[1] and not line[m.end():].strip():
                fenced = None
            yield i, ""
        elif m:
            fenced = m[1][0], len(m[1])
            yield i, ""
        else:
            yield i, line

def matching(s, start, opening, closing):
    depth, j = 1, start + 1
    while j < len(s):
        if s[j] == "\\":
            j += 2
            continue
        if s[j] == opening:
            depth += 1
        if s[j] == closing:
            depth -= 1
            if depth == 0:
                return j
        j += 1
    return None

def destination(s):
    s = s.lstrip()
    if s.startswith("<"):
        return s[1:s.index(">")] if ">" in s else ""
    return s.split(maxsplit=1)[0] if s else ""

def refkey(s):
    return " ".join(s.casefold().split())

def markdown_links(text):
    lines = list(markdown_lines(text))
    definitions = {}
    for i, line in lines:
        if m := REFDEF.match(line):
            definitions.setdefault(refkey(m[1]), destination(m[2]))
            yield i, destination(m[2]), False
    for i, raw in lines:
        if REFDEF.match(raw):
            continue
        line = strip_spans(raw, INLINE_CODE)
        for h in HTML_ATTRIBUTE.finditer(line):
            yield i, h[1], False
        cursor = 0
        while (j := line.find("[", cursor)) >= 0:
            end = matching(line, j, "[", "]")
            if end is None:
                break
            cursor = end + 1
            if cursor < len(line) and line[cursor] == "(":
                last = matching(line, cursor, "(", ")")
                if last is not None:
                    yield i, destination(line[cursor+1:last]), False
                    cursor = last + 1
            elif cursor < len(line) and line[cursor] == "[":
                last = matching(line, cursor, "[", "]")
                if last is not None:
                    target = refkey(line[cursor+1:last] or line[j+1:end])
                    if target not in definitions:
                        yield i, target, True
                    cursor = last + 1

def heading_slug(line):
    s = re.sub(r"<[^>]+>", "", html.unescape(line))
    s = re.sub(r"\[([^\]]*)\]\([^)]*\)", r"\1", s)
    s = s.strip().lower()
    return "".join("-" if c.isspace() else c for c in s if c.isalnum() or c in "-_" or c.isspace())

def heading_anchors(text):
    lines = list(markdown_lines(text))
    found, used = set(), Counter()
    for pos, (_, line) in enumerate(lines):
        for m in re.finditer(r"\b(?:id|name)\s*=\s*['\"]([^'\"]+)['\"]", line):
            found.add(m[1])
        atx = re.match(r"\s{0,3}#{1,6}\s+(.+?)\s*#*\s*$", line)
        setext = pos+1 < len(lines) and bool(re.match(r"\s{0,3}(?:=+|-+)\s*$",
                                                     lines[pos+1][1]))
        if atx or (line.strip() and setext):
            slug = heading_slug(atx[1] if atx else line)
            if slug:
                n = used[slug]
                candidate = slug if not n else f"{slug}-{n}"
                while candidate in found:
                    n += 1
                    candidate = f"{slug}-{n}"
                used[slug] = n+1
                found.add(candidate)
    return found

def tex_items(text):
    # A percent preceded by an even number of backslashes begins a comment.
    text = re.sub(r"(?m)(?<!\\)((?:\\\\)*)%[^\n]*", r"\1", text)
    text = re.sub(
        r"\\begin\{(verbatim\*?|lstlisting|minted)\}.*?\\end\{\1\}",
        lambda m: re.sub(r"[^\n]", " ", m.group()), text, flags=re.S)
    for m in TXCMD.finditer(text):
        end = matching(text, m.end()-1, "{", "}")
        if end is not None:
            yield text.count("\n", 0, m.start())+1, m[1], text[m.end():end].strip()

def active_files(root):
    p = git(root, "ls-files", "-z", "--cached", "--others", "--exclude-standard")
    if p.returncode == 0 and p.stdout:
        return sorted(set(Path(x.decode("utf-8", "surrogateescape")) for x in p.stdout.split(b"\0") if x))
    found = []
    for dirname, dirs, names in os.walk(root):
        dirs[:] = [d for d in dirs if d not in SKIP_DIRS]
        for name in names:
            found.append((Path(dirname) / name).relative_to(root))
        found.extend((Path(dirname) / d).relative_to(root) for d in dirs
                     if (Path(dirname) / d).is_symlink())
    return sorted(found)

class Audit:
    def __init__(self, args):
        self.a = args
        self.root = Path(args.root).resolve()
        self.repo = Path(args.baseline_repo or args.root).resolve()
        self.errors = []
        self.evidence = []
        self.links = 0
        self.docs = {}
        self.anchor_cache = {}

    def add(self, where, msg):
        self.errors.append((str(where), msg))

    def resolve(self, src, dest):
        parsed = urlsplit(dest)
        if parsed.scheme or parsed.netloc:
            return None, parsed.fragment, False
        rel = unquote(parsed.path)
        p = self.root / rel.lstrip("/") if rel.startswith("/") else self.root / src.parent / rel
        if not rel:
            p = self.root / src
        p = p.resolve()
        return p, unquote(parsed.fragment), not p.is_relative_to(self.root)

    def verify_link(self, src, lineno, raw):
        raw = html.unescape(re.sub(r"\\([()<> ])", r"\1", raw.strip()))
        if not raw:
            return
        self.links += 1
        where = f"{src}:{lineno}"
        try:
            path, anchor, escapes = self.resolve(src, raw)
        except (ValueError, OSError) as exc:
            self.add(where, f"invalid local or external URI {raw!r}: {exc}")
            return
        if path is None:
            if urlsplit(raw).scheme.lower() in {"file", "sandbox", "skill", "plugin"}:
                self.add(where, f"private or workspace reference {raw!r}")
            return  # External sources and archived GitHub URLs are not pinged.
        if escapes:
            self.add(where, f"local link escapes tree: {raw!r}")
            return
        if not path.exists():
            self.add(where, f"missing local target: {raw!r}")
            return
        if not anchor:
            return
        if path.is_dir():
            path = path / "README.md"
        if m := LINE_RANGE.fullmatch(anchor):
            lines = len(path.read_text(encoding="utf-8", errors="replace").splitlines()) if path.is_file() else 0
            if not (1 <= int(m[1]) <= int(m[2] or m[1]) <= lines):
                self.add(where, f"invalid source line anchor: {raw!r}")
        elif path.suffix.lower() in MD:
            if path not in self.anchor_cache:
                self.anchor_cache[path] = heading_anchors(path.read_text(encoding="utf-8")) if path.is_file() else set()
            if anchor not in self.anchor_cache[path]:
                self.add(where, f"missing Markdown anchor: {raw!r}")

    def tree(self):
        files = active_files(self.root)
        casefolded = {}
        for rel in files:
            if any(rel.match(glob) for glob in self.a.exclude):
                continue
            folded = str(rel).casefold()
            if folded in casefolded and casefolded[folded] != rel:
                self.add(rel, f"case-fold collision with {casefolded[folded]}")
            casefolded[folded] = rel
            p = self.root / rel
            if not p.resolve().is_relative_to(self.root):
                self.add(rel, "path or symlink escapes tree")
                continue
            if not p.is_file():
                self.add(rel, "listed release file is absent")
                continue
            if any(x in SKIP_DIRS for x in rel.parts) or p.suffix.lower() in BINARY:
                self.add(rel, "generated artifact must not be a release source")
                continue
            is_policy = rel.as_posix() in {"scripts/check-release-tree.py", "scripts/test-check-release-tree.py"}
            if not is_policy and (hit := TERM.search(rel.as_posix())):
                self.add(rel, f"release terminology in path: {hit.group()!r}")
            if p.suffix.lower() not in TEXT and p.name not in {"CITATION.cff", "LICENSE", "NOTICE", "lean-toolchain"}:
                continue
            try:
                content = p.read_text(encoding="utf-8")
            except UnicodeError:
                self.add(rel, "expected UTF-8 release text")
                continue
            if not is_policy:
                for i, line in enumerate(content.splitlines(), 1):
                    if m := TERM.search(strip_spans(line, PINNED_GITHUB)):
                        self.add(f"{rel}:{i}", f"release terminology: {m.group()!r}")
                    if m := PRIVATE.search(line):
                        self.add(f"{rel}:{i}", f"private or workspace reference: {m.group()!r}")
            if p.suffix.lower() in MD:
                for lineno, target, undefined in markdown_links(content):
                    if undefined:
                        self.add(f"{rel}:{lineno}", f"undefined reference: {target!r}")
                    else:
                        self.verify_link(rel, lineno, target)
            if p.suffix.lower() in {".tex", ".bib"}:
                self.docs[rel] = content
        self.evidence.append(f"scanned {len(files)} release paths, {self.links} Markdown/HTML link occurrences")

    def tex(self):
        labels, bib = set(), set()
        commands = []
        for src, content in self.docs.items():
            bib.update(re.findall(r"(?im)^\s*@\w+\s*[{(]\s*([^,\s]+)\s*,", content))
            if src.suffix.lower() != ".tex":
                continue
            for i, cmd, target in tex_items(content):
                commands.append((src, i, cmd, target))
                if cmd == "label":
                    labels.add(target)
                if cmd == "bibitem":
                    bib.add(target)
        extensions = {
            "input": (".tex",), "include": (".tex",), "subfile": (".tex",),
            "includegraphics": (".pdf", ".png", ".jpg", ".jpeg", ".eps", ".svg"),
            "addbibresource": (".bib",), "bibliography": (".bib",),
            "lstinputlisting": (), "verbatiminput": (),
        }
        for src, i, cmd, target in commands:
            where = f"{src}:{i}"
            if cmd in {"href", "url"}:
                self.verify_link(src, i, target)
            elif cmd in extensions:
                for name in target.split(",") if cmd == "bibliography" else [target]:
                    name = name.strip()
                    if not name or "\\" in name:
                        continue  # Dynamic macro-generated paths are outside static coverage.
                    anchorless = name.split("#", 1)[0]
                    variants = [anchorless]
                    if not Path(anchorless).suffix:
                        variants += [anchorless + ext for ext in extensions[cmd]]
                    candidates = [(self.root / base / v).resolve()
                                  for base in (src.parent, Path(".")) for v in variants]
                    contained = [p for p in candidates if p.is_relative_to(self.root)]
                    if not any(p.is_file() for p in contained):
                        self.add(where, f"missing LaTeX target: {name!r}")
            elif cmd in {"ref", "eqref", "autoref", "pageref", "cref", "Cref"}:
                for label in target.split(","):
                    if label.strip() not in labels:
                        self.add(where, f"missing LaTeX label: {label.strip()!r}")
            elif cmd in {"cite", "citep", "citet", "textcite", "parencite", "nocite"}:
                for key in target.split(","):
                    if key.strip() not in bib | {"*"}:
                        self.add(where, f"missing bibliography key: {key.strip()!r}")

    def proof_manifest(self):
        self.original = {}
        if not self.a.proof_ref:
            if self.a.mapping:
                self.add("provenance", "--mapping requires --proof-ref")
            return
        sha = commit(self.repo, self.a.proof_ref)
        if not sha:
            self.add("provenance", f"proof commit not available: {self.a.proof_ref}")
            return
        self.sha = sha
        manifest = self.a.proof_manifest
        if not safe_rel(manifest):
            self.add("provenance", f"unsafe proof manifest path: {manifest!r}")
            return
        data = git_blob(self.repo, sha, manifest)
        if data is None:
            self.add("provenance", f"missing source manifest at {sha}:{manifest}")
            return
        for i, line in enumerate(data.decode("utf-8").splitlines(), 1):
            parts = line.split(maxsplit=1)
            if len(parts) != 2 or not HEX.fullmatch(parts[0]) or not safe_rel(parts[1].lstrip("*")):
                self.add(f"{manifest}:{i}", "invalid SHA-256 manifest line")
                continue
            h, rel = parts[0], parts[1].lstrip("*")
            if rel in self.original:
                self.add(f"{manifest}:{i}", f"duplicate origin {rel}")
            blob = git_blob(self.repo, sha, rel)
            if blob is None or digest(blob) != h:
                self.add(f"{manifest}:{i}", f"source hash mismatch: {rel}")
            self.original[rel] = h
        self.evidence.append(f"checked proof commit {sha}, {len(self.original)} archived source hashes, manifest {digest(data)}")
        p = git(self.repo, "ls-tree", "-rz", "--full-tree", sha)
        if p.returncode:
            self.add("provenance", f"cannot read proof tree {sha}")
        else:
            self.evidence.append(f"proof tree {p.stdout.count(bytes([0]))} files, inventory digest {digest(p.stdout)}")
        if self.a.mapping and self.original:
            self.verify_mapping()

    def verify_mapping(self):
        try:
            m = json.loads(Path(self.a.mapping).read_text(encoding="utf-8"))
            records = m["files"]
            if not isinstance(records, list):
                raise ValueError("files is not an array")
        except (OSError, ValueError, KeyError) as e:
            self.add("provenance", f"cannot read mapping: {e}")
            return
        if m.get("base") != self.sha:
            self.add("provenance", f"mapping names the wrong baseline SHA: {m.get('base')!r}")
        seen = Counter()
        targets = set()
        documented = set()
        for r in records:
            if not isinstance(r, dict):
                self.add("mapping", f"malformed record {r!r}")
                continue
            rel, module = r.get("origin"), r.get("module")
            if not isinstance(rel, str) or rel not in self.original or r.get("origin_sha256") != self.original[rel]:
                self.add("mapping", f"origin missing or digest mismatch: {rel!r}")
                continue
            seen[rel] += 1
            if isinstance(r.get("changes"), str) and r["changes"].strip():
                documented.add(rel)
            if not isinstance(module, str) or not MODULE.fullmatch(module) or module in targets:
                self.add("mapping", f"invalid or duplicate target module: {module!r}")
                continue
            targets.add(module)
            path = (self.root / (module.replace(".", "/") + ".lean")).resolve()
            if not path.is_relative_to(self.root) or not path.is_file() or digest(path.read_bytes()) != r.get("sha256"):
                self.add("mapping", f"derived source missing or digest mismatch: {module}")
        for rel, count in sorted(seen.items()):
            if count > 1 and rel not in documented:
                self.add("mapping", f"undocumented split origin: {rel}")
        for rel in sorted(self.original.keys() - seen.keys()):
            self.add("mapping", f"source omitted: {rel}")
        self.evidence.append(f"checked source map: {len(seen)} historical inputs, {len(targets)} mapped modules")

    def archives(self):
        for spec in self.a.archive:
            old, sep, ref = spec.partition("=")
            if not sep or not ref.startswith("refs/"):
                self.add("archive", f"archive ref requires OLD=refs/...: {spec}")
                continue
            before, after = commit(self.repo, old), commit(self.repo, ref)
            if not before or not after:
                self.add("archive", f"archive ref or source commitment is absent: {spec}")
                continue
            if git(self.repo, "merge-base", "--is-ancestor", before, after).returncode:
                self.add("archive", f"archive ref {ref} does not preserve old history {before}")
                continue
            p = git(self.repo, "ls-tree", "-rz", "--full-tree", before)
            if p.returncode:
                self.add("archive", f"cannot read archived tree {before}")
            else:
                self.evidence.append(f"archived {before} via {ref} at {after}: "
                                     f"{p.stdout.count(bytes([0]))} paths, inventory digest {digest(p.stdout)}")

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", default=".", help="release tree (including untracked, non-ignored files)")
    parser.add_argument("--baseline-repo", help="Git clone with immutable proof and archive objects")
    parser.add_argument("--proof-ref", help="exact source snapshot commit")
    parser.add_argument("--proof-manifest", default="formal/native-ac/SOURCE.sha256",
                        help="source-hash manifest path at the historical proof snapshot")
    parser.add_argument("--mapping", help="optional JSON map from historical source digests to release modules")
    parser.add_argument("--archive", action="append", default=[], metavar="OLD=refs/...",
                        help="verify immutable old commit is reachable from declared archival ref")
    parser.add_argument("--exclude", action="append", default=[], metavar="GLOB",
                        help="explicit active-tree scope exclusions; does not affect provenance checks")
    parser.add_argument("--max-findings", type=int, default=80)
    args = parser.parse_args()
    audit = Audit(args)
    if not audit.root.is_dir():
        parser.error(f"not a directory: {audit.root}")
    audit.tree()
    audit.tex()
    audit.proof_manifest()
    audit.archives()
    for item in audit.evidence:
        print(item)
    for where, msg in audit.errors[:max(args.max_findings, 0)]:
        print(f"{where}: {msg}")
    if audit.errors:
        print(f"release check: {len(audit.errors)} finding(s); "
              f"showing {min(len(audit.errors), max(args.max_findings, 0))}")
        return 1
    print("release check: no findings")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
