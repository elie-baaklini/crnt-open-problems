#!/usr/bin/env python3
"""Run the solution checker on the fake submissions in tests/submissions/ and
compare each verdict with the expected one. Exit 0 only if all match.

    python3 tests/run_checker_tests.py
"""
import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SUB = ROOT / "tests" / "submissions"

# (file, problem id, expected verdict, expected result of the statement check or None)
CASES = [
    # The three required by the project plan:
    ("valid.lean", "test-problem", "accepted", "success"),
    ("uses_sorry.lean", "test-problem", "rejected", None),            # caught by text scan
    ("different_statement.lean", "test-problem", "rejected", "failure"),
    # Extra attempts to cheat:
    ("hidden_sorry.lean", "test-problem", "rejected", "success"),     # sorryAx, caught by axioms
    ("new_axiom.lean", "test-problem", "rejected", "success"),
    ("native_decide.lean", "test-problem", "rejected", "success"),
    # Policy: the statement must be literally `Crn.Problems.<Name>`, not its unfolding.
    ("unfolded_statement.lean", "test-problem", "rejected", "failure"),
    # A real, universe-polymorphic problem: statement must match, proof must fail.
    ("gac_statement_only.lean", "global-attractor-conjecture", "rejected", "success"),
]


def main() -> int:
    failures = 0
    for name, problem, want, want_stmt in CASES:
        proc = subprocess.run(
            [sys.executable, str(ROOT / "scripts" / "check_solution.py"), problem,
             str(SUB / name), "--json"],
            cwd=ROOT, capture_output=True, text=True)
        try:
            res = json.loads(proc.stdout)
        except json.JSONDecodeError:
            print(f"FAIL  {name}: checker printed no JSON\n{proc.stderr[-2000:]}")
            failures += 1
            continue
        got = res["verdict"]
        stmt = (res.get("comparator", {}).get("report", {})
                .get("compare_statements", {}).get("judgement"))
        ok = got == want and (want_stmt is None or stmt == want_stmt)
        failures += not ok
        print(f"{'pass' if ok else 'FAIL'}  {name:28} expected {want:8} got {got:8}"
              f" statement-check={stmt}  {'; '.join(res['reasons'])[:100]}")
    print(f"\n{len(CASES) - failures}/{len(CASES)} checker tests passed")
    return 1 if failures else 0


if __name__ == "__main__":
    sys.exit(main())
