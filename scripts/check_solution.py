#!/usr/bin/env python3
"""Check a proposed solution to one problem in this repository.

Usage:
    scripts/check_solution.py <problem-id> <solution.lean> [--json]

<problem-id> is the name of a file in problems/ without `.json`, e.g.
`global-attractor-conjecture`.

A solution is a single Lean file that contains

    theorem solution : Crn.Problems.<LeanName> := ...

(copy `Challenges/<LeanName>.lean` and replace the `sorry`). The checker:

  (a) builds the file against the Lean toolchain and Mathlib pinned in
      `lean-toolchain` and `lake-manifest.json`;
  (b) confirms that `solution` proves exactly the statement in the challenge file,
      which is the problem's `def ... : Prop` in `Crn/Problems/`;
  (c) rejects `sorry`, `admit`, and every axiom other than propext, Classical.choice
      and Quot.sound (so also new `axiom`s, `native_decide`, etc.), and replays the
      proof through Lean's kernel.

Steps (b) and (c), and the build in (a), are done by `lake comparator`, the checker
that ships with Lean. It builds the solution inside a `bwrap` sandbox with no
network and compares the solution with the challenge after export, so code in the
submission cannot tamper with the result. This script adds a plain-text scan for
`sorry`/`admit` (for a clearer error message) and refuses to run when the trusted
files (problem statements, challenges, lakefile, manifest) have local changes.

Exit codes: 0 accepted, 1 rejected, 2 could not run the check.
"""

from __future__ import annotations

import argparse
import json
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PERMITTED_AXIOMS = ["propext", "Classical.choice", "Quot.sound"]
THEOREM_NAME = "solution"
STAGING = ROOT / "Submission.lean"  # the `Submission` lean_lib in lakefile.toml
# Files a submission must not be able to change. The CI workflow takes these from the
# base branch; locally we refuse to run if they differ from the last commit.
TRUSTED_PATHS = ["Crn", "Challenges", "problems", "lakefile.toml", "lake-manifest.json",
                 "lean-toolchain", "scripts"]
FORBIDDEN_WORDS = re.compile(r"\b(sorry|admit)\b")


class CheckError(Exception):
    """The check could not be run (exit code 2)."""


def load_problem(problem_id: str) -> dict:
    if not re.fullmatch(r"[a-z0-9][a-z0-9-]*", problem_id):
        raise CheckError(f"invalid problem id {problem_id!r}")
    path = ROOT / "problems" / f"{problem_id}.json"
    if not path.is_file():
        known = sorted(p.stem for p in (ROOT / "problems").glob("*.json"))
        raise CheckError(f"unknown problem {problem_id!r}; known problems: {', '.join(known)}")
    meta = json.loads(path.read_text())
    challenge = ROOT / (meta["challenge_module"].replace(".", "/") + ".lean")
    if not challenge.is_file():
        raise CheckError(f"challenge file {challenge.relative_to(ROOT)} is missing")
    return meta


def trusted_files_clean() -> list[str]:
    """Return trusted paths with uncommitted changes (empty list if clean)."""
    try:
        out = subprocess.run(
            ["git", "status", "--porcelain", "--", *TRUSTED_PATHS],
            cwd=ROOT, capture_output=True, text=True, check=True).stdout
    except (OSError, subprocess.CalledProcessError) as e:
        raise CheckError(f"could not run git to verify trusted files: {e}") from e
    return [line for line in out.splitlines() if line.strip()]


def strip_comments(src: str) -> str:
    """Remove Lean comments (`-- ...` and nested `/- ... -/`), keeping string literals."""
    out, i, depth, n = [], 0, 0, len(src)
    while i < n:
        if depth == 0 and src[i] == '"':
            j = i + 1
            while j < n and src[j] != '"':
                j += 2 if src[j] == "\\" else 1
            out.append(src[i:j + 1])
            i = j + 1
        elif src.startswith("/-", i):
            depth += 1
            i += 2
        elif depth > 0 and src.startswith("-/", i):
            depth -= 1
            i += 2
        elif depth == 0 and src.startswith("--", i):
            while i < n and src[i] != "\n":
                i += 1
        else:
            if depth == 0:
                out.append(src[i])
            elif src[i] == "\n":
                out.append("\n")  # keep line numbers
            i += 1
    return "".join(out)


def text_scan(src: str) -> list[str]:
    problems = []
    for lineno, line in enumerate(strip_comments(src).splitlines(), 1):
        m = FORBIDDEN_WORDS.search(line)
        if m:
            problems.append(f"line {lineno}: uses `{m.group(1)}`")
    return problems


