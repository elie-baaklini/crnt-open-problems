import Crn.Structure

/-!
# Global Attractor Conjecture, single linkage class

Statement only. Status, sources and reviewer notes:
`problems/gac-single-linkage.json`.
A solution is a proof of `Crn.Problems.GlobalAttractorSingleLinkage`.
It is checked against `Challenges/GlobalAttractorSingleLinkage.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Anderson (2011).** The Global Attractor Conjecture for one linkage class. -/
def GlobalAttractorSingleLinkage : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    N.numLinkageClasses = 1 → (∀ r, 0 < k r) → N.IsComplexBalancedSystem k →
    ∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) →
    ∃ c : S → ℝ, IsPos c ∧ c - x 0 ∈ N.stoichSubspace ∧ N.massAction k c = 0 ∧
      Tendsto x atTop (𝓝 c)

end Crn.Problems
