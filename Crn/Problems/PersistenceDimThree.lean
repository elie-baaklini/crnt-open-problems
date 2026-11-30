import Crn.ReactionNetworks

/-!
# Persistence Conjecture for three-dimensional stoichiometric subspace

Statement only. Status, sources and reviewer notes:
`problems/persistence-dim-three.json`.
A solution is a proof of `Crn.Problems.PersistenceDimThree`.
It is checked against `Challenges/PersistenceDimThree.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Persistence Conjecture, dimension 3.** -/
def PersistenceDimThree : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    Module.finrank ℝ N.stoichSubspace = 3 →
    (∀ r, 0 < k r) →
    N.IsWeaklyReversible →
    ∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) →
    ∀ s, ∃ ε > 0, ∀ᶠ t in atTop, ε ≤ x t s

end Crn.Problems
