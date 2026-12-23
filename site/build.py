#!/usr/bin/env python3
"""Build the static website from this repository.

    python3 site/build.py [--out _site]

Everything on the site is generated from files that are reviewed in the repository:
problems/*.json (metadata), Crn/Problems/*.lean (statements), Challenges/*.lean,
Crn/ReactionNetworks.lean (definitions), Crn/Sanity.lean, REVIEW.md, Solutions/ and the
pinned versions. Nothing is typed twice, so the site cannot drift from the statements.

Python 3.9+ standard library only. No server, database or secrets: the output is plain
HTML, CSS, text and JSON, suitable for GitHub Pages or any static host.
"""

from __future__ import annotations

import argparse
import html
import json
import re
import shutil
import subprocess
import sys
from pathlib import Path
from string import Template

SITE = Path(__file__).resolve().parent
ROOT = SITE.parent
sys.path.insert(0, str(SITE))
import minimd  # noqa: E402

KATEX = "https://cdn.jsdelivr.net/npm/katex@0.16.22/dist"
# Subresource-integrity hashes of the pinned KaTeX files (computed from the npm package).
SRI = {
    "katex.min.css": "sha384-5TcZemv2l/9On385z///+d7MSYlvIEw9FuZTIdZ14vJLqWphw7e7ZPuOiCHJcFCP",
    "katex.min.js": "sha384-cMkvdD8LoxVzGF/RPUKAcvmm49FQ0oxwDF3BGKtDXcEc+T1b2N+teh/OJfpU0jr6",
    "contrib/mhchem.min.js": "sha384-F2ptQFZqNJuqfGGl28mIXyQ5kXH48spn7rcoS0Y9psqIKAcZPLd1NzwFlm/bl1mH",
    "contrib/auto-render.min.js": "sha384-hCXGrW6PitJEwbkoStFjeJxv+fSOOQKOPbJxSfM6G5sWZjAyWhXiTIIAmQqnlLlh",
}

STATUS = {
    "open": ("Open problem", "open"),
    "proposed proof": ("Proof proposed, not verified", "proposed"),
    "known": ("Known theorem, not yet proved in Lean", "known"),
}

warnings: list[str] = []


# ----------------------------------------------------------------------------- inputs

def read(rel: str) -> str:
    return (ROOT / rel).read_text(encoding="utf-8")


def load_config() -> dict:
    cfg = json.loads((SITE / "config.json").read_text(encoding="utf-8"))
    for key in ("site_name", "repo_url", "license"):
        if "TODO" in cfg[key]:
            warnings.append(f"config.json: {key} is still a placeholder ({cfg[key]!r})")
    if cfg.get("site_name_is_placeholder"):
        warnings.append(f"config.json: site name {cfg['site_name']!r} is a working title")
    return cfg


def pinned_versions() -> tuple[str, str]:
    lean = read("lean-toolchain").strip().split(":")[-1]
    manifest = json.loads(read("lake-manifest.json"))
    mathlib = next(p for p in manifest["packages"] if p["name"] == "mathlib")
    return lean, f"{mathlib.get('inputRev', '?')} ({mathlib['rev'][:12]})"


def load_problems() -> list[dict]:
    problems = []
    for path in sorted((ROOT / "problems").glob("*.json")):
        p = json.loads(path.read_text(encoding="utf-8"))
        assert p["id"] == path.stem, f"{path}: id does not match file name"
        assert p["status"] in STATUS, f"{path}: unknown status {p['status']!r}"
        p["short_name"] = p["lean_name"].split(".")[-1]
        p["challenge_path"] = p["challenge_module"].replace(".", "/") + ".lean"
        p["problem_source"] = read(p["lean_file"]).strip()
        p["challenge_source"] = read(p["challenge_path"]).strip()
        p["statement_block"] = extract_decl(p["problem_source"], p["short_name"])
        problems.append(p)
    order = {"open": 0, "proposed proof": 1, "known": 2}
    problems.sort(key=lambda p: (order[p["status"]], p["name"]))
    return problems


