import Crn.StochasticDynamics
import Crn.Endotactic

/-!
# Some endotactic system of order 3 explodes

Statement only. Status, sources and reviewer notes:
`problems/endotactic-explosive-order-three.json`.
A solution is a proof of `Crn.Problems.EndotacticExplosiveOrderThree`.
It is checked against `Challenges/EndotacticExplosiveOrderThree.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Least order of an explosive endotactic system (Xu, Remark 4.8): order 3, yes.** -/
def EndotacticExplosiveOrderThree : Prop :=
  ∃ (S R : Type) (_ : Fintype S) (_ : Fintype R) (N : ReactionNetwork S R),
      N.IsEndotactic ∧ N.HasOrderAtMost 3 ∧ ∃ k : R → ℝ, (∀ r, 0 < k r) ∧ N.IsStochExplosive k

end Crn.Problems
