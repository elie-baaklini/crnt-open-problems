import Crn.Dynamics

/-!
# Number of nondegenerate steady states of one-species networks

Statement only. Status, sources and reviewer notes:
`problems/one-species-T-alternating.json`.
A solution is a proof of `Crn.Problems.OneSpeciesNondegenerateCount`.
It is checked against `Challenges/OneSpeciesNondegenerateCount.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Joshi–Shiu (2017), Theorem 3.6(2b).** -/
def OneSpeciesNondegenerateCount : Prop :=
  ∀ {R : Type v} [Fintype R] (N : ReactionNetwork Unit R),
    (∀ r, N.src r ≠ N.tgt r) → ∀ T : ℕ, 2 ≤ T →
    ((∃ k : R → ℝ, (∀ r, 0 < k r) ∧ ∃ C : Finset (Unit → ℝ), T ≤ C.card ∧
        ∀ c ∈ C, N.IsPosEquilibrium k c ∧ N.IsNondegenerate k c) ↔
      ∃ g : Fin (T + 1) → R, StrictMono (fun i => N.src (g i) ()) ∧
        ∀ i : Fin T, (N.src (g i.castSucc) () < N.tgt (g i.castSucc) () ↔
          N.tgt (g i.succ) () < N.src (g i.succ) ()))

end Crn.Problems
