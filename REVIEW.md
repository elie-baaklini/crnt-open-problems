# Notes for expert reviewers

Places where a Lean statement may not say exactly what the literature means.
Nothing here has been changed in the statements; these are open questions for a CRNT expert.

## 1. Boundedness and persistence only talk about solutions that exist for all time

`IsSolution k x` asks `x` to solve the ODE on all of `[0, ∞)`. So `Crn.Problems.BoundednessConjecture`
and `Crn.Problems.PersistenceConjecture` say "every *global* positive solution is bounded / persistent".

The Boundedness Conjecture is usually read as "every trajectory is bounded", which also rules
out blow-up in finite time. A trajectory that blows up at time `T < ∞` has no extension to
`[0, ∞)`, so it is not an `IsSolution` at all, and the Lean statement says nothing about it.
The Lean statement is therefore (slightly) weaker than the conjecture: it would follow from
the conjecture, but a proof of it would not by itself exclude finite-time blow-up.

This matches modeling choice 3 in the file header ("global existence and uniqueness are
treated as separate facts"), so it may be intended. If not, one option is to add a separate
problem stating global existence for weakly reversible systems.

(For complex-balanced systems, i.e. `HornJackson`, `GlobalAttractorConjectureFinrankLeThree`
and `GlobalAttractorConjecture`, global existence is known, so the same issue is harmless there.)

## 2. Smaller points to confirm

- **Citations for `GlobalAttractorConjectureFinrankLeThree`.** The docstring credits Anderson & Shiu (2010) for
  dimension 2 and Pantea (2012) for dimension 3. A reviewer should confirm these are the
  right attributions (Craciun–Nazarov–Pantea 2013 is also often cited for dimension ≤ 3).
- **Persistence Conjecture hypotheses.** Stated for all weakly reversible mass-action systems
  with positive rate constants and a positive initial condition, with no boundedness
  assumption. Check this matches the form intended (some sources state it for bounded
  trajectories, or for the stronger "permanence" property).
