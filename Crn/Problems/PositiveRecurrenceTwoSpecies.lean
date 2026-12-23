import Crn.StochasticDynamics

/-!
# Positive Recurrence Conjecture, two species

Statement only. Status, sources and reviewer notes:
`problems/positive-recurrence-two-species.json`.
A solution is a proof of `Crn.Problems.PositiveRecurrenceTwoSpecies`.
It is checked against `Challenges/PositiveRecurrenceTwoSpecies.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Agazzi–Anderson–Cappelletti–Laurence–Mattingly (2026), Theorem 1.9.** The Positive
Recurrence Conjecture for two species. -/
def PositiveRecurrenceTwoSpecies : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    Fintype.card S = 2 → (∀ r, 0 < k r) → N.IsWeaklyReversible → N.IsPositiveRecurrent k

end Crn.Problems