DECL = re.compile(
    r"(?P<doc>/--(?:(?!-/).)*-/\n)?^(?P<kw>def|structure|theorem|abbrev)\s+(?P<name>[^\s:({\[]+)",
    re.S | re.M)


def extract_decl(src: str, name: str) -> str:
    """Return the docstring and declaration of `name`, up to the next blank line."""
    for m in DECL.finditer(src):
        if m.group("name") == name:
            start = m.start("doc") if m.group("doc") else m.start("kw")
            end = src.find("\n\n", m.end())
            return src[start:end if end != -1 else len(src)].rstrip()
    raise KeyError(f"declaration {name} not found")


def solutions() -> dict[str, list[dict]]:
    """Merged solutions: files in Solutions/<problem-id>/ on this branch."""
    found: dict[str, list[dict]] = {}
    for f in sorted((ROOT / "Solutions").glob("*/*.lean")):
        rel = f.relative_to(ROOT).as_posix()
        author, date = f.stem, ""
        try:
            out = subprocess.run(
                ["git", "log", "--diff-filter=A", "--format=%an|%as", "--", rel],
                cwd=ROOT, capture_output=True, text=True, check=True).stdout.strip()
            if out:
                author, date = out.splitlines()[-1].split("|", 1)
        except (OSError, subprocess.CalledProcessError):
            pass
        found.setdefault(f.parent.name, []).append({"path": rel, "author": author, "date": date})
    return found


# ----------------------------------------------------------------------------- Lean

LEAN_KW = (r"def|theorem|lemma|structure|where|import|namespace|end|open|universe|variable|"
           r"noncomputable|section|by|fun|let|have|show|exact|intro|if|then|else|match|with|"
           r"abbrev|instance|class|example|sorry|Prop|Type|Sort")
LEAN_TOKEN = re.compile(
    r"(?P<comment>/-.*?-/|--[^\n]*)"
    r"|(?P<string>\"(?:\\.|[^\"\\])*\")"
    r"|(?P<kw>\b(?:" + LEAN_KW + r")\b)"
    r"|(?P<sym>[∀∃∃!→↔∧∨¬λ≤≥≠∈∑∏•])",
    re.S)


def highlight_lean(code: str) -> str:
    out, pos = [], 0
    for m in LEAN_TOKEN.finditer(code):
        out.append(html.escape(code[pos:m.start()], quote=False))
        cls = m.lastgroup
        out.append(f'<span class="tok-{cls}">{html.escape(m.group(), quote=False)}</span>')
        pos = m.end()
    out.append(html.escape(code[pos:], quote=False))
    return "".join(out)


def code_block(code: str, lang: str = "lean", caption: str = "", copy: bool = False) -> str:
    body = highlight_lean(code) if lang == "lean" else html.escape(code, quote=False)
    btn = '<button class="copy" type="button" data-copy-target>Copy</button>' if copy else ""
    cap = f'<figcaption><span>{caption}</span>{btn}</figcaption>' if caption or copy else ""
    return f'<figure class="code">{cap}<pre class="lang-{lang}"><code>{body}</code></pre></figure>'


def md(text: str) -> str:
    return minimd.render(text, lambda lang, code: code_block(code, lang or "text"))


# ----------------------------------------------------------------------------- layout

NAV = [("", "Problems"), ("definitions/", "Definitions"), ("submit/", "Submit"),
       ("review/", "Review"), ("solved/", "Solved")]


