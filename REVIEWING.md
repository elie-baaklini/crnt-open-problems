# Reviewing the statements

Lean checks that a proof proves a statement. It does not check that the statement matches
the paper it came from. That needs someone who knows the CRNT literature.

You don't need to read Lean. Each problem's metadata file, `problems/<id>.json`, has a
plain-math statement, the source, and notes on choices we were unsure about.

## Where to start

1. **Definitions.** The header of [`Crn/ReactionNetworks.lean`](Crn/ReactionNetworks.lean)
   lists the modelling choices: mass-action kinetics, the stoichiometric subspace, weak
   reversibility, complex balance, and what counts as a solution. Every statement depends on
   these. The other definition files ([`Structure`](Crn/Structure.lean),
   [`Dynamics`](Crn/Dynamics.lean), [`Stochastic`](Crn/Stochastic.lean),
   [`Families`](Crn/Families.lean), [`Endotactic`](Crn/Endotactic.lean)) have their own lists.
2. **Open problems**, marked `open` or `proposed proof` in the [README](README.md) table. If
   one of these is misstated, a proof of it says nothing about the real conjecture.
3. **[`REVIEW.md`](REVIEW.md)**, which lists the places where we already suspect a statement
   differs from its source.
4. **Citations.** Each metadata file's `citation_check` field says how much of the source we
   actually read.

## What to check

- Does the plain-math statement match the source? Look for hypotheses that are missing,
  added, or stronger than in the paper.
- Is the citation the right one, and is the status (open, known, proposed proof) correct?
- If you read Lean: does the Lean statement say the same as the plain-math one?

"This one is fine" is useful too. It lets us mark the statement as reviewed.

## Sending notes

Reply by email, open a GitHub issue named after the problem id (for example
`boundedness-conjecture`), or comment on a pull request. Tell us if you'd like to be credited.
With your permission we record your name in the problem's metadata
(`statement_reviewed_by_expert`, `citation_verified_by_expert`).

If a statement is wrong, we fix it and log the change and the reason in
[`CHANGES.md`](CHANGES.md). We only change a statement to match its source, never to make it
easier to prove.
