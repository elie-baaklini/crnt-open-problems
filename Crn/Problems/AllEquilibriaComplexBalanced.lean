import Crn.ReactionNetworks

/-!
# All positive equilibria of a complex-balanced system are complex-balanced

Statement only. Status, sources and reviewer notes:
`problems/horn-all-equilibria-cb.json`.
A solution is a proof of `Crn.Problems.AllEquilibriaComplexBalanced`.
It is checked against `Challenges/AllEquilibriaComplexBalanced.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Horn–Jackson (1972).** Complex balance is a property of the system, not of one
equilibrium. -/
def AllEquilibriaComplexBalanced : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    (∀ r, 0 < k r) → N.IsComplexBalancedSystem k →
    ∀ x : S → ℝ, IsPos x → N.massAction k x = 0 → N.IsComplexBalanced k x

end Crn.Problems
