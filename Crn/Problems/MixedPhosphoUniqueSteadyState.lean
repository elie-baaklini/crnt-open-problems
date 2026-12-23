import Crn.Stability
import Crn.Families

/-!
# Unique steady state of the mixed-mechanism network

Statement only. Status, sources and reviewer notes:
`problems/mixed-phospho-unique-steady-state.json`.
A solution is a proof of `Crn.Problems.MixedPhosphoUniqueSteadyState`.
It is checked against `Challenges/MixedPhosphoUniqueSteadyState.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Conradi–Mincheva–Shiu (2019), Proposition 3.1.** One positive steady state per class. -/
def MixedPhosphoUniqueSteadyState : Prop :=
  ∀ k : Fin 10 → ℝ, (∀ r, 0 < k r) → ∀ x₀ : Fin 9 → ℝ, IsPos x₀ →
    ∃! c : Fin 9 → ℝ, mixedPhospho.IsPosEquilibrium k c ∧ c - x₀ ∈ mixedPhospho.stoichSubspace

end Crn.Problems
