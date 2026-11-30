import Crn.ReactionNetworks

/-!
# The positive orthant is forward invariant

Statement only. Status, sources and reviewer notes:
`problems/positive-orthant-invariant.json`.
A solution is a proof of `Crn.Problems.PositiveOrthantInvariant`.
It is checked against `Challenges/PositiveOrthantInvariant.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Positivity.** Mass-action solutions starting in the positive orthant stay there. -/
def PositiveOrthantInvariant : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    (∀ r, 0 < k r) →
    ∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) →
    ∀ t, 0 ≤ t → IsPos (x t)

end Crn.Problems