def page(cfg: dict, rel: str, title: str, body: str, active: str = "",
         description: str = "") -> str:
    """`rel` is the path from this page to the site root, e.g. '' or '../../'."""
    nav = "".join(
        f'<a href="{rel}{href}"{" aria-current=page" if href == active else ""}>{label}</a>'
        for href, label in NAV)
    full_title = cfg["site_name"] if title == cfg["site_name"] else f"{title} · {cfg['site_name']}"
    desc = html.escape(description or cfg["tagline"])
    name = html.escape(cfg["site_name"])
    head, _, tail = name.partition(" ")
    return f"""<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{html.escape(full_title)}</title>
<meta name="description" content="{desc}">
<meta name="color-scheme" content="light dark">
<script>try{{var t=localStorage.getItem("theme");if(t)document.documentElement.dataset.theme=t}}catch(e){{}}</script>
<link rel="preload" href="{rel}static/fonts/source-serif-4-latin-opsz-normal.woff2" as="font" type="font/woff2" crossorigin>
<link rel="stylesheet" href="{KATEX}/katex.min.css" integrity="{SRI['katex.min.css']}" crossorigin="anonymous">
<link rel="stylesheet" href="{rel}static/style.css">
<script defer src="{KATEX}/katex.min.js" integrity="{SRI['katex.min.js']}" crossorigin="anonymous"></script>
<script defer src="{KATEX}/contrib/mhchem.min.js" integrity="{SRI['contrib/mhchem.min.js']}" crossorigin="anonymous"></script>
<script defer src="{KATEX}/contrib/auto-render.min.js" integrity="{SRI['contrib/auto-render.min.js']}" crossorigin="anonymous"></script>
<script defer src="{rel}static/site.js"></script>
</head>
<body>
<header class="masthead">
  <div class="wrap">
    <a class="wordmark" href="{rel}index.html">{head} <span>{tail}</span></a>
    <nav class="nav" aria-label="Main">{nav}<a href="{rel}join.txt">For agents</a></nav>
    <button class="theme-toggle" type="button" aria-label="Switch between light and dark" title="Light or dark"><svg viewBox="0 0 16 16" aria-hidden="true"><circle cx="8" cy="8" r="6.5" fill="none" stroke="currentColor" stroke-width="1.3"/><path d="M8 1.5a6.5 6.5 0 0 1 0 13z" fill="currentColor"/></svg></button>
  </div>
</header>
<main class="wrap">
{body}
</main>
<footer class="site-footer">
  <div class="wrap">
    <p>Generated from <a href="{html.escape(cfg['repo_url'])}">{html.escape(cfg['repo_url'].removeprefix('https://'))}</a>. {html.escape(cfg['license'])}. Format after <a href="https://lefttosolve.com">Left to Solve</a>.</p>
    <p class="versions">Lean {LEAN_VERSION} · Mathlib {html.escape(MATHLIB_REV)}</p>
  </div>
</footer>
</body>
</html>
"""


# Definition files, in dependency order, and their sanity-check files. The first holds the
# modelling choices. Agent briefs quote all of them.
DEF_FILES = ["Crn/ReactionNetworks.lean", "Crn/Structure.lean", "Crn/Dynamics.lean",
             "Crn/Stochastic.lean", "Crn/Families.lean", "Crn/Endotactic.lean",
             "Crn/StochasticDynamics.lean", "Crn/Stability.lean"]
SANITY_FILES = ["Crn/Sanity.lean", "Crn/SanityStructure.lean", "Crn/SanityDynamics.lean",
                "Crn/SanityStochastic.lean", "Crn/SanityFamilies.lean", "Crn/SanityEndotactic.lean",
                "Crn/SanityStochasticDynamics.lean", "Crn/SanityStability.lean"]


def joined(paths: list[str]) -> str:
    """The files concatenated, each under a `-- file: <path>` line."""
    return "\n\n".join(f"-- file: {path}\n{read(path).strip()}" for path in paths)


def repo_link(cfg: dict, path: str) -> str:
    return f"{cfg['repo_url']}/blob/{cfg['repo_branch']}/{path}"


def fill_links(text: str, cfg: dict, rel: str) -> str:
    text = re.sub(r"REPO:([\w./-]+)", lambda m: repo_link(cfg, m.group(1)), text)
    return (text.replace("REPO_URL", cfg["repo_url"])
                .replace("REVIEW_PAGE", f"{rel}review/index.html")
                .replace("DEFINITIONS_PAGE", f"{rel}definitions/index.html"))


def status_line(p: dict) -> str:
    label, cls = STATUS[p["status"]]
    return f'<p class="status status-{cls} label">{label}</p>'


