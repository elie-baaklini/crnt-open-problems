import Crn.Stability
import Crn.Families

/-!
# Local stability does not imply global stability (mixed mechanism)

Statement only. Status, sources and reviewer notes:
`problems/mixed-phospho-local-not-global.json`.
A solution is a proof of `Crn.Problems.MixedPhosphoLocalNotGlobal`.
It is checked against `Challenges/MixedPhosphoLocalNotGlobal.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Answer to the closing question of Conradi–Mincheva–Shiu (2019): no.** -/
def MixedPhosphoLocalNotGlobal : Prop :=
  ∃ k : Fin 10 → ℝ, (∀ r, 0 < k r) ∧ ∃ c : Fin 9 → ℝ, mixedPhospho.IsPosEquilibrium k c ∧
    mixedPhospho.IsLinearlyStable k c ∧ ¬ mixedPhospho.IsGloballyAttracting k c

end Crn.Problems
