import Crn.ReactionNetworks

/-!
# Positive equilibria of complex-balanced systems are locally asymptotically stable

Statement only. Status, sources and reviewer notes:
`problems/hj-local-stability.json`.
A solution is a proof of `Crn.Problems.HornJacksonLocalStability`.
It is checked against `Challenges/HornJacksonLocalStability.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Horn–Jackson (1972), local asymptotic stability relative to the class.** -/
def HornJacksonLocalStability : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    (∀ r, 0 < k r) → N.IsComplexBalancedSystem k →
    ∀ c : S → ℝ, IsPos c → N.massAction k c = 0 →
    (∀ ε > 0, ∃ δ > 0, ∀ x : ℝ → S → ℝ, N.IsSolution k x →
      x 0 - c ∈ N.stoichSubspace → ‖x 0 - c‖ < δ → ∀ t, 0 ≤ t → ‖x t - c‖ < ε) ∧
    (∃ δ > 0, ∀ x : ℝ → S → ℝ, N.IsSolution k x →
      x 0 - c ∈ N.stoichSubspace → ‖x 0 - c‖ < δ → Tendsto x atTop (𝓝 c))

end Crn.Problems
