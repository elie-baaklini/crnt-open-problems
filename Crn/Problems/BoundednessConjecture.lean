import Crn.ReactionNetworks

/-!
# Boundedness Conjecture

Statement only. Status, sources and reviewer notes: `problems/boundedness-conjecture.json`.
A solution is a proof of `Crn.Problems.BoundednessConjecture`.
It is checked against `Challenges/BoundednessConjecture.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Boundedness Conjecture.** Trajectories of weakly reversible mass-action systems
are bounded. -/
def BoundednessConjecture : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    (∀ r, 0 < k r) →
    N.IsWeaklyReversible →
    ∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) →
    ∃ M, ∀ t, 0 ≤ t → ‖x t‖ ≤ M

end Crn.Problems
