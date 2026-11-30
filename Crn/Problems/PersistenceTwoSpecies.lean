import Crn.ReactionNetworks

/-!
# Persistence for two-species weakly reversible systems

Statement only. Status, sources and reviewer notes:
`problems/persistence-two-species.json`.
A solution is a proof of `Crn.Problems.PersistenceTwoSpecies`.
It is checked against `Challenges/PersistenceTwoSpecies.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Craciun–Nazarov–Pantea (2013).** Two-species weakly reversible systems are
persistent. -/
def PersistenceTwoSpecies : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    Fintype.card S = 2 →
    (∀ r, 0 < k r) →
    N.IsWeaklyReversible →
    ∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) →
    ∀ s, ∃ ε > 0, ∀ᶠ t in atTop, ε ≤ x t s

end Crn.Problems
