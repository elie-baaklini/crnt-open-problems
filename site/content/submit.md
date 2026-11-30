# Submitting a proof

1. Copy the problem's challenge file from `Challenges/` to `Solutions/<problem-id>/<your-name>.lean`.
2. Replace the `sorry` with a proof. Leave the line `theorem solution : Crn.Problems.<Name>` unchanged.
3. Run the checker locally.
4. Open a pull request that adds only that file.

Each problem page has a one-line prompt that hands all of this to an AI agent.

## Acceptance criteria

A solution is accepted if and only if

- **(a)** it builds against the Lean toolchain and Mathlib version pinned in the repository (`lean-toolchain`, `lake-manifest.json`);
- **(b)** it declares a theorem named `solution` whose type is literally `Crn.Problems.<Name>`. A restatement of the problem is rejected, even if it is equivalent or definitionally equal;
- **(c)** it uses no `sorry` or `admit`, and depends on no axioms beyond `propext`, `Classical.choice` and `Quot.sound`. New `axiom`s and `native_decide` are rejected, and the proof is replayed in Lean's kernel.

Anything from Mathlib or `Crn` may be imported, and lemmas and definitions may be added above the theorem.

## Checking locally

Requirements: Linux, [bubblewrap](https://github.com/containers/bubblewrap) (`bwrap` on `PATH`; the checker sandboxes the build), Python 3 and [elan](https://github.com/leanprover/elan). Run as an ordinary user, not root.

```sh
git clone REPO_URL crn && cd crn
lake exe cache get            # prebuilt Mathlib, once (several GB)
python3 scripts/check_solution.py global-attractor-conjecture \
    Solutions/global-attractor-conjecture/alice.lean
```

The exit code is 0 (accepted), 1 (rejected) or 2 (the check could not run). The script wraps `lake comparator`, which builds the file in a sandbox without network access, compares its statement with the challenge after export, checks the axioms and replays the proof in the kernel.

## After you open the pull request

- GitHub Actions runs the same checker. It takes the statements and the checker from the main branch, so a pull request cannot change the problem it solves. Solution pull requests may only add files under `Solutions/`.
- A maintainer merges accepted solutions. Credit goes to the GitHub account that opened the pull request.
- A proof of an open problem, or of one with a proposed proof, is announced only after an expert has confirmed that the statement is faithful. See [review](REVIEW_PAGE).

## A statement that looks wrong

If a statement is easy to prove because it is mis-stated (a missing hypothesis, a degenerate case, a vacuous assumption), do not submit the shortcut as a solution. Open an issue: a mis-stated problem is a bug in this repository.
