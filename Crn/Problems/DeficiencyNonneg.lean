import Crn.Structure

/-!
# The deficiency is nonnegative

Statement only. Status, sources and reviewer notes:
`problems/deficiency-nonneg.json`.
A solution is a proof of `Crn.Problems.DeficiencyNonneg`.
It is checked against `Challenges/DeficiencyNonneg.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **The deficiency is nonnegative.** -/
def DeficiencyNonneg : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R), 0 ≤ N.deficiency

end Crn.Problems
