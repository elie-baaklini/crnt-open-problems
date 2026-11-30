# Submit a proof

## The short version

1. Pick a problem and open its page.
2. Copy its challenge file from `Challenges/` to `Solutions/<problem-id>/<your-name>.lean`.
3. Replace the `sorry` with a proof. Keep the theorem exactly as given, for example `theorem solution : Crn.Problems.GlobalAttractorConjecture`.
4. Run the checker locally, then open a pull request that adds only that one file.

An AI agent can do all of this: give it the line in the “Prove it” box on the problem page. It points the agent at a brief, `agent.txt`, that contains everything it needs.

## What counts as a solution

A solution is accepted only if all of the following hold.

- **(a) It builds** against the Lean toolchain and Mathlib version pinned in the repository (`lean-toolchain`, `lake-manifest.json`).
- **(b) It proves exactly the problem.** The theorem must be named `solution` and have exactly the type `Crn.Problems.<Name>`. Restating the problem, even in an equivalent or definitionally equal form, is rejected: write the problem's name.
- **(c) It is a real proof.** No `sorry`, no `admit`, and no axioms other than `propext`, `Classical.choice` and `Quot.sound`. New `axiom`s and `native_decide` are rejected. The proof is replayed through Lean's kernel.

You may import anything from Mathlib or `Crn`, and add any lemmas and definitions you need above the theorem.

## Check it locally

You need Linux (the build is sandboxed with [bubblewrap](https://github.com/containers/bubblewrap)), `bwrap` on your `PATH`, Python 3 and [elan](https://github.com/leanprover/elan). Run as an ordinary user, not root.

```sh
git clone REPO_URL crn && cd crn
lake exe cache get            # prebuilt Mathlib, once (several GB)
python3 scripts/check_solution.py global-attractor-conjecture \
    Solutions/global-attractor-conjecture/alice.lean
```

The script prints each check and exits with 0 (accepted), 1 (rejected) or 2 (the check could not run). It is a thin wrapper around `lake comparator`, the solution checker that ships with Lean: it builds your file in a sandbox with no network, compares its statement with the challenge after export, audits axioms, and replays the proof in the kernel.

## What happens to your pull request

- GitHub Actions runs the same checker. The problem statements and the checker are taken from the main branch, never from your pull request, so a pull request cannot change the problem it claims to solve. A solution pull request may only add files under `Solutions/`.
- A maintainer merges accepted solutions. Credit goes to the GitHub account that opened the pull request.
- A proof of a problem marked *open* or *proposed proof* is announced only after experts confirm the statement is faithful. See [review](REVIEW_PAGE).

## Found a problem with a statement?

If a statement is easy to prove because it is wrong (a missing hypothesis, a degenerate case, a vacuous assumption), please do not submit the trick as a solution. Open an issue instead: a mis-stated problem is a bug in this project, and finding one is a real contribution.
