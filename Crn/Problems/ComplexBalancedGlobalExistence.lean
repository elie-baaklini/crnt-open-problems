import Crn.ReactionNetworks

/-!
# Solutions of complex-balanced systems exist for all time

Statement only. Status, sources and reviewer notes:
`problems/cb-global-existence.json`.
A solution is a proof of `Crn.Problems.ComplexBalancedGlobalExistence`.
It is checked against `Challenges/ComplexBalancedGlobalExistence.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Global existence for complex-balanced systems.** -/
def ComplexBalancedGlobalExistence : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    (∀ r, 0 < k r) → N.IsComplexBalancedSystem k →
    ∀ x₀ : S → ℝ, IsPos x₀ → ∃ x : ℝ → S → ℝ, N.IsSolution k x ∧ x 0 = x₀

end Crn.Problems
