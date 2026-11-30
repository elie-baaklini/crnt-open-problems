import Crn.Dynamics

/-!
# Small bimolecular networks are not nondegenerately multistationary

Statement only. Status, sources and reviewer notes:
`problems/bimolecular-small-not-multistationary.json`.
A solution is a proof of `Crn.Problems.BimolecularSmallNotMultistationary`.
It is checked against `Challenges/BimolecularSmallNotMultistationary.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Joshi–Shiu (2017), Corollaries 3.12 and 5.5.** -/
def BimolecularSmallNotMultistationary : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R),
    N.IsAtMostBimolecular →
    (Fintype.card R = 1 ∨ Fintype.card S = 1 ∨ Fintype.card R = 2) →
    ¬ N.IsNondegeneratelyMultistationary

end Crn.Problems
