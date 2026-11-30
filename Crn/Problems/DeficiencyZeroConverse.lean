import Crn.Structure

/-!
# Complex-balanced for all rates implies weakly reversible and deficiency zero

Statement only. Status, sources and reviewer notes:
`problems/deficiency-zero-converse.json`.
A solution is a proof of `Crn.Problems.DeficiencyZeroConverse`.
It is checked against `Challenges/DeficiencyZeroConverse.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Horn (1972).** Converse of the Deficiency Zero Theorem. -/
def DeficiencyZeroConverse : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R),
    (∀ k : R → ℝ, (∀ r, 0 < k r) → N.IsComplexBalancedSystem k) →
    N.IsWeaklyReversible ∧ N.deficiency = 0

end Crn.Problems
