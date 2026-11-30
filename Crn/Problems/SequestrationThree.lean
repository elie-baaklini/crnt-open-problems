import Crn.Dynamics
import Crn.Families

/-!
# Sequestration networks with three species are multistationary

Statement only. Status, sources and reviewer notes:
`problems/sequestration-n3.json`.
A solution is a proof of `Crn.Problems.SequestrationThree`.
It is checked against `Challenges/SequestrationThree.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Félix–Shiu–Woodstock (2016), Theorem 4.5.** The case `n = 3` of the sequestration
conjecture. -/
def SequestrationThree : Prop :=
  ∀ m : ℕ, 2 ≤ m → (sequestration m 3).openExtension.IsNondegeneratelyMultistationary

end Crn.Problems
