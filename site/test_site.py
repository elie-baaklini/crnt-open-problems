#!/usr/bin/env python3
"""Tests for the static site. Builds it into a temporary folder and checks that:

- every listed problem has a page and an agent brief, and unlisted ones (the checker's
  test problem) have neither;
- every internal link and asset on every page resolves to a built file;
- each brief quotes the challenge, the problem file and the definitions *verbatim*, so an
  agent never works from a paraphrase of the statement;
- each problem page shows the Lean statement block taken from the Lean file;
- api/problems.json parses and lists exactly the listed problems.

    python3 site/test_site.py
"""

from __future__ import annotations

import html
import json
import re
import sys
import tempfile
from html.parser import HTMLParser
from pathlib import Path

SITE = Path(__file__).resolve().parent
ROOT = SITE.parent
sys.path.insert(0, str(SITE))
import build  # noqa: E402


class Links(HTMLParser):
    def __init__(self):
        super().__init__()
        self.links: list[str] = []
        self.ids: set[str] = set()

    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        if "id" in a:
            self.ids.add(a["id"])
        for key in ("href", "src"):
            if key in a and a[key]:
                self.links.append(a[key])


def main() -> int:
    failures: list[str] = []

    def check(cond: bool, msg: str) -> None:
        if not cond:
            failures.append(msg)

    with tempfile.TemporaryDirectory() as tmp:
        out = Path(tmp) / "site"
        build.build(out)
        problems = json.loads(json.dumps(build.load_problems()))
        listed = [p for p in problems if p["listed"]]
        unlisted = [p for p in problems if not p["listed"]]
        check(len(listed) >= 1, "no listed problems")

        for p in listed:
            page = out / "p" / p["id"] / "index.html"
            brief = out / "p" / p["id"] / "agent.txt"
            check(page.is_file(), f"missing page for {p['id']}")
            check(brief.is_file(), f"missing agent.txt for {p['id']}")
            if brief.is_file():
                text = brief.read_text(encoding="utf-8")
                check(build.read(p["challenge_path"]).strip() in text,
                      f"{p['id']}: brief does not quote {p['challenge_path']} verbatim")
                check(build.read(p["lean_file"]).strip() in text,
                      f"{p['id']}: brief does not quote {p['lean_file']} verbatim")
                for f in build.DEF_FILES + build.SANITY_FILES:
                    check(build.read(f).strip() in text,
                          f"{p['id']}: brief does not quote {f} verbatim")
                check("$" not in text.split("Your task")[0],
                      f"{p['id']}: unconverted $ in the brief's informal statement")
            if page.is_file():
                shown = html.unescape(re.sub(r"<[^>]+>", "", page.read_text(encoding="utf-8")))
                check(p["statement_block"] in shown,
                      f"{p['id']}: page does not show the Lean statement block verbatim")
                check(f"theorem solution : {p['lean_name']}" in shown,
                      f"{p['id']}: page does not show the challenge theorem")
        for p in unlisted:
            check(not (out / "p" / p["id"]).exists(), f"unlisted problem {p['id']} was published")

        api = json.loads((out / "api" / "problems.json").read_text(encoding="utf-8"))
        check(sorted(x["id"] for x in api["problems"]) == sorted(p["id"] for p in listed),
              "api/problems.json does not list exactly the listed problems")

        pages = sorted(out.rglob("*.html"))
        check(len(pages) >= 6, "too few pages built")
        for f in pages:
            parser = Links()
            parser.feed(f.read_text(encoding="utf-8"))
            for link in parser.links:
                if re.match(r"^(https?:|mailto:)", link):
                    continue
                target, _, frag = link.partition("#")
                dest = (f.parent / target).resolve() if target else f
                if dest.is_dir():
                    dest = dest / "index.html"
                rel = f.relative_to(out)
                if not dest.exists():
                    failures.append(f"{rel}: broken link {link}")
                elif frag and dest == f and frag not in parser.ids:
                    failures.append(f"{rel}: missing anchor #{frag}")
                if dest.exists() and out.resolve() not in dest.resolve().parents:
                    failures.append(f"{rel}: link {link} leaves the site")

    for msg in failures:
        print("FAIL", msg)
    print(f"site tests: {'all passed' if not failures else f'{len(failures)} failure(s)'}")
    return 1 if failures else 0


if __name__ == "__main__":
    sys.exit(main())
