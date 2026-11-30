import Crn.Dynamics
import Crn.Families

/-!
# Bistability of the dual futile cycle

Statement only. Status, sources and reviewer notes:
`problems/dual-futile-cycle-bistability.json`.
A solution is a proof of `Crn.Problems.DualFutileCycleBistability`.
It is checked against `Challenges/DualFutileCycleBistability.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Hell–Rendall (2015), Theorem 2 (bistability part).** -/
def DualFutileCycleBistability : Prop :=
  ∃ k : PhosphoReaction 2 → ℝ, (∀ r, 0 < k r) ∧
    ∃ c₁ c₂ c₃ : PhosphoSpecies 2 → ℝ, c₁ ≠ c₂ ∧ c₁ ≠ c₃ ∧ c₂ ≠ c₃ ∧
      (phosphorylation 2).IsPosEquilibrium k c₁ ∧ (phosphorylation 2).IsPosEquilibrium k c₂ ∧
      (phosphorylation 2).IsPosEquilibrium k c₃ ∧
      c₂ - c₁ ∈ (phosphorylation 2).stoichSubspace ∧
      c₃ - c₁ ∈ (phosphorylation 2).stoichSubspace ∧
      ∀ c ∈ ({c₁, c₂} : Set (PhosphoSpecies 2 → ℝ)), ∀ ε > 0, ∃ δ > 0,
        ∀ x : ℝ → PhosphoSpecies 2 → ℝ, (phosphorylation 2).IsSolution k x →
          x 0 - c ∈ (phosphorylation 2).stoichSubspace → ‖x 0 - c‖ < δ →
          ∀ t, 0 ≤ t → ‖x t - c‖ < ε

end Crn.Problems
