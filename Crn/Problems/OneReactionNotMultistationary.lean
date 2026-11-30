import Crn.ReactionNetworks

/-!
# One reaction or one reversible pair is never multistationary

Statement only. Status, sources and reviewer notes:
`problems/one-reaction-not-multistationary.json`.
A solution is a proof of `Crn.Problems.OneReactionNotMultistationary`.
It is checked against `Challenges/OneReactionNotMultistationary.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Joshi–Shiu (2017), Theorem 3.6(1).** -/
def OneReactionNotMultistationary : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R),
    (Fintype.card R = 1 ∨
      (Fintype.card R = 2 ∧ ∀ r, ∃ r', N.src r' = N.tgt r ∧ N.tgt r' = N.src r)) →
    ∀ k : R → ℝ, (∀ r, 0 < k r) →
    ∀ c₁ c₂ : S → ℝ, IsPos c₁ → IsPos c₂ → c₁ - c₂ ∈ N.stoichSubspace →
    N.massAction k c₁ = 0 → N.massAction k c₂ = 0 → c₁ = c₂

end Crn.Problems
