#!/usr/bin/env python3
"""Mechanical hygiene checks on the governance files.

    python3 scripts/audit.py            # report
    python3 scripts/audit.py --quiet    # only findings

Checks what a machine can check: that the files exist, that the numbering is consistent, that errata say
whether they were applied, that the report is not older than the code that produces it, that every
document has a status page, that archived readings carry a revision.

It cannot check whether anything is true, whether a proof is sound, whether a citation is used within its
hypotheses, or whether the work is worth doing. Passing this script means nothing except that the
bookkeeping is intact. Do not report it as verification.
"""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RESEARCH = ROOT / "research"

FAIL, WARN, OK, INFO = "FAIL", "WARN", "OK", "INFO"
findings: list[tuple[str, str]] = []


def add(level: str, msg: str) -> None:
    findings.append((level, msg))


def read(p: Path) -> str:
    return p.read_text(errors="replace") if p.is_file() else ""


def placeholders(text: str) -> int:
    return len(re.findall(r"\{\{[^}]*\}\}", text))


def check_files() -> bool:
    required = ["AGENTS.md", "METHOD.md", "PROJECT-BRIEF.md", "README.md", "CLAUDE.md",
                "research/KNOWLEDGE.md", "research/ERRATA.md", "research/RULES-INHERITED.md",
                "research/LITERATURE.md", "research/RESEARCH-USES.md",
                "research/experiments/claims.py", "research/experiments/run.py",
                "research/ROADMAP.md", "research/sources/SOURCES.md", "research/sources/PINS",
                "research/lean/STATUS.md", "research/lean/Parity/Parity/Hypotheses.lean",
                "research/lean/Parity/Parity/Axioms.lean", "research/inputs/2026-12-07-opening.md"]
    missing = [f for f in required if not (ROOT / f).is_file()]
    for f in missing:
        add(FAIL, f"missing: {f}")
    if not missing:
        add(OK, f"all {len(required)} governance files present")
    return not missing


def check_initialized() -> bool:
    k = read(RESEARCH / "KNOWLEDGE.md")
    n = placeholders(k)
    if n > 5:
        add(INFO, f"KNOWLEDGE.md still has {n} placeholders — the programme is not initialized; "
                  f"run prompts/00-initialize.md. Remaining checks are advisory.")
        return False
    if n:
        add(WARN, f"KNOWLEDGE.md has {n} placeholders left")
    return True


def check_knowledge(initialized: bool) -> None:
    k = read(RESEARCH / "KNOWLEDGE.md")
    for sec in ["## 0.", "## 0b.", "## 1.", "## 2.", "## 3.", "## 6."]:
        if sec not in k:
            add(FAIL, f"KNOWLEDGE.md: section {sec} is gone — keep the numbering, people learn where to look")

    fs = [int(m) for m in re.findall(r"^\s*>?\s*\**F(\d+)\.", k, re.M)]
    if len(fs) != len(set(fs)):
        dup = sorted({n for n in fs if fs.count(n) > 1})
        add(FAIL, f"KNOWLEDGE.md §3: duplicate fallacy numbers {dup}")
    if fs:
        gaps = sorted(set(range(1, max(fs) + 1)) - set(fs))
        if gaps:
            add(WARN, f"KNOWLEDGE.md §3: missing fallacy numbers {gaps} — entries are never deleted")
        add(OK, f"{len(set(fs))} fallacies recorded (F1–F{max(fs)})")
    elif initialized:
        add(WARN, "KNOWLEDGE.md §3 is empty. Either nothing has gone wrong yet, or errors are not being "
                  "written down. After a few days, the second is likelier than the first.")

    m = re.search(r"##\s*0b\..*?(?=\n##\s)", k, re.S)
    block = m.group(0) if m else ""
    if "DO NOT" not in block.upper():
        add(WARN, "KNOWLEDGE.md §0b has no do-not-claim list")
    elif initialized and placeholders(block.split("DO NOT", 1)[1][:600]) > 0:
        add(WARN, "KNOWLEDGE.md §0b: the do-not-claim list is still a placeholder")
    if "STOPPING" not in block.upper() and "stopping criterion" not in block:
        add(WARN, "KNOWLEDGE.md §0b has no stopping criterion — write it before you need it")


def check_errata() -> None:
    e = read(RESEARCH / "ERRATA.md")
    items = re.findall(r"^\s*>?\s*\*\*([AB]?\d+)\.(.*)$", e, re.M)
    keys = [k for k, _ in items]
    if len(keys) != len(set(keys)):
        add(FAIL, f"ERRATA.md: duplicate item numbers {sorted({k for k in keys if keys.count(k) > 1})}")
    # an item's text runs until the next item; look for an "Open:" marker in it
    blocks = re.split(r"(?m)^\s*>?\s*\*\*(?=[AB]?\d+\.)", e)[1:]
    for b in blocks:
        key = b.split(".", 1)[0]
        if "**Open:**" in b or "**Not applied:**" in b:
            if not key.startswith("A"):
                add(WARN, f"ERRATA.md: {key} is open — the same-day rule says apply it or mark the document "
                          f"'do not circulate'")
            else:
                add(INFO, f"ERRATA.md: {key} (against a source) is open")
    if keys:
        add(OK, f"{len(set(keys))} errata items recorded")


