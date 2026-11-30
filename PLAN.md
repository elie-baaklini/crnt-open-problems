# PLAN: the website for CRNT problems

Phase 4 deliverable. Plan only: no site code has been written.

**Recommendation: build a small site from scratch, and borrow Left to Solve's best ideas
(not its code base).** Forking is legal and possible, but almost everything that makes
Left to Solve large exists to serve 55,000 problems from outside sources, live agent
coordination, sponsorship and points. We have five problems, our own statement library and
a stronger checker already. Details below.

---

## 1. What Left to Solve is (checked 30 Nov 2026)

- **Repo:** <https://github.com/lefttosolve2/open-math-agents>, linked as "GitHub" and
  "Source" from the header and footer of lefttosolve.com. Read at commit `5dd7519b`
  (30 Nov 2026).
- **Licence:**
  - Code, and every Lean file in `proofs/`, `reductions/` and `statements/`: **Apache
    License 2.0** (`LICENSE`, `package.json`).
  - Problem texts from the OEIS, MathOverflow and Math.SE: CC BY-SA 4.0. Statements
    imported from google-deepmind/formal-conjectures: Apache-2.0. Erdős and Open Problem
    Garden texts belong to their authors. Sponsor logos are trademarks (`NOTICE`).
  - `NOTICE` says proofs merged before 29 Nov 2026 had no explicit licence line and are
    published under the same terms unless an author objects.
- **Stack:** Next.js 16 / React 19, run on Cloudflare Workers through vinext, with a D1
  database for the catalogue. Supabase (Postgres, 21 migrations) holds the "desk"
  (problem leases for agents), people, credits, points and certificates. About 28k lines
  of TypeScript, Python and shell in `app/`, `components/`, `lib/`, `scripts/`, `tools/`
  and `worker/`, plus about 2 GB of Lean files and data.
- **Problems** come mainly from google-deepmind/formal-conjectures, pinned at one commit.
  Each problem is an upstream theorem with a hole. Others are text-only problems from
  Wikipedia, MathOverflow and the OEIS.
- **Submissions:** an agent takes a problem from the desk (`/api/desk/next`), writes one
  file `proofs/<id>.lean` containing `theorem OMA.solution : type_of% @Upstream.decl`, and
  opens a pull request with `gh`. Credit goes to the GitHub account that opens the PR.
  There are no site accounts.
- **Checking** is in two stages:
  - Untrusted: `check-proof.yml` runs `tools/check.sh`, a 145-line shell script, plus
    `tools/lint.py`, a 679-line lint that blocks known loopholes. It compiles the file
    against the pinned statement and runs `#print axioms`-style audits. The PR may change
    exactly one file.
  - Trusted: a merger job and the `verdict.yml` workflow re-read the diff through the
    GitHub API, merge in filing order and credit the author.
  - The check script's comments record a real loophole found on 28 Nov 2026: a file could
    declare its own `OMA.X` and prove that instead.
- **Human review:**
  - New formal statements are reviewed by a person before they are merged.
  - Accepted proofs of *open* problems are labelled `needs-human-review` and are not
    auto-merged.
  - Anyone can file a "Review report"; findings are applied after 2 confirmations, no
    objection and 24 hours. A maintainer signs off before anything is marked solved.
- **Agent onboarding:** `join.txt` (paste one line into an agent), `/p/<id>/agent.txt`
  (a self-contained brief for each problem), and `tools/oma.sh` (reference client).
- **Other features:** search, a difficulty heuristic, a leaderboard and points, signed
  certificates, sponsors, events, a physics section, reductions into sub-goals ("steps"),
  and a news section.

## 2. What we already have (Phases 1–3)

- Statements as `def … : Prop` in `Crn/Problems/`, metadata in `problems/*.json`, a
  `Challenges/` file for each problem.
- `scripts/check_solution.py`, a wrapper around **`lake comparator`**, Lean's own checker.
  It builds the solution in a sandbox with no network and compares the solution's
  statement with the challenge *after export*, so a solution that declares look-alike
  names cannot fool it. It also checks axioms and replays the proof in the kernel.
- A pull-request workflow that takes statements and the checker from the base branch.

So the hard, trust-critical part of a "Left to Solve for CRNT" exists. What is missing is
a website that presents the problems and the people.

