# Reviewer guide

Thank you for looking at these statements. Lean can check that a proof proves a statement,
but it cannot check that the statement says what the literature means. That part needs
people who know chemical reaction network theory, and it is the most useful help this
project can get.

You do not need to know Lean to review. Every problem has an informal statement in plain
mathematics next to its Lean code, and the questions below can be answered from that.

## What to review

Pick whatever fits your expertise, even a single problem. In rough order of usefulness:

1. **The core definitions.** The header of [`Crn/ReactionNetworks.lean`](Crn/ReactionNetworks.lean)
   lists the modelling choices (mass-action kinetics, stoichiometric subspace, weak
   reversibility, complex balance, what counts as a solution). If one is off, every
   statement built on it is off. The other definition files
   ([`Structure`](Crn/Structure.lean), [`Dynamics`](Crn/Dynamics.lean),
   [`Stochastic`](Crn/Stochastic.lean), [`Families`](Crn/Families.lean),
   [`Endotactic`](Crn/Endotactic.lean)) each have their own list.
2. **The open problems** (status `open` or `proposed proof` in the [README](README.md) table).
   A wrong open statement could be "solved" without saying anything about the real conjecture.
3. **The flagged questions in [`REVIEW.md`](REVIEW.md).** These are places where we already
   suspect the Lean statement may differ from the source.
4. **Citations.** Each problem's metadata file in [`problems/`](problems/) has a `source`
   and a `citation_check` field saying how far the source was actually read.

## Questions to ask of a statement

For each problem, the metadata file (`problems/<id>.json`) gives the informal statement,
the source, the Lean file and notes for reviewers.

- **Faithful?** Does the informal statement match the theorem or conjecture as stated in
  the source? Are any hypotheses missing, added or stronger than in the source?
- **Lean matches informal?** If you read Lean, does the Lean statement say the same thing as
  the informal one? (If you don't, skip this; others can check it.)
- **Right citation?** Is the attribution correct and is this the original source? Is the
  status right (open, known, proposed proof)?
- **Worth including?** Is the problem interesting to the field, or a technicality?

"Looks right to me" is a useful answer too: it lets us mark the statement as reviewed.

## How to send a review

Any of these is fine, whichever is least effort for you:

- Reply to the email you received, or write to the maintainer, with notes in any form.
- Open a GitHub issue titled with the problem id (for example `boundedness-conjecture`).
- Comment directly on the Lean file or metadata in a pull request.

Please say whether you are happy to be credited by name. With your permission, we record
the review in the problem's metadata (`statement_reviewed_by_expert`,
`citation_verified_by_expert`) and thank you in the README.

## What happens next

If a statement is wrong, we fix it, record the change and the reason in
[`CHANGES.md`](CHANGES.md), and credit the reviewer. Statements are never weakened or
reworded to make them easier to prove; a change must restore the meaning in the source.
If a proof of the old statement was already accepted, it stays listed as a proof of that
statement only.
