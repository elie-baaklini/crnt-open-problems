# Review

A Lean proof settles a conjecture only if the Lean statement says what the conjecture says. Checking that takes someone who knows the field, and no statement here has been checked yet.

## Safeguards

- All statements are built from the [definitions](DEFINITIONS_PAGE) in `Crn/`. The `Crn/Sanity*.lean` files prove facts the definitions must satisfy: for example, $\ce{A <=> B}$ is weakly reversible and $\ce{A -> B}$ is not, and the hypotheses of the Global Attractor Conjecture can all hold at once, so it is not vacuous.
- A statement is never changed to make it easier. A change must keep the exact mathematical meaning and is logged with its reason in `CHANGES.md`. `audit/OriginalStatements.lean` checks in Lean that the five original statements still say what their first drafts said.
- Doubts about faithfulness to the literature are recorded in `REVIEW.md` and in each problem's reviewer notes, not fixed silently.
- Every problem records whether an expert has reviewed its Lean statement and whether an expert has checked its citations. Both are shown on the problem page.
- An accepted proof of an open problem is announced only after the statement has been reviewed. An open conjecture that falls quickly is more likely mis-stated than solved.

## Open questions for reviewers

REVIEW_MD

## Reviewing a statement

The full guide is [REVIEWING.md](REPO:REVIEWING.md). In short:

1. Read the [definitions](DEFINITIONS_PAGE) and the modelling choices listed there.
2. Compare the problem's Lean statement with its cited source: hypotheses, quantifiers, and what counts as a solution of the differential equation.
3. Open an issue with what you found, including when a statement is faithful. Reviewers are credited on the problem page.

## Proposing a problem

Open a pull request that adds a `def … : Prop` in `Crn/Problems/`, its challenge file, a metadata file in `problems/`, and lemmas showing that its hypotheses can be satisfied. New problems are merged after expert review.
