import Crn.Dynamics
import Crn.Families

/-!
# Sequestration networks are multistationary (odd n)

Statement only. Status, sources and reviewer notes:
`problems/sequestration-conjecture.json`.
A solution is a proof of `Crn.Problems.SequestrationConjecture`.
It is checked against `Challenges/SequestrationConjecture.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Sequestration conjecture** (Joshi–Shiu). -/
def SequestrationConjecture : Prop :=
  ∀ m n : ℕ, 2 ≤ m → 3 ≤ n → Odd n →
    (sequestration m n).openExtension.IsNondegeneratelyMultistationary

end Crn.Problems