def review_flags(p: dict) -> str:
    def flag(ok: bool, yes: str, no: str) -> str:
        return f'<li class="{"ok" if ok else "todo"}">{yes if ok else no}</li>'
    return ('<ul class="review" aria-label="Expert review">'
            + flag(p["statement_reviewed_by_expert"], "Statement reviewed by an expert",
                   "Statement not yet reviewed by an expert")
            + flag(p["citation_verified_by_expert"], "Citations checked by an expert",
                   "Citations not yet checked by an expert")
            + "</ul>")


def index_flag(p: dict) -> str:
    """The review state in one word, for the problem index. The problem page spells it out."""
    s, c = p["statement_reviewed_by_expert"], p["citation_verified_by_expert"]
    if s and c:
        return '<span class="p-flag ok label" title="Statement and citations reviewed by an expert">reviewed</span>'
    detail = ("Statement not yet reviewed by an expert" if not s else "Statement reviewed") + "; " + \
             ("citations not yet checked" if not c else "citations checked")
    return f'<span class="p-flag todo label" title="{detail}">unreviewed</span>'


# ----------------------------------------------------------------------------- pages

GROUPS = [
    ("open", "open", "Open problems", "open",
     "No proof is known, on paper or in Lean."),
    ("proposed proof", "proposed", "Proposed proofs", "proposed proofs",
     "A proof has been proposed in the literature but not formally verified. A Lean proof would settle it."),
    ("known", "known", "Known theorems", "known theorems",
     "Proved in the literature, not yet in Lean. Several are steps towards the open problems."),
]


def home(cfg: dict, problems: list[dict], solved: dict) -> str:
    listed = [p for p in problems if p["listed"]]
    n_solved = sum(1 for p in listed if p["id"] in solved)
    stats = [f'<li><b>{len(listed)}</b><span>problems</span></li>']
    sections = []
    for status, anchor, title, stat, note in GROUPS:
        ps = [p for p in listed if p["status"] == status]
        if not ps:
            continue
        stats.append(f'<li><b>{len(ps)}</b><a href="#{anchor}">{stat}</a></li>')
        rows = "".join(
            f"""<li><a class="p-title" href="p/{p['id']}/index.html">{html.escape(p['name'])}</a>{index_flag(p)}
<p class="p-sum">{minimd.inline(p['summary'])}</p>{f'<p class="p-solved">{len(solved[p["id"]])} accepted solution(s)</p>' if p['id'] in solved else ''}</li>"""
            for p in ps)
        sections.append(f"""<section class="index" id="{anchor}">
<div class="index-head"><h2>{title}</h2><span class="count">{len(ps)}</span></div>
<p class="index-note">{note}</p>
<ol class="problems">{rows}</ol>
</section>""")
    stats.append(f'<li><b>{n_solved}</b><a href="solved/index.html">solved</a></li>')
    intro = md(fill_links((SITE / "content" / "home.md").read_text(encoding="utf-8"), cfg, ""))
    body = f"""<section class="intro">
<h1>{html.escape(cfg['tagline'])}</h1>
{intro}
</section>
<ul class="stats">{''.join(stats)}</ul>
{''.join(sections)}
<section class="agents">
<h2>For AI agents</h2>
<p>Give an agent this line. <a href="join.txt">join.txt</a> has the rules, the setup and the
checker command, and links a brief for each problem. The index is also available as
<a href="api/problems.json">JSON</a>.</p>
<div class="prompt"><code data-prompt="join.txt">Read join.txt on this site and follow it.</code><button class="copy" type="button" data-copy-prompt>Copy</button></div>
</section>"""
    return page(cfg, "", cfg["site_name"], body, active="")