def run_comparator(meta: dict) -> tuple[int, dict | None, str]:
    config = {
        "challenge_module": meta["challenge_module"],
        "solution_module": "Submission",
        "theorem_names": [THEOREM_NAME],
        "permitted_axioms": PERMITTED_AXIOMS,
    }
    with tempfile.NamedTemporaryFile("w", suffix=".json", delete=False) as f:
        json.dump(config, f)
        config_path = f.name
    try:
        proc = subprocess.run(
            ["lake", "comparator", "--config", config_path, "--json"],
            cwd=ROOT, capture_output=True, text=True)
    except FileNotFoundError as e:
        raise CheckError("`lake` not found; install elan (see README)") from e
    finally:
        Path(config_path).unlink(missing_ok=True)
    try:
        report = json.loads(proc.stdout)
    except json.JSONDecodeError:
        report = None
    return proc.returncode, report, proc.stdout + proc.stderr


STEP_LABELS = [
    ("resolve_dependencies", "resolve pinned dependencies"),
    ("build_challenge", "build challenge"),
    ("export_challenge", "export challenge"),
    ("build_solution", "(a) build solution against pinned Mathlib"),
    ("export_solution", "export solution"),
    ("compare_statements", "(b) statement is exactly the problem"),
    ("check_axioms", "(c) only propext, Classical.choice, Quot.sound"),
]


def mark(judgement: str) -> str:
    return {"success": "ok", "skipped": "skipped"}.get(judgement, "FAIL")


def step_output(step: dict) -> str:
    out = step.get("output") or {}
    if "proc" in out:
        return (out["proc"].get("stdout", "") + out["proc"].get("stderr", "")).strip()
    if "str" in out:
        return out["str"].get("string", "").strip()
    return ""


def summarize(report: dict) -> list[str]:
    lines = []
    steps = report.get("report", {})
    for key, label in STEP_LABELS:
        if key in steps:
            j = steps[key].get("judgement", "?")
            lines.append(f"  [{mark(j)}] {label}")
            if mark(j) == "FAIL":
                detail = step_output(steps[key])
                if detail:
                    lines.extend("        " + l for l in detail.splitlines()[-25:])
    for kernel, r in (steps.get("kernel_reports") or {}).items():
        j = r.get("judgement", "?")
        lines.append(f"  [{mark(j)}] (c) kernel replay: {kernel}")
        if mark(j) == "FAIL":
            detail = step_output(r)
            if detail:
                lines.extend("        " + l for l in detail.splitlines()[-25:])
    return lines


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("problem_id")
    ap.add_argument("solution", type=Path)
    ap.add_argument("--json", action="store_true", help="print a JSON verdict")
    args = ap.parse_args()

    result = {"problem": args.problem_id, "solution": str(args.solution),
              "verdict": None, "reasons": []}

    def finish(verdict: str, code: int) -> int:
        result["verdict"] = verdict
        if args.json:
            print(json.dumps(result, indent=2))
        else:
            print(f"\n{verdict.upper()}: {args.solution} for problem {args.problem_id}")
            for r in result["reasons"]:
                print(f"  - {r}")
        return code

    try:
        meta = load_problem(args.problem_id)
        if not args.solution.is_file():
            raise CheckError(f"solution file {args.solution} not found")
        dirty = trusted_files_clean()
        if dirty:
            raise CheckError("trusted files have local changes; commit or revert them first:\n    "
                             + "\n    ".join(dirty))
        src = args.solution.read_text()
    except CheckError as e:
        result["reasons"].append(str(e))
        return finish("error", 2)

    log = (lambda m: print(m, file=sys.stderr)) if args.json else print
    log(f"Checking {args.solution} against {meta['lean_name']} ({meta['name']})")

    scan = text_scan(src)
    if scan:
        result["reasons"].extend(scan)
        return finish("rejected", 1)
    log("  [ok] no `sorry` or `admit` in the source")

    if STAGING.exists():
        STAGING.unlink()
    shutil.copyfile(args.solution, STAGING)
    try:
        code, report, raw = run_comparator(meta)
    except CheckError as e:
        result["reasons"].append(str(e))
        return finish("error", 2)
    finally:
        STAGING.unlink(missing_ok=True)

    if report is None:
        result["reasons"].append("lake comparator produced no report:\n" + raw[-3000:])
        return finish("error", 2)

    for line in summarize(report):
        log(line)
    result["comparator"] = report

    if code == 0 and report.get("judgement") == "accepted":
        return finish("accepted", 0)
    if code == 1:
        failed = [label for key, label in STEP_LABELS
                  if report.get("report", {}).get(key, {}).get("judgement") not in (None, "success", "skipped")]
        failed += [f"kernel {k}" for k, r in (report.get("report", {}).get("kernel_reports") or {}).items()
                   if r.get("judgement") not in ("success", "skipped")]
        result["reasons"].append("failed: " + "; ".join(failed or ["see comparator output"]))
        return finish("rejected", 1)
    result["reasons"].append(f"lake comparator could not run (exit {code})")
    return finish("error", 2)


if __name__ == "__main__":
    sys.exit(main())
