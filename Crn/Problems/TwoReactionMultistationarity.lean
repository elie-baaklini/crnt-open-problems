import Crn.Dynamics

/-!
# Which two-reaction networks are multistationary

Statement only. Status, sources and reviewer notes:
`problems/two-reaction-multistationarity.json`.
A solution is a proof of `Crn.Problems.TwoReactionMultistationarity`.
It is checked against `Challenges/TwoReactionMultistationarity.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Joshi–Shiu (2017), Theorem 5.1.** -/
def TwoReactionMultistationarity : Prop :=
  ∀ {S : Type u} [Fintype S] (N : ReactionNetwork S (Fin 2)),
    (∀ r, N.src r ≠ N.tgt r) →
    (N.IsMultistationary ↔
      (∃ l : ℝ, 0 < l ∧ N.reactionVec 0 = -l • N.reactionVec 1) ∧
      ((∀ s, N.reactionVec 0 s * ((N.src 1 s : ℝ) - N.src 0 s) = 0) ∨
        ((∃ s, 0 < N.reactionVec 0 s * ((N.src 1 s : ℝ) - N.src 0 s)) ∧
         (∃ s, N.reactionVec 0 s * ((N.src 1 s : ℝ) - N.src 0 s) < 0))))

end Crn.Problems
