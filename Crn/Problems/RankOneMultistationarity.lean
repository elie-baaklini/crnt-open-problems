import Crn.Dynamics

/-!
# Multistationarity of networks with one-dimensional stoichiometric subspace

Statement only. Status, sources and reviewer notes:
`problems/rank-one-multistationarity.json`.
A solution is a proof of `Crn.Problems.RankOneMultistationarity`.
It is checked against `Challenges/RankOneMultistationarity.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Pantea–Voitiuk (proposed).** Multistationarity of rank-one networks. -/
def RankOneMultistationarity : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R),
    Module.finrank ℝ N.stoichSubspace = 1 → (∀ r, N.src r ≠ N.tgt r) →
    (∃ r r', N.src r ≠ N.src r') →
    (N.IsMultistationary ↔
      (∃ i r₁ r₂, N.src r₁ i < N.tgt r₁ i ∧ N.tgt r₂ i < N.src r₂ i ∧ N.src r₁ i < N.src r₂ i) ∧
      (∃ j r₃ r₄, N.tgt r₃ j < N.src r₃ j ∧ N.src r₄ j < N.tgt r₄ j ∧ N.src r₃ j < N.src r₄ j))

end Crn.Problems
