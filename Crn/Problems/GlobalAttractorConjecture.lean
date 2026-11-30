import Crn.ReactionNetworks

/-!
# Global Attractor Conjecture (Horn 1974)

Statement only. Status, sources and reviewer notes: `problems/global-attractor-conjecture.json`.
A solution is a proof of `Crn.Problems.GlobalAttractorConjecture`.
It is checked against `Challenges/GlobalAttractorConjecture.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Global Attractor Conjecture** (Horn 1974). For a complex-balanced mass-action
system, every positive trajectory converges to the positive equilibrium in its
stoichiometric compatibility class.

Craciun proposed a full proof (arXiv:1501.02860, revised 2026). A Lean proof would
settle whether it is correct. -/
def GlobalAttractorConjecture : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    (∀ r, 0 < k r) →
    N.IsComplexBalancedSystem k →
    ∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) →
    ∃ c : S → ℝ, IsPos c ∧ c - x 0 ∈ N.stoichSubspace ∧ N.massAction k c = 0 ∧
      Tendsto x atTop (𝓝 c)

end Crn.Problems
