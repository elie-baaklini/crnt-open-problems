import Crn.ReactionNetworks

/-!
# Positive equilibria of a complex-balanced system are log-linear

Statement only. Status, sources and reviewer notes:
`problems/hj-log-parametrization.json`.
A solution is a proof of `Crn.Problems.HornJacksonLogParametrization`.
It is checked against `Challenges/HornJacksonLogParametrization.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Horn–Jackson (1972).** The positive equilibria are `{x > 0 : ln x − ln c ∈ 𝒮^⊥}`. -/
def HornJacksonLogParametrization : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ) (c : S → ℝ),
    (∀ r, 0 < k r) → IsPos c → N.IsComplexBalanced k c →
    ∀ x : S → ℝ, IsPos x →
    (N.massAction k x = 0 ↔
      ∀ v ∈ N.stoichSubspace, ∑ s, (Real.log (x s) - Real.log (c s)) * v s = 0)

end Crn.Problems
