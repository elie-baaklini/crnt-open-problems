import Crn.ReactionNetworks

/-!
# Boundedness for two-species weakly reversible systems

Statement only. Status, sources and reviewer notes:
`problems/boundedness-two-species.json`.
A solution is a proof of `Crn.Problems.BoundednessTwoSpecies`.
It is checked against `Challenges/BoundednessTwoSpecies.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Craciun–Nazarov–Pantea (2013).** Two-species weakly reversible systems have bounded
trajectories. -/
def BoundednessTwoSpecies : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    Fintype.card S = 2 →
    (∀ r, 0 < k r) →
    N.IsWeaklyReversible →
    ∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) →
    ∃ M, ∀ t, 0 ≤ t → ‖x t‖ ≤ M

end Crn.Problems
