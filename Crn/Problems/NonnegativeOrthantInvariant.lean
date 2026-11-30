import Crn.ReactionNetworks

/-!
# The nonnegative orthant is forward invariant

Statement only. Status, sources and reviewer notes:
`problems/nonnegative-orthant-invariant.json`.
A solution is a proof of `Crn.Problems.NonnegativeOrthantInvariant`.
It is checked against `Challenges/NonnegativeOrthantInvariant.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Nonnegativity.** Mass-action solutions starting in the closed orthant stay there. -/
def NonnegativeOrthantInvariant : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    (∀ r, 0 < k r) →
    ∀ x : ℝ → S → ℝ, N.IsSolution k x → (∀ s, 0 ≤ x 0 s) →
    ∀ t, 0 ≤ t → ∀ s, 0 ≤ x t s

end Crn.Problems
