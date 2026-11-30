import Crn.ReactionNetworks

/-!
# Weakly reversible systems have a positive equilibrium in every class

Statement only. Status, sources and reviewer notes:
`problems/weak-reversibility-existence.json`.
A solution is a proof of `Crn.Problems.WeaklyReversibleExistence`.
It is checked against `Challenges/WeaklyReversibleExistence.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Boros (2019).** Weak reversibility gives a positive equilibrium in every positive
stoichiometric compatibility class, for all positive rates. -/
def WeaklyReversibleExistence : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    (∀ r, 0 < k r) → N.IsWeaklyReversible →
    ∀ x₀ : S → ℝ, IsPos x₀ →
    ∃ c : S → ℝ, IsPos c ∧ c - x₀ ∈ N.stoichSubspace ∧ N.massAction k c = 0

end Crn.Problems