def check_claims(initialized: bool) -> None:
    sys.path.insert(0, str(RESEARCH / "experiments"))
    try:
        import claims  # type: ignore
    except Exception as exc:
        add(FAIL, f"research/experiments/claims.py does not import: {exc}")
        return
    keys = [k for k in claims.CLAIMS if k != "T0"]
    if not keys and initialized:
        add(WARN, "no claims registered besides the harness self-test T0 — the thesis is not being tested")
    for k, c in claims.CLAIMS.items():
        if len(c.refuted_if) < 15:
            add(FAIL, f"claim {k}: refuted_if is too thin to be a refutation condition")
        if placeholders(c.statement) or placeholders(c.refuted_if):
            add(WARN, f"claim {k}: still a placeholder")
    if keys:
        add(OK, f"{len(keys)} claims registered, each with a refutation condition")


def check_report_freshness() -> None:
    rep = RESEARCH / "experiments" / "REPORT.md"
    if not rep.is_file():
        add(WARN, "no research/experiments/REPORT.md — run `python3 research/experiments/run.py`")
        return
    sources = [RESEARCH / "experiments" / "claims.py", *(RESEARCH / "lib").glob("*.py"),
]
    newer = [p.name for p in sources if p.is_file() and p.stat().st_mtime > rep.stat().st_mtime]
    if newer:
        add(WARN, f"REPORT.md is older than {', '.join(newer)} — the numbers in the documents may no "
                  f"longer be what the code produces. Re-run the suite and diff.")
    else:
        add(OK, "REPORT.md is at least as new as the code that produces it")


def check_documents() -> None:
    for d in sorted(p for p in RESEARCH.glob("*") if p.is_dir() and (p / "STATUS.md").is_file()):
        st = read(d / "STATUS.md")
        if not re.search(r"^## \d{4}-\d{2}-\d{2}", st, re.M):
            add(WARN, f"{d.name}/STATUS.md has no dated entry")
    docs = sorted(p for p in RESEARCH.glob("*") if p.is_dir() and (p / "main.tex").is_file())
    if not docs:
        add(INFO, "no document with a main.tex yet")
        return
    for d in docs:
        tex = read(d / "main.tex")
        if not (d / "STATUS.md").is_file():
            add(FAIL, f"{d.name}: no STATUS.md")
        if not any((d / "scripts").glob("*.py")) and not any((d / "scripts").glob("*.ts")) \
                and placeholders(tex) < 5:
            add(WARN, f"{d.name}: no scripts/ — every number in a document comes from one")
        if "Disclosure" not in tex and "disclosure" not in tex:
            add(WARN, f"{d.name}: no disclosure section")
        n_todo = len(re.findall(r"\\todo\{", tex))
        if n_todo:
            add(INFO, f"{d.name}: {n_todo} \\todo markers")


def check_reviews() -> None:
    files = [p for p in (RESEARCH / "reviews").glob("*") if p.is_file() and p.name != "README.md"]
    if not files:
        add(WARN, "research/reviews/ is empty — nobody outside the sessions has read this work. "
                  "Nothing here may be called verified (AGENTS.md rule 12).")
        return
    bad = [p.name for p in files
           if not re.match(r"^\d{4}-\d{2}-\d{2}-.+-[0-9a-f]{7,40}\.", p.name)]
    for b in bad:
        add(WARN, f"reviews/{b}: filename carries no date and revision hash — "
                  f"use YYYY-MM-DD-<what>-<hash>.<ext>")
    add(OK, f"{len(files)} archived reading(s)")


def check_sources() -> None:
    """AGENTS rule 17 / METHOD "sources are pinned": every pinned file that is present locally must match."""
    import hashlib
    for line in read(RESEARCH / "sources" / "PINS").splitlines():
        if not line.strip() or line.startswith("#"):
            continue
        kind, digest, name = line.split(None, 2)
        f = (ROOT / name.strip()).resolve()
        if kind == "commit":
            import subprocess
            if not f.is_dir():
                add(INFO, f"pinned repository {name.strip()} is not present on this machine (not checked)")
                continue
            ok = subprocess.run(["git", "-C", str(f), "cat-file", "-e", digest + "^{commit}"],
                                capture_output=True).returncode == 0
            head = subprocess.run(["git", "-C", str(f), "rev-parse", "HEAD"], capture_output=True,
                                  text=True).stdout.strip()
            if not ok:
                add(WARN, f"pinned commit {digest[:9]} not found in {name.strip()}")
            elif head != digest:
                add(INFO, f"{f.name}: HEAD has moved past the pin {digest[:9]}; record a new pin in "
                          f"research/sources/SOURCES.md before quoting anything newer")
            else:
                add(OK, f"pinned repository {f.name} at {digest[:9]}")
            continue
        if not f.is_file():
            add(INFO, f"pinned source {name.strip()} is not present on this machine (not checked)")
        elif hashlib.sha256(f.read_bytes()).hexdigest() != digest:
            add(WARN, f"pinned source {name.strip()} differs from its pin: a new version exists. Record it "
                      f"in research/sources/SOURCES.md before quoting anything from it")
        else:
            add(OK, f"pinned source {Path(name.strip()).name} matches (sha256 {digest[:12]}…)")