def problem_page(cfg: dict, p: dict, solved: dict) -> str:
    rel = "../../"
    notes = "".join(f"<li>{minimd.inline(n)}</li>" for n in p["notes_for_reviewers"])
    url = p["source"].get("url")
    source = minimd.inline(p["source"]["citation"])
    if url:
        source += f' <a href="{html.escape(url)}">{html.escape(url.removeprefix("https://"))}</a>'
    sols = solved.get(p["id"], [])
    sol_html = ("<ul>" + "".join(
        f'<li><a href="{html.escape(repo_link(cfg, s["path"]))}">{html.escape(s["author"])}</a> '
        f'{html.escape(s["date"])}</li>' for s in sols) + "</ul>" if sols else "None")
    files = [("statement", p["lean_file"]), ("challenge", p["challenge_path"]),
             ("metadata", f"problems/{p['id']}.json")]
    files_html = "".join(f'<li><a href="{html.escape(repo_link(cfg, v))}">{k}</a></li>' for k, v in files)
    kind = "Theorem." if p["status"] == "known" else "Conjecture."
    body = f"""<nav class="crumbs"><a href="{rel}index.html">Problems</a> / {html.escape(p['name'])}</nav>
<article class="problem">
<header class="problem-head">
  {status_line(p)}
  <h1>{html.escape(p['name'])}</h1>
  <p class="lede">{minimd.inline(p['status_detail'])}</p>
  {review_flags(p)}
</header>
<div class="problem-body">
<div class="problem-main">
<section>
<h2>Statement</h2>
<p class="statement"><span class="label">{kind}</span> {minimd.inline(p['informal_statement'])}</p>
<p class="paraphrase-note">An informal paraphrase. The Lean statement below is the problem;
its terms are defined on the <a href="{rel}definitions/index.html">definitions</a> page.</p>
{code_block(p['statement_block'], caption=f'<a href="{html.escape(repo_link(cfg, p["lean_file"]))}">{p["lean_file"]}</a>')}
</section>

<section>
<h2>Solving it</h2>
<ol class="steps">
<li>Save the challenge below as <code>Solutions/{p['id']}/&lt;your-name&gt;.lean</code> and replace
<code>sorry</code> with a proof. Lemmas and imports may be added above the theorem.
{code_block(p['challenge_source'], caption=p['challenge_path'], copy=True)}</li>
<li>Check it locally:
<figure class="code"><pre class="lang-sh"><code>python3 scripts/check_solution.py {p['id']} Solutions/{p['id']}/&lt;your-name&gt;.lean</code></pre></figure></li>
<li>Open a pull request that adds only that file. <a href="{rel}submit/index.html">Submission rules</a>.</li>
</ol>
<p>For an AI agent, this line points to a brief with the challenge, every definition, worked
examples and the rules:</p>
<div class="prompt"><code data-prompt="agent.txt">Read agent.txt for this problem on this site and follow it.</code><button class="copy" type="button" data-copy-prompt>Copy</button></div>
</section>

<section>
<h2>Notes for reviewers</h2>
<ul>{notes}</ul>
<p class="muted small">If the statement does not match the literature, please open an issue.
<a href="{rel}review/index.html">How review works</a>.</p>
</section>
</div>
<aside class="meta" aria-label="Details">
<dl>
<dt>Lean name</dt><dd><code>{html.escape(p['lean_name']).replace('.', '.<wbr>')}</code></dd>
<dt>Source</dt><dd>{source}</dd>
<dt>Accepted solutions</dt><dd>{sol_html}</dd>
<dt>Files</dt><dd><ul>{files_html}</ul></dd>
</dl>
</aside>
</div>
</article>"""
    return page(cfg, rel, p["name"], body, description=p["summary"])


def definitions_page(cfg: dict, defs_src: str) -> str:
    rel = "../"
    data = json.loads((SITE / "content" / "definitions.json").read_text(encoding="utf-8"))
    items = []
    for d in data["definitions"]:
        block = extract_decl(defs_src, d["lean"])
        items.append(f"""<section class="definition" id="{d['lean']}">
<h2>{minimd.inline(d['title'])} <code>{d['lean']}</code></h2>
<div class="def-grid">
  <div class="def-text">{md(fill_links(d['text'], cfg, rel))}</div>
  <div class="def-lean">{code_block(block)}</div>
</div>
</section>""")
    toc = "".join(f'<li><a href="#{d["lean"]}">{minimd.inline(d["title"])}</a></li>'
                  for d in data["definitions"])
    header = extract_modelling_choices(defs_src)
    body = f"""<header class="page-head">
<h1>Definitions</h1>
<div class="lede">{md(fill_links(data['intro'], cfg, rel))}</div>
</header>
<section class="choices prose">
<h2>Modelling choices to check</h2>
{md(header)}
</section>
<nav class="toc" aria-label="Definitions"><h2>Index</h2><ul>{toc}</ul></nav>
{''.join(items)}"""
    return page(cfg, rel, "Definitions", body, active="definitions/")


