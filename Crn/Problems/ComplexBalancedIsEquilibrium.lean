import Crn.ReactionNetworks

/-!
# Complex-balanced points are equilibria

Statement only. Status, sources and reviewer notes:
`problems/cb-is-equilibrium.json`.
A solution is a proof of `Crn.Problems.ComplexBalancedIsEquilibrium`.
It is checked against `Challenges/ComplexBalancedIsEquilibrium.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Complex balance implies equilibrium.** -/
def ComplexBalancedIsEquilibrium : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ) (c : S → ℝ),
    N.IsComplexBalanced k c → N.massAction k c = 0

end Crn.Problems
