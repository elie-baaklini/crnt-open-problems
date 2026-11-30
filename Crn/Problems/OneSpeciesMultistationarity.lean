import Crn.Dynamics

/-!
# Which one-species networks are multistationary

Statement only. Status, sources and reviewer notes:
`problems/one-species-classification.json`.
A solution is a proof of `Crn.Problems.OneSpeciesMultistationarity`.
It is checked against `Challenges/OneSpeciesMultistationarity.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Joshi–Shiu (2017), Theorem 3.6(2).** -/
def OneSpeciesMultistationarity : Prop :=
  ∀ {R : Type v} [Fintype R] (N : ReactionNetwork Unit R),
    Nonempty R → (∀ r, N.src r ≠ N.tgt r) →
    (N.IsMultistationary ↔
      (∃ r₁ r₂ r₃, N.src r₁ () < N.src r₂ () ∧ N.src r₂ () < N.src r₃ () ∧
        ((N.src r₁ () < N.tgt r₁ () ∧ N.tgt r₂ () < N.src r₂ () ∧ N.src r₃ () < N.tgt r₃ ()) ∨
         (N.tgt r₁ () < N.src r₁ () ∧ N.src r₂ () < N.tgt r₂ () ∧ N.tgt r₃ () < N.src r₃ ()))) ∨
      (∀ r, (∃ r₁, N.src r₁ = N.src r ∧ N.tgt r₁ () < N.src r₁ ()) ∧
            (∃ r₂, N.src r₂ = N.src r ∧ N.src r₂ () < N.tgt r₂ ())))

end Crn.Problems