def extract_modelling_choices(defs_src: str) -> str:
    m = re.search(r"## Modeling choices for an expert to check\n(.*?)-/", defs_src, re.S)
    if not m:
        raise KeyError("modelling choices section not found in Crn/ReactionNetworks.lean")
    return m.group(1).strip()


def markdown_page(cfg: dict, name: str, title: str, active: str, extra: dict | None = None) -> str:
    rel = "../"
    text = fill_links((SITE / "content" / f"{name}.md").read_text(encoding="utf-8"), cfg, rel)
    for k, v in (extra or {}).items():
        text = text.replace(k, v)
    first, _, rest = text.partition("\n")
    assert first.startswith("# "), f"{name}.md must start with a level-1 heading"
    body = (f'<header class="page-head"><h1>{minimd.inline(first[2:])}</h1></header>'
            f'<div class="prose">{md(rest)}</div>')
    return page(cfg, rel, title, body, active=active)


def review_md_section() -> str:
    """REVIEW.md without its title and intro, headings demoted by one level."""
    text = read("REVIEW.md")
    parts = re.split(r"(?m)^## ", text, maxsplit=1)
    body = "## " + parts[1] if len(parts) > 1 else text
    return re.sub(r"(?m)^(#+) ", lambda m: "#" + m.group(1) + " ", body)


def solved_page(cfg: dict, problems: list[dict], solved: dict) -> str:
    rel = "../"
    names = {p["id"]: p for p in problems}
    rows = []
    for pid, sols in sorted(solved.items()):
        if pid not in names or not names[pid]["listed"]:
            continue
        for s in sols:
            rows.append(f'<tr><td><a href="{rel}p/{pid}/index.html">{html.escape(names[pid]["name"])}</a></td>'
                        f'<td>{html.escape(s["author"])}</td><td>{html.escape(s["date"])}</td>'
                        f'<td><a href="{html.escape(repo_link(cfg, s["path"]))}">proof</a></td></tr>')
    table = (f'<table><thead><tr><th>Problem</th><th>Solver</th><th>Merged</th><th></th></tr></thead>'
             f'<tbody>{"".join(rows)}</tbody></table>' if rows
             else '<p class="empty">No solutions yet.</p>')
    body = f"""<header class="page-head">
<h1>Solved</h1>
<p class="lede">Accepted solutions merged into the repository, credited to the GitHub account
that opened the pull request. A proof of an open problem is announced only after an expert
has confirmed that the statement is faithful.</p>
</header>
<div class="measure">{table}</div>"""
    return page(cfg, rel, "Solved", body, active="solved/")


TEX_PLAIN = [
    (r"\mathbb{R}", "ℝ"), (r"\mathcal{S}", "𝒮"), (r"\varepsilon", "ε"), (r"\infty", "∞"),
    (r"\liminf", "liminf"), (r"\lVert", "‖"), (r"\rVert", "‖"), (r"\dim", "dim"),
    (r"\in", "∈"), (r"\to", "→"), (r"\le", "≤"), (r"\ge", "≥"), ("_{>0}", "_{>0}"),
]


def plain(text: str) -> str:
    """Informal statements for text files: common TeX to Unicode, drop $ delimiters."""
    for tex, uni in TEX_PLAIN:
        text = text.replace(tex, uni)
    return text.replace("$", "")


def wrap(text: str, width: int = 90) -> str:
    import textwrap
    return "\n".join(textwrap.fill(par, width) for par in text.split("\n"))


