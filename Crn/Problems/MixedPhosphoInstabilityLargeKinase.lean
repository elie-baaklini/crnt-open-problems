import Crn.Stability
import Crn.Families

/-!
# Instability for large kinase amounts (mixed mechanism)

Statement only. Status, sources and reviewer notes:
`problems/mixed-phospho-instability-large-kinase.json`.
A solution is a proof of `Crn.Problems.MixedPhosphoInstabilityLargeKinase`.
It is checked against `Challenges/MixedPhosphoInstabilityLargeKinase.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Conradi–Mincheva–Shiu (2019), Conjecture 6.2, first part.** -/
def MixedPhosphoInstabilityLargeKinase : Prop :=
  ∃ Ptot Stot : ℝ, 0 < Ptot ∧ 0 < Stot ∧ ∀ M : ℝ, ∃ Ktot : ℝ, M ≤ Ktot ∧
    ∃ c : Fin 9 → ℝ,
      mixedPhospho.IsPosEquilibrium ![1, 1, 1, 1, 100, 1, 9 / 10, 3, 1, 100] c ∧
      c 1 + c 2 + c 3 = Ktot ∧ c 5 + c 6 + c 8 = Ptot ∧
      c 0 + c 2 + c 3 + c 4 + c 6 + c 7 + c 8 = Stot ∧
      mixedPhospho.IsLinearlyUnstable ![1, 1, 1, 1, 100, 1, 9 / 10, 3, 1, 100] c

end Crn.Problems
