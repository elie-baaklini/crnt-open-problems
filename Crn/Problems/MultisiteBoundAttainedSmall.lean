import Crn.Dynamics
import Crn.Families

/-!
# 2n − 1 steady states for 3 and 4 sites

Statement only. Status, sources and reviewer notes:
`problems/n-site-bound-attained-small.json`.
A solution is a proof of `Crn.Problems.MultisiteBoundAttainedSmall`.
It is checked against `Challenges/MultisiteBoundAttainedSmall.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Flockerzi–Holstein–Conradi (2014), Section 5.** Five positive steady states for `n = 3`
and seven for `n = 4`, in one class. -/
def MultisiteBoundAttainedSmall : Prop :=
  (∃ k : PhosphoReaction 3 → ℝ, (∀ r, 0 < k r) ∧ ∃ x₀ : PhosphoSpecies 3 → ℝ, IsPos x₀ ∧
    (5 : ℕ∞) ≤ ((phosphorylation 3).posEquilibriaIn k x₀).encard) ∧
  (∃ k : PhosphoReaction 4 → ℝ, (∀ r, 0 < k r) ∧ ∃ x₀ : PhosphoSpecies 4 → ℝ, IsPos x₀ ∧
    (7 : ℕ∞) ≤ ((phosphorylation 4).posEquilibriaIn k x₀).encard)

end Crn.Problems
