import Crn.ReactionNetworks

/-!
# Global Attractor Conjecture in dimension at most 3

Statement only. Status, sources and reviewer notes: `problems/gac-finrank-le-three.json`.
A solution is a proof of `Crn.Problems.GlobalAttractorConjectureFinrankLeThree`.
It is checked against `Challenges/GlobalAttractorConjectureFinrankLeThree.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Global Attractor Conjecture, dimension ≤ 3.** Known: Anderson & Shiu (2010)
for dimension 2, Pantea (2012) for dimension 3. -/
def GlobalAttractorConjectureFinrankLeThree : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    (∀ r, 0 < k r) →
    N.IsComplexBalancedSystem k →
    Module.finrank ℝ N.stoichSubspace ≤ 3 →
    ∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) →
    ∃ c : S → ℝ, IsPos c ∧ c - x 0 ∈ N.stoichSubspace ∧ N.massAction k c = 0 ∧
      Tendsto x atTop (𝓝 c)

end Crn.Problems
