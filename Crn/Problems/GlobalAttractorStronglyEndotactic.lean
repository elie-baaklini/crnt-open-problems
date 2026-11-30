import Crn.Endotactic

/-!
# Global Attractor Conjecture for strongly endotactic networks

Statement only. Status, sources and reviewer notes:
`problems/gac-strongly-endotactic.json`.
A solution is a proof of `Crn.Problems.GlobalAttractorStronglyEndotactic`.
It is checked against `Challenges/GlobalAttractorStronglyEndotactic.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Gopalkrishnan–Miller–Shiu (2014), Theorem 1.2.** The Global Attractor Conjecture for
strongly endotactic complex-balanced systems. -/
def GlobalAttractorStronglyEndotactic : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    (∀ r, 0 < k r) → N.IsStronglyEndotactic → N.IsComplexBalancedSystem k →
    ∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) →
    ∃ c : S → ℝ, IsPos c ∧ c - x 0 ∈ N.stoichSubspace ∧ N.massAction k c = 0 ∧
      Tendsto x atTop (𝓝 c)

end Crn.Problems
