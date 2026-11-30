import Crn.Dynamics

/-!
# Nondegeneracy Conjecture

Statement only. Status, sources and reviewer notes:
`problems/nondegeneracy-conjecture.json`.
A solution is a proof of `Crn.Problems.NondegeneracyConjecture`.
It is checked against `Challenges/NondegeneracyConjecture.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Nondegeneracy Conjecture** (Joshi–Shiu 2017, Conjecture 2.3). -/
def NondegeneracyConjecture : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R),
    (∃ M : ℕ, ∀ k : R → ℝ, (∀ r, 0 < k r) → ∀ x₀ : S → ℝ,
      (N.posEquilibriaIn k x₀).Finite ∧ (N.posEquilibriaIn k x₀).ncard ≤ M) →
    ∀ k : R → ℝ, (∀ r, 0 < k r) → ∀ x₀ : S → ℝ,
    ∃ k' : R → ℝ, (∀ r, 0 < k' r) ∧ ∃ x₀' : S → ℝ,
      (N.posEquilibriaIn k x₀).ncard ≤
        {c | c ∈ N.posEquilibriaIn k' x₀' ∧ N.IsNondegenerate k' c}.ncard

end Crn.Problems
