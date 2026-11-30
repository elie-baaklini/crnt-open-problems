import Crn.Endotactic

/-!
# Weakly reversible networks are endotactic

Statement only. Status, sources and reviewer notes:
`problems/wr-implies-endotactic.json`.
A solution is a proof of `Crn.Problems.WeaklyReversibleImpliesEndotactic`.
It is checked against `Challenges/WeaklyReversibleImpliesEndotactic.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Craciun–Nazarov–Pantea (2013), Lemma 4.4.** Weakly reversible networks are
endotactic. -/
def WeaklyReversibleImpliesEndotactic : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R),
    N.IsWeaklyReversible → N.IsEndotactic

end Crn.Problems
