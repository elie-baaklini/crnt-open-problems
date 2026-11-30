import Crn.Dynamics
import Crn.Families

/-!
# Many steady states in the n-site phosphorylation network

Statement only. Status, sources and reviewer notes:
`problems/n-site-lower-bound.json`.
A solution is a proof of `Crn.Problems.MultisiteLowerBound`.
It is checked against `Challenges/MultisiteLowerBound.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Wang–Sontag (2008), Theorem 1.** At least `n + 1` (`n` even) or `n` (`n` odd) positive
steady states in some class, for suitable rate constants. -/
def MultisiteLowerBound : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∃ k : PhosphoReaction n → ℝ, (∀ r, 0 < k r) ∧
    ∃ x₀ : PhosphoSpecies n → ℝ, IsPos x₀ ∧
      ((if Even n then n + 1 else n : ℕ) : ℕ∞) ≤ ((phosphorylation n).posEquilibriaIn k x₀).encard

end Crn.Problems
