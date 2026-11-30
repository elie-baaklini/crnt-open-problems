import Crn.ReactionNetworks

/-!
# Trajectories of complex-balanced systems are bounded

Statement only. Status, sources and reviewer notes:
`problems/cb-bounded.json`.
A solution is a proof of `Crn.Problems.ComplexBalancedBounded`.
It is checked against `Challenges/ComplexBalancedBounded.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Boundedness for complex-balanced systems.** -/
def ComplexBalancedBounded : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    (∀ r, 0 < k r) → N.IsComplexBalancedSystem k →
    ∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) →
    ∃ M, ∀ t, 0 ≤ t → ‖x t‖ ≤ M

end Crn.Problems