def check_brief() -> None:
    b = read(ROOT / "PROJECT-BRIEF.md")
    n = b.count("[author]") + b.count("[authors]") + b.count("[pending:")
    if n:
        add(INFO, f"PROJECT-BRIEF.md: {n} item(s) awaiting the author ([author] / [pending: …])")


def check_lean() -> None:
    """AGENTS rules 1-4: no sorry, no axiom, every hyp_* listed with a status, every main theorem printed."""
    files = [p for p in (RESEARCH / "lean").rglob("*.lean") if ".lake" not in p.parts]
    if not files:
        add(FAIL, "no .lean files in research/lean — Lean is the ledger of this repository")
        return

    def code(p: Path) -> str:  # strip comments, so prose may mention the words
        t = re.sub(r"/-.*?-/", "", read(p), flags=re.S)
        return re.sub(r"--.*", "", t)

    with_sorry = [str(p.relative_to(ROOT)) for p in files if re.search(r"\b(sorry|admit)\b", code(p))]
    with_axiom = [str(p.relative_to(ROOT)) for p in files if re.search(r"^\s*axiom\b", code(p), re.M)]
    with_native = [str(p.relative_to(ROOT)) for p in files if re.search(r"\bnative_decide\b", code(p))]
    if with_axiom:
        add(FAIL, f"`axiom` declared in {', '.join(with_axiom)} — an unproved input is a `hyp_*` taken as "
                  f"an argument, never an axiom (AGENTS rule 3)")
    if with_sorry:
        add(WARN, f"`sorry` in {len(with_sorry)} Lean file(s): {', '.join(with_sorry[:5])} — nothing in them "
                  f"may be called proved; they must be listed IN PROGRESS in research/lean/STATUS.md")
    if with_native:
        add(WARN, f"`native_decide` in {', '.join(with_native)} — it adds an axiom; not in a main theorem")
    if not (with_sorry or with_axiom):
        add(OK, f"{len(files)} Lean file(s), no `sorry`, no `axiom`")

    status = read(RESEARCH / "lean" / "STATUS.md")
    hyps = sorted({m for p in files for m in re.findall(r"^\s*def\s+(hyp_\w+)", code(p), re.M)})
    unlisted = [h for h in hyps if h not in status]
    for h in unlisted:
        add(FAIL, f"hypothesis {h} is defined in Lean but has no row in research/lean/STATUS.md — every "
                  f"hypothesis has a status and a logical position (AGENTS rule 4)")
    if hyps and not unlisted:
        add(OK, f"{len(hyps)} named hypotheses, each with a row in lean/STATUS.md")

    axioms = code(RESEARCH / "lean" / "Parity" / "Parity" / "Axioms.lean")
    printed = set(re.findall(r"#print axioms\s+(?:Parity\.)?(\w+)", axioms))
    in_status = set(re.findall(r"`(?:Parity\.)?(\w+)`", status))
    thms = {m for p in files for m in re.findall(r"^\s*theorem\s+(\w+)", code(p), re.M)}
    missing = sorted((thms & in_status) - printed)
    if missing:
        add(WARN, f"theorems listed in lean/STATUS.md but not in Axioms.lean: {', '.join(missing)}")


def check_literature() -> None:
    lit = read(RESEARCH / "LITERATURE.md")
    n_unverified = len(re.findall(r"unverified", lit, re.I))
    if n_unverified > 1:  # one occurrence is the legend
        add(INFO, f"LITERATURE.md: {n_unverified - 1} source(s) marked unverified — they may not be cited")


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--quiet", action="store_true", help="only findings")
    args = ap.parse_args()

    if check_files():
        initialized = check_initialized()
        check_knowledge(initialized)
        check_errata()
        check_claims(initialized)
        check_report_freshness()
        check_documents()
        check_reviews()
        check_literature()
        check_sources()
        check_brief()
        check_lean()

    order = {FAIL: 0, WARN: 1, INFO: 2, OK: 3}
    for level, msg in sorted(findings, key=lambda f: order[f[0]]):
        if args.quiet and level == OK:
            continue
        print(f"{level:4}  {msg}")

    n_fail = sum(1 for lvl, _ in findings if lvl == FAIL)
    n_warn = sum(1 for lvl, _ in findings if lvl == WARN)
    print(f"\n{n_fail} failing, {n_warn} warnings.")
    print("This script checks bookkeeping only. It says nothing about whether anything here is true.")
    return 1 if n_fail else 0


if __name__ == "__main__":
    raise SystemExit(main())
