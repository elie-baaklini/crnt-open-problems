import Crn.ReactionNetworks

/-!
# Complex balance forces weak reversibility

Statement only. Status, sources and reviewer notes:
`problems/cb-implies-weakly-reversible.json`.
A solution is a proof of `Crn.Problems.ComplexBalancedImpliesWeaklyReversible`.
It is checked against `Challenges/ComplexBalancedImpliesWeaklyReversible.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Horn (1972).** Complex-balanced systems are weakly reversible. -/
def ComplexBalancedImpliesWeaklyReversible : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    (∀ r, 0 < k r) → N.IsComplexBalancedSystem k → N.IsWeaklyReversible

end Crn.Problems
