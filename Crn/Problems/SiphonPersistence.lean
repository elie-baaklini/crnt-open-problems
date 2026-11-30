import Crn.Structure

/-!
# Persistence from siphons (Angeli–De Leenheer–Sontag)

Statement only. Status, sources and reviewer notes:
`problems/siphon-persistence.json`.
A solution is a proof of `Crn.Problems.SiphonPersistence`.
It is checked against `Challenges/SiphonPersistence.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Angeli–De Leenheer–Sontag (2007), Theorem 2.** -/
def SiphonPersistence : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    N.IsConservative →
    (∀ T : Set S, N.IsSiphon T → ∃ w, N.IsPSemiflow w ∧ ∀ s, w s ≠ 0 → s ∈ T) →
    (∀ r, 0 < k r) →
    ∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) →
    ∀ p : S → ℝ, MapClusterPt p atTop x → IsPos p

end Crn.Problems
