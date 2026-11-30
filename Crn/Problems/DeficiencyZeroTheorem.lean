import Crn.Structure

/-!
# Deficiency Zero Theorem

Statement only. Status, sources and reviewer notes:
`problems/deficiency-zero-wr.json`.
A solution is a proof of `Crn.Problems.DeficiencyZeroTheorem`.
It is checked against `Challenges/DeficiencyZeroTheorem.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Deficiency Zero Theorem** (Feinberg, Horn 1972). -/
def DeficiencyZeroTheorem : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R),
    N.IsWeaklyReversible → N.deficiency = 0 →
    ∀ k : R → ℝ, (∀ r, 0 < k r) → N.IsComplexBalancedSystem k

end Crn.Problems
