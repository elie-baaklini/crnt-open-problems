import Crn.Stability
import Crn.Families

/-!
# Three steady states without bistability in a small network?

Statement only. Status, sources and reviewer notes:
`problems/small-network-three-steady-states-not-bistable.json`.
A solution is a proof of `Crn.Problems.SmallNetworkThreeNotBistable`.
It is checked against `Challenges/SmallNetworkThreeNotBistable.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Tang–Xu (2021), Section 7.** A small network with `cap_pos = 3` and `cap_stab < 2`. -/
def SmallNetworkThreeNotBistable : Prop :=
  ∃ (S : Type) (_ : Fintype S),
    (∃ N : ReactionNetwork S (Fin 2), (∀ r, N.src r ≠ N.tgt r) ∧ N.NoDuplicateReactions ∧
        N.IsPosCapacity 3 ∧ ∀ k : Fin 2 → ℝ, (∀ r, 0 < k r) → ∀ x₀ : S → ℝ,
          (N.stableEquilibriaIn k x₀).encard < 2) ∨
    (∃ N : ReactionNetwork S (Fin 3), (∀ r, N.src r ≠ N.tgt r) ∧ N.NoDuplicateReactions ∧
        N.src 2 = N.tgt 1 ∧ N.tgt 2 = N.src 1 ∧
        N.IsPosCapacity 3 ∧ ∀ k : Fin 3 → ℝ, (∀ r, 0 < k r) → ∀ x₀ : S → ℝ,
          (N.stableEquilibriaIn k x₀).encard < 2) ∨
    (∃ N : ReactionNetwork S (Fin 4), (∀ r, N.src r ≠ N.tgt r) ∧ N.NoDuplicateReactions ∧
        N.src 1 = N.tgt 0 ∧ N.tgt 1 = N.src 0 ∧ N.src 3 = N.tgt 2 ∧ N.tgt 3 = N.src 2 ∧
        N.IsPosCapacity 3 ∧ ∀ k : Fin 4 → ℝ, (∀ r, 0 < k r) → ∀ x₀ : S → ℝ,
          (N.stableEquilibriaIn k x₀).encard < 2)

end Crn.Problems
