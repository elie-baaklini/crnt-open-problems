import Crn.Structure

/-!
# Deficiency zero, no boundary equilibria: global stability

Statement only. Status, sources and reviewer notes:
`problems/deficiency-zero-no-boundary-equilibria.json`.
A solution is a proof of `Crn.Problems.DeficiencyZeroNoBoundaryEquilibria`.
It is checked against `Challenges/DeficiencyZeroNoBoundaryEquilibria.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Anderson (2008), Corollary 2.10.** -/
def DeficiencyZeroNoBoundaryEquilibria : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    N.IsWeaklyReversible → N.deficiency = 0 → (∀ r, 0 < k r) →
    ∀ x₀ : S → ℝ, IsPos x₀ →
    (¬ ∃ c : S → ℝ, (∀ s, 0 ≤ c s) ∧ ¬ IsPos c ∧ c - x₀ ∈ N.stoichSubspace ∧
      N.massAction k c = 0) →
    ∃ c : S → ℝ, IsPos c ∧ c - x₀ ∈ N.stoichSubspace ∧ N.massAction k c = 0 ∧
      (∀ ε > 0, ∃ δ > 0, ∀ x : ℝ → S → ℝ, N.IsSolution k x →
        x 0 - x₀ ∈ N.stoichSubspace → ‖x 0 - c‖ < δ → ∀ t, 0 ≤ t → ‖x t - c‖ < ε) ∧
      (∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) →
        x 0 - x₀ ∈ N.stoichSubspace → Tendsto x atTop (𝓝 c))

end Crn.Problems
