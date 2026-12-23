import Crn.Stability
import Crn.Families

/-!
# Unstable steady state implies a stable periodic orbit (mixed mechanism)

Statement only. Status, sources and reviewer notes:
`problems/mixed-phospho-oscillation-conjecture.json`.
A solution is a proof of `Crn.Problems.MixedPhosphoOscillationConjecture`.
It is checked against `Challenges/MixedPhosphoOscillationConjecture.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Conradi–Mincheva–Shiu (2019), Conjecture 6.1.** -/
def MixedPhosphoOscillationConjecture : Prop :=
  ∀ k : Fin 10 → ℝ, (∀ r, 0 < k r) → ∀ c : Fin 9 → ℝ, mixedPhospho.IsPosEquilibrium k c →
    mixedPhospho.IsLinearlyUnstable k c →
    ∃ (γ : ℝ → Fin 9 → ℝ) (T : ℝ), mixedPhospho.IsStablePeriodicOrbit k γ T ∧
      γ 0 - c ∈ mixedPhospho.stoichSubspace

end Crn.Problems