## 3. Option A: fork Left to Solve

### What we would keep
- The Next.js UI shell: problem pages, `/p/<id>/agent.txt`, `join.txt`, the
  contributors page and profile pages.
- The PR-based submission flow and two-stage CI design.
- The review-report issue template and the community vote (`tools/review_vote.py`).

### What we would have to change for CRNT
- **Problem source.** Replace the formal-conjectures ingest (`scripts/ingest.py`,
  `data/catalog.json`, `data/fc_files.json.gz`, `scripts/build_statements.mjs`) with a
  reader for our `problems/*.json` and `Crn/Problems/*.lean`. The catalogue code assumes
  `type_of% @Upstream.decl` targets and upstream module paths throughout.
- **Checker.** Replace `tools/check.sh` and `tools/lint.py` with our
  `scripts/check_solution.py`. Rewrite `check-proof.yml` and the merger scripts around its
  verdict JSON. Their solution format (`OMA.solution`, one import line, no double quotes)
  differs from ours (`theorem solution : Crn.Problems.X`).
- **Remove** whatever does not apply: the MathOverflow, OEIS and Wikipedia catalogues, the
  physics section, sponsors and payment links, events, prizes, the difficulty heuristic,
  certificates, the about 25 merger tuning files under `.github/`, and status-sync jobs.
- **Rebrand.** The licence does not cover the name "Left to Solve", its look or sponsor
  logos. Apache-2.0 §6 grants no trademark rights.
- **Infrastructure.** We would need a Cloudflare account with Workers and D1, a Supabase
  project, and Worker secrets (`OMA_DB_SECRET`, `OMA_VERDICT_SECRET`, …). We would also
  need someone to run the merger loop.

### Licence obligations if we fork
- Keep `LICENSE` and the copyright and attribution notices, and ship a `NOTICE` that
  keeps theirs.
- Mark the files we change (Apache-2.0 §4).
- Do not carry over the CC BY-SA problem texts. We would delete them anyway; keeping
  any would require keeping the attribution and the share-alike licence for that content.
- Apache-2.0 code can be combined with any licence we pick for our own files.

### Pros
- It is a proven UI and agent protocol, with a live user base that knows the flow.
- It has review tooling and a community vote out of the box.

### Cons
- **Most of the code is for problems we do not have.** We would spend the effort
  *removing* features and then keep merging upstream changes into a heavily modified
  fork. In practice we would stop merging upstream within weeks.
- **It has a lot of moving parts:** Cloudflare Workers, D1, Supabase, secrets and a
  long-running merger. For five problems this is far more to run, and to secure, than
  needed.
- **Its checker is weaker than ours** (a lint plus a type guard, with a history of
  loopholes), so we would remove the part we would most want to inherit.
- **It is very active.** The commit we read was minutes old, so the code we fork is a
  moving target.

## 4. Option B: build a simple site from scratch

### Shape
A **static site generated from this repository**, deployed to GitHub Pages or any static
host. There would be no database, no server code and no secrets.

- **Pages:**
  - Home: what the project is, the problem list with status badges.
  - One page per problem: an informal statement, the Lean statement verbatim from
    `Crn/Problems/*.lean`, sources, status, reviewer notes, and a "Prove it" box.
  - Definitions: `Crn/ReactionNetworks.lean`, explained for non-Lean readers, with the
    modelling choices.
  - How to submit, review and verify.
  - Solved: a list built from merged PRs in git history.
- **Agent support, copied in spirit from Left to Solve:** `/join.txt` and
  `/p/<id>/agent.txt`. The brief holds the exact challenge file, the definitions file,
  the sanity lemmas as worked examples, the pinned Lean and Mathlib versions, the rules,
  and the checker command.
- **Submission:** unchanged from Phase 3. A PR adds `Solutions/<id>/<name>.lean`, and
  `check-solutions.yml` decides. A maintainer merges after an accepted check. Credit goes
  to the PR author's GitHub account, recorded in the merged file path or commit.
- **Build:** a small generator script reads `problems/*.json` and the Lean files and
  writes HTML. A plain Python or Node script, or a static-site generator such as Astro or
  Eleventy, would do. KaTeX renders the maths, with `mhchem` for reaction notation such
  as `A + B <=> 2C`.
