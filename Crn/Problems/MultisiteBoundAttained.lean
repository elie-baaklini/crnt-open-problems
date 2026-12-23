import Crn.Dynamics
import Crn.Families

/-!
# 2n − 1 steady states for every number of sites

Statement only. Status, sources and reviewer notes:
`problems/n-site-bound-attained.json`.
A solution is a proof of `Crn.Problems.MultisiteBoundAttained`.
It is checked against `Challenges/MultisiteBoundAttained.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **The Wang–Sontag bound is sharp** (conjectured by Flockerzi–Holstein–Conradi 2014). -/
def MultisiteBoundAttained : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∃ k : PhosphoReaction n → ℝ, (∀ r, 0 < k r) ∧
    ∃ x₀ : PhosphoSpecies n → ℝ, IsPos x₀ ∧
      ((2 * n - 1 : ℕ) : ℕ∞) ≤ ((phosphorylation n).posEquilibriaIn k x₀).encard

end Crn.Problems
