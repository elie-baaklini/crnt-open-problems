import Crn.StochasticDynamics

/-!
# Positive Recurrence Conjecture

Statement only. Status, sources and reviewer notes:
`problems/positive-recurrence-conjecture.json`.
A solution is a proof of `Crn.Problems.PositiveRecurrenceConjecture`.
It is checked against `Challenges/PositiveRecurrenceConjecture.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Positive Recurrence Conjecture** (Anderson–Kim 2018, Section 6). -/
def PositiveRecurrenceConjecture : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    (∀ r, 0 < k r) → N.IsWeaklyReversible → N.IsPositiveRecurrent k

end Crn.Problems
