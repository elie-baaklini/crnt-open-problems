import Crn.Dynamics

/-!
# Permanence for weakly reversible networks with one linkage class

Statement only. Status, sources and reviewer notes:
`problems/wr-single-linkage-permanent.json`.
A solution is a proof of `Crn.Problems.PermanenceSingleLinkage`.
It is checked against `Challenges/PermanenceSingleLinkage.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Boros–Hofbauer (2020).** The Permanence Conjecture for one linkage class. -/
def PermanenceSingleLinkage : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    N.numLinkageClasses = 1 → (∀ r, 0 < k r) → N.IsWeaklyReversible → N.IsPermanent k

end Crn.Problems
