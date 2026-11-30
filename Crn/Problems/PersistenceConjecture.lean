import Crn.ReactionNetworks

/-!
# Persistence Conjecture (Feinberg)

Statement only. Status, sources and reviewer notes: `problems/persistence-conjecture.json`.
A solution is a proof of `Crn.Problems.PersistenceConjecture`.
It is checked against `Challenges/PersistenceConjecture.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Persistence Conjecture** (Feinberg). In a weakly reversible mass-action system,
no species dies out along a positive trajectory. Implies the Global Attractor
Conjecture. -/
def PersistenceConjecture : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    (∀ r, 0 < k r) →
    N.IsWeaklyReversible →
    ∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) →
    ∀ s, ∃ ε > 0, ∀ᶠ t in atTop, ε ≤ x t s

end Crn.Problems
