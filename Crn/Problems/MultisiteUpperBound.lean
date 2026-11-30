import Crn.Dynamics
import Crn.Families

/-!
# At most 2n − 1 steady states in the n-site phosphorylation network

Statement only. Status, sources and reviewer notes:
`problems/n-site-upper-bound.json`.
A solution is a proof of `Crn.Problems.MultisiteUpperBound`.
It is checked against `Challenges/MultisiteUpperBound.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Wang–Sontag (2008), Theorem 3.** At most `2n − 1` positive steady states per class. -/
def MultisiteUpperBound : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ k : PhosphoReaction n → ℝ, (∀ r, 0 < k r) →
    ∀ x₀ : PhosphoSpecies n → ℝ, IsPos x₀ →
    ((phosphorylation n).posEquilibriaIn k x₀).Finite ∧
      ((phosphorylation n).posEquilibriaIn k x₀).ncard ≤ 2 * n - 1

end Crn.Problems
