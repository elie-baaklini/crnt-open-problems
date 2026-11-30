import Crn.ReactionNetworks

/-!
# Bounded trajectories are persistent when the stoichiometric subspace is two-dimensional

Statement only. Status, sources and reviewer notes:
`problems/persistence-dim-two-bounded.json`.
A solution is a proof of `Crn.Problems.PersistenceDimTwoBounded`.
It is checked against `Challenges/PersistenceDimTwoBounded.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Pantea (2012).** Weakly reversible, two-dimensional stoichiometric subspace: bounded
positive trajectories are persistent. -/
def PersistenceDimTwoBounded : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    Module.finrank ℝ N.stoichSubspace = 2 →
    (∀ r, 0 < k r) →
    N.IsWeaklyReversible →
    ∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) →
    (∃ M, ∀ t, 0 ≤ t → ‖x t‖ ≤ M) →
    ∀ s, ∃ ε > 0, ∀ᶠ t in atTop, ε ≤ x t s

end Crn.Problems