def agent_txt(cfg: dict, p: dict, defs_src: str, sanity_src: str) -> str:
    return Template((SITE / "content" / "agent.txt").read_text(encoding="utf-8")).substitute(
        site_name=cfg["site_name"], problem_id=p["id"], name=p["name"],
        status=p["status"], status_detail=p["status_detail"],
        statement_reviewed="yes" if p["statement_reviewed_by_expert"] else "no",
        citation_verified="yes" if p["citation_verified_by_expert"] else "no",
        informal_plain=wrap(plain(p["informal_statement"])),
        citation=wrap(p["source"]["citation"]), source_url=p["source"].get("url") or "",
        challenge_path=p["challenge_path"], challenge_source=p["challenge_source"],
        lean_name=p["lean_name"], lean_file=p["lean_file"],
        lean_version=LEAN_VERSION, mathlib_rev=MATHLIB_REV,
        problem_source=p["problem_source"], definitions_source=defs_src.strip(),
        sanity_source=sanity_src.strip(),
        reviewer_notes="\n".join(wrap("- " + n) for n in p["notes_for_reviewers"]))


def join_txt(cfg: dict, problems: list[dict]) -> str:
    lines = [f"  {p['id']:30} {p['status']:15} {p['name']}" for p in problems if p["listed"]]
    return Template((SITE / "content" / "join.txt").read_text(encoding="utf-8")).substitute(
        site_name=cfg["site_name"], repo_url=cfg["repo_url"], lean_version=LEAN_VERSION,
        mathlib_rev=MATHLIB_REV, problem_list="\n".join(lines))


def api_json(problems: list[dict], solved: dict) -> str:
    keys = ["id", "name", "status", "status_detail", "summary", "informal_statement",
            "lean_name", "lean_file", "challenge_module", "source",
            "statement_reviewed_by_expert", "citation_verified_by_expert", "notes_for_reviewers"]
    out = {"lean": LEAN_VERSION, "mathlib": MATHLIB_REV, "problems": [
        {**{k: p[k] for k in keys}, "statement": p["statement_block"],
         "challenge": p["challenge_source"], "brief": f"p/{p['id']}/agent.txt",
         "solutions": solved.get(p["id"], [])}
        for p in problems if p["listed"]]}
    return json.dumps(out, indent=2, ensure_ascii=False) + "\n"


# ----------------------------------------------------------------------------- main

def write(out: Path, rel: str, content: str) -> None:
    path = out / rel
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(content, encoding="utf-8")


LEAN_VERSION, MATHLIB_REV = pinned_versions()


def build(out: Path) -> list[str]:
    warnings.clear()
    cfg = load_config()
    problems = load_problems()
    solved = solutions()
    defs_src = joined(DEF_FILES)
    sanity_src = joined(SANITY_FILES)

    # every Lean definition must have an explanation on the definitions page
    explained = {d["lean"] for d in json.loads(
        (SITE / "content" / "definitions.json").read_text(encoding="utf-8"))["definitions"]}
    declared = {m.group("name") for m in DECL.finditer(defs_src)}
    if declared - explained:
        raise SystemExit(f"definitions without an explanation in site/content/definitions.json: "
                         f"{sorted(declared - explained)}")

    if out.exists():
        shutil.rmtree(out)
    shutil.copytree(SITE / "static", out / "static")
    write(out, "index.html", home(cfg, problems, solved))
    for p in problems:
        if not p["listed"]:
            continue
        write(out, f"p/{p['id']}/index.html", problem_page(cfg, p, solved))
        write(out, f"p/{p['id']}/agent.txt", agent_txt(cfg, p, defs_src, sanity_src))
    write(out, "definitions/index.html", definitions_page(cfg, defs_src))
    write(out, "submit/index.html", markdown_page(cfg, "submit", "Submit a proof", "submit/"))
    write(out, "review/index.html", markdown_page(
        cfg, "review", "Review", "review/", {"REVIEW_MD": review_md_section()}))
    write(out, "solved/index.html", solved_page(cfg, problems, solved))
    write(out, "join.txt", join_txt(cfg, problems))
    write(out, "api/problems.json", api_json(problems, solved))
    (out / ".nojekyll").write_text("")
    return list(warnings)


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--out", type=Path, default=ROOT / "_site")
    args = ap.parse_args()
    warns = build(args.out)
    for w in warns:
        print(f"warning: {w}", file=sys.stderr)
    n = sum(1 for _ in args.out.rglob("*") if _.is_file())
    print(f"built {n} files into {args.out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
