import Crn.Structure

/-!
# Boundedness for weakly reversible networks with one linkage class

Statement only. Status, sources and reviewer notes:
`problems/wr-single-linkage-bounded.json`.
A solution is a proof of `Crn.Problems.BoundednessSingleLinkage`.
It is checked against `Challenges/BoundednessSingleLinkage.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Anderson (2011).** The Boundedness Conjecture for one linkage class. -/
def BoundednessSingleLinkage : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    N.numLinkageClasses = 1 → (∀ r, 0 < k r) → N.IsWeaklyReversible →
    ∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) →
    ∃ M, ∀ t, 0 ≤ t → ‖x t‖ ≤ M

end Crn.Problems
