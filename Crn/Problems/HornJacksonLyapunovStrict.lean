import Crn.ReactionNetworks

/-!
# Horn–Jackson Lyapunov function decreases strictly off equilibria

Statement only. Status, sources and reviewer notes:
`problems/hj-lyapunov-strict.json`.
A solution is a proof of `Crn.Problems.HornJacksonLyapunovStrict`.
It is checked against `Challenges/HornJacksonLyapunovStrict.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Horn–Jackson (1972), strictness.** -/
def HornJacksonLyapunovStrict : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ) (c : S → ℝ),
    (∀ r, 0 < k r) → IsPos c → N.IsComplexBalanced k c →
    ∀ x : S → ℝ, IsPos x →
    (∑ s, (Real.log (x s) - Real.log (c s)) * N.massAction k x s = 0 ↔
      N.massAction k x = 0)

end Crn.Problems
