# How statements are reviewed

The problem statements are the product. A Lean proof settles a conjecture only if the Lean statement says what the conjecture says, and only people who know the field can check that.

## The rules

- **Every definition is public and tested.** All statements are built from the [definitions](DEFINITIONS_PAGE) in `Crn/ReactionNetworks.lean`. `Crn/Sanity.lean` proves facts they must satisfy, for example that $\ce{A <=> B}$ is weakly reversible and $\ce{A -> B}$ is not, and that the hypotheses of the Global Attractor Conjecture can all hold at once, so the statement is not vacuous.
- **Statements are never changed to make them easier.** Any change must keep the exact mathematical meaning and is logged in `CHANGES.md` with the reason. `audit/OriginalStatements.lean` has Lean confirm that each problem still says what its first draft said.
- **Doubts are written down, not fixed silently.** Open questions about faithfulness to the literature are in `REVIEW.md` and in each problem's reviewer notes.
- **Each problem shows two flags**: whether an expert has reviewed the Lean statement, and whether an expert has checked the citations. A problem is not advertised as open until its statement has been reviewed.
- **Accepted proofs of open problems wait for review.** An open conjecture that falls quickly is far more likely a mis-stated problem than a breakthrough.

## Open questions for reviewers

REVIEW_MD

## How to help

If you work on chemical reaction network theory:

1. Read the [definitions](DEFINITIONS_PAGE) and the modelling choices at the top of `Crn/ReactionNetworks.lean`.
2. Compare each problem's Lean statement with the source it cites: hypotheses, quantifiers, and what “solution” means.
3. Open an issue with what you found, or say that a statement is faithful. Reviewers will be credited by name on the problem page.

## Proposing a new problem

Open a pull request that adds a `def … : Prop` in `Crn/Problems/`, its challenge file, a metadata file in `problems/`, and sanity lemmas showing the hypotheses can be satisfied. New problems are merged only after expert review.
