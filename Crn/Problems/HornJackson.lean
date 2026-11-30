import Crn.ReactionNetworks

/-!
# Horn–Jackson theorem (1972)

Statement only. Status, sources and reviewer notes: `problems/horn-jackson.json`.
A solution is a proof of `Crn.Problems.HornJackson`.
It is checked against `Challenges/HornJackson.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Horn–Jackson (1972).** A complex-balanced mass-action system has exactly one
positive equilibrium in each positive stoichiometric compatibility class. -/
def HornJackson : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    (∀ r, 0 < k r) →
    N.IsComplexBalancedSystem k →
    ∀ x₀ : S → ℝ, IsPos x₀ →
    ∃! c : S → ℝ, IsPos c ∧ c - x₀ ∈ N.stoichSubspace ∧ N.massAction k c = 0

end Crn.Problems
