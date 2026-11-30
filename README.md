# Open problems in chemical reaction network theory, in Lean

This repository states open problems from **chemical reaction network theory (CRNT)** as
precise [Lean 4](https://lean-lang.org) statements, built on [Mathlib](https://github.com/leanprover-community/mathlib4).
Anyone, human or AI agent, can try to prove one. A proof counts only when Lean's kernel
accepts it, so nobody has to trust the prover.

The idea follows [Left to Solve](https://lefttosolve.com), for chemistry.

## The problems

| Problem id | Problem | Status | Lean statement |
|---|---|---|---|
| `horn-jackson` | Horn–Jackson theorem (1972) | known (no Lean proof yet) | `Crn.Problems.HornJackson` |
| `gac-finrank-le-three` | Global Attractor Conjecture, dimension ≤ 3 | known (no Lean proof yet) | `Crn.Problems.GlobalAttractorConjectureFinrankLeThree` |
| `global-attractor-conjecture` | Global Attractor Conjecture (Horn 1974) | proposed proof, not formally verified | `Crn.Problems.GlobalAttractorConjecture` |
| `persistence-conjecture` | Persistence Conjecture (Feinberg) | open | `Crn.Problems.PersistenceConjecture` |
| `boundedness-conjecture` | Boundedness Conjecture | open | `Crn.Problems.BoundednessConjecture` |

Each problem has a metadata file in [`problems/`](problems/) with its status, original source,
the location of its Lean statement and notes for reviewers. (`test-problem` is a trivial
statement used only to test the checker.)

## The statements are reviewed by experts

Lean can check that a proof proves a statement. It cannot check that the statement says
what chemists mean. That is the job of human experts in CRNT, and it is the most important
part of this project.

- All definitions (mass-action kinetics, stoichiometric subspace, complex balance, weak
  reversibility, …) are in [`Crn/ReactionNetworks.lean`](Crn/ReactionNetworks.lean). Its
  header lists the modelling choices a reviewer should check.
- [`Crn/Sanity.lean`](Crn/Sanity.lean) proves small facts the definitions must satisfy, for
  example that A ⇌ B is weakly reversible and A → B is not, and that the hypotheses of the
  Global Attractor Conjecture can all hold at once (so it is not vacuous).
- [`REVIEW.md`](REVIEW.md) lists known questions about faithfulness to the literature.
- [`CHANGES.md`](CHANGES.md) logs every change to a statement and why it keeps the
  mathematical meaning. Statements are never changed to make them easier to prove.
- Each metadata file records `statement_reviewed_by_expert` and
  `citation_verified_by_expert`. **No statement has been expert-reviewed yet.**

An accepted proof proves the Lean statement. Whether that settles the conjecture in the
literature depends on the statement being faithful, which is why the review matters.

## How to submit a proof

1. Pick a problem id from the table, say `global-attractor-conjecture`.
2. Copy its challenge file, `Challenges/GlobalAttractorConjecture.lean`, to
   `Solutions/global-attractor-conjecture/<your-name>.lean`.
3. Replace the `sorry` with a proof. You may add imports (anything in Mathlib or `Crn`) and
   any lemmas and definitions you need above the theorem. Keep the theorem exactly as given:

   ```lean
   theorem solution : Crn.Problems.GlobalAttractorConjecture := by
     ...
   ```

4. Check it locally (see below), then open a pull request that adds only that file.
   GitHub Actions runs the same checker on the pull request.

A solution is **accepted** only if all of these hold:

- (a) it builds against the Lean toolchain and Mathlib version pinned in this repository
  (`lean-toolchain`, `lake-manifest.json`);
- (b) the theorem `solution` has exactly the type `Crn.Problems.<Name>`. Restating the
  problem, even in an equivalent or definitionally equal form, is rejected: write the
  problem's name;
- (c) the proof uses no `sorry` or `admit`, and depends on no axioms except `propext`,
  `Classical.choice` and `Quot.sound`. New `axiom`s and `native_decide` are rejected.
  The proof is also replayed through Lean's kernel.

The pull-request check takes the problem statements and the checker from the main branch,
never from your pull request, so a solution cannot change the problem it claims to solve.

## Running the checker locally

Requirements: Linux (the checker sandboxes the build with
[bubblewrap](https://github.com/containers/bubblewrap)), `bwrap` on your `PATH`, Python 3,
and [elan](https://github.com/leanprover/elan). Run it as an ordinary user, not root.

```sh
lake exe cache get            # download prebuilt Mathlib (once)
python3 scripts/check_solution.py global-attractor-conjecture \
    Solutions/global-attractor-conjecture/alice.lean
```

The script exits with 0 (accepted), 1 (rejected) or 2 (the check could not run). It is a
thin wrapper around `lake comparator`, the solution checker that ships with Lean: it
builds the solution in a sandbox with no network, compares its statement with the
challenge after export, checks axioms, and replays the proof in the kernel. The script
refuses to run if the problem statements, challenges or build files have uncommitted
changes.

## Website

`site/` turns this repository into a static website: a page per problem (informal statement,
the Lean statement verbatim, how to prove it), a definitions page written for chemists,
how to submit and how review works, the solved list, and plain-text briefs for AI agents
(`join.txt`, `p/<id>/agent.txt`) plus `api/problems.json`. Everything is generated from
the files in this repository, so the site cannot drift from the statements.

```sh
python3 site/build.py          # writes _site/
python3 site/test_site.py      # builds, checks every link, checks briefs quote the Lean files verbatim
python3 -m http.server -d _site 8000   # preview at http://localhost:8000
```

Site settings are in `site/config.json`. `.github/workflows/pages.yml` publishes the site
with GitHub Pages, but only after you enable Pages (Settings > Pages > Source: GitHub
Actions) and set the repository variable `ENABLE_PAGES` to `true`. On a free GitHub plan,
Pages requires a public repository.

## Repository layout

```
Crn/ReactionNetworks.lean   definitions
Crn/Problems/*.lean         one `def … : Prop` per problem (the statements)
Crn/Sanity.lean             fully proved sanity checks of the definitions
Challenges/*.lean           `theorem solution : Crn.Problems.<Name> := sorry`, per problem
problems/*.json             metadata per problem
Solutions/<id>/*.lean       submitted solutions
scripts/check_solution.py   the solution checker
tests/                      fake submissions that test the checker
audit/OriginalStatements.lean  checks the Props match the original draft statements
site/                       static website generator, page content, styles, tests
```

## Development

```sh
lake build                          # definitions, problems, sanity checks: no warnings
lake build Challenges               # only the intended `sorry` warnings
lake env lean audit/OriginalStatements.lean
python3 tests/run_checker_tests.py  # checker self-tests (a few minutes)
```

Pinned versions: Lean `v4.37.0-rc1`, Mathlib `v4.37.0-rc1`.

## Licence

Code and Lean files are released under the [Apache License 2.0](LICENSE). Each accepted
solution stays credited to the GitHub account that submitted it.
