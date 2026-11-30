import Crn.Dynamics

/-!
# Permanence Conjecture

Statement only. Status, sources and reviewer notes:
`problems/permanence-conjecture.json`.
A solution is a proof of `Crn.Problems.PermanenceConjecture`.
It is checked against `Challenges/PermanenceConjecture.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Permanence Conjecture** (Craciun–Nazarov–Pantea). Weakly reversible mass-action systems
are permanent. -/
def PermanenceConjecture : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    (∀ r, 0 < k r) → N.IsWeaklyReversible → N.IsPermanent k

end Crn.Problems