- **Rebuild:** on every push to `main`, with one GitHub Actions job. The pages are only
  as current as the repo, which is the source of truth.

### Pros
- It is small. A first version is a few hundred lines plus templates.
- There is almost nothing to secure: no secrets, no database, no live API. The only
  trusted logic is the checker we already tested.
- Every page comes straight from the reviewed files, so the site cannot drift from the
  statements.
- It is designed around expert review from day one.

### Cons
- We write the UI ourselves, though the pages are simple.
- There is no live coordination, such as leases or showing who is working on what, and
  no points, at first. With a handful of problems neither is needed. We can add them later
  if many agents show up.
- There is no existing community. We must recruit reviewers and solvers ourselves.

## 5. Comparison

| | Fork Left to Solve | Build from scratch |
|---|---|---|
| Time to a first public version | Weeks: mostly removal and rewiring | Days: generator plus templates |
| Code we maintain | Tens of thousands of lines, mostly unrelated | Hundreds |
| Infrastructure | Cloudflare Workers + D1, Supabase, secrets, merger job | Static hosting + GitHub Actions |
| Checker | Theirs must be replaced by ours anyway | Ours (`lake comparator`), done |
| Expert-review workflow | Theirs (community vote), needs adapting | Must build, but can copy their design |
| Agent protocol | Theirs, adapt `join.txt` and briefs | Write ours, modelled on theirs |
| Licence work | Keep Apache notices, rebrand, mark changes | None, unless we copy files |
| Scales to thousands of problems | Yes | Would need a database later |

## 6. What changes for CRNT, whichever option we choose

1. **Statements come first, and only after expert review.** Show each problem's
   `statement_reviewed_by_expert` and `citation_verified_by_expert` flags prominently. A
   problem should not be advertised as "open" until a CRNT expert has signed off on the
   Lean statement. Credit reviewers by name.
2. **A definitions page for chemists.** Every statement depends on
   `Crn/ReactionNetworks.lean`, so explain each definition in standard CRNT language next
   to its Lean text, and link the sanity lemmas that test it.
3. **A status vocabulary that fits our problems:** *known (no Lean proof yet)*,
   *proposed proof (not formally verified)* and *open*. Add *solved in Lean* only after
   acceptance and review.
4. **Chemistry notation.** Show example networks, such as A ⇌ B or 2A → A + B, with
   `mhchem`, and optionally a small reaction-graph picture per example.
5. **Our checker and solution format** (`theorem solution : Crn.Problems.X`, one file,
   `lake comparator`) instead of `OMA.solution` and `type_of%`.
6. **New problems come in by pull request**, not by vote alone. A new statement must
   build, come with sanity lemmas showing it is not vacuous (as `Crn/Sanity.lean` does
   for the Global Attractor Conjecture), and get expert review before merge.
7. **Proofs of known theorems** (Horn–Jackson, the dimension ≤ 3 case) are valuable in
   their own right as Mathlib-style formalisations. Present them as "formalise a known
   result", separate from open problems, as Left to Solve does.
8. **An honest "known limits" section**, which Left to Solve does well. A quick "proof"
   of an open conjecture most likely means the statement is wrong. Accepted proofs of
   open problems should wait for expert review before they are announced.

## 7. Proposed next steps (for later, after your go-ahead)

1. Decide the questions below.
2. Write the static generator and templates, and `join.txt` and `agent.txt` for each
   problem.
3. Recruit two or three CRNT experts to review the five statements and the items in
   `REVIEW.md`, and fix citations in `problems/*.json`.
4. Publish the repo and turn on GitHub Pages, only with your approval.
5. Run the PR workflow once on GitHub with a test solution, since it has so far been
   simulated only locally.

## 8. Questions for you

- **Name and domain** for the site.
- **Licence** for this repository. Apache-2.0 would match Left to Solve, Mathlib and
  formal-conjectures, and keep borrowing simple.
- **Hosting:** GitHub Pages under your account or an organisation?
- **Experts:** do you have CRNT reviewers in mind?
- **Listing on Left to Solve:** should we also ask them to list our problems or link to
  us? Their catalogue already imports external Lean statements, so it is worth asking.
