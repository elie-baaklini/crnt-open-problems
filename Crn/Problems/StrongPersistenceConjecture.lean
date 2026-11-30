import Crn.ReactionNetworks

/-!
# Persistence Conjecture, ω-limit form

Statement only. Status, sources and reviewer notes:
`problems/persistence-conjecture-strong.json`.
A solution is a proof of `Crn.Problems.StrongPersistenceConjecture`.
It is checked against `Challenges/StrongPersistenceConjecture.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Strong Persistence Conjecture** (Craciun–Nazarov–Pantea). Positive trajectories of
weakly reversible systems have no ω-limit points on the boundary of the orthant. -/
def StrongPersistenceConjecture : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    (∀ r, 0 < k r) →
    N.IsWeaklyReversible →
    ∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) →
    ∀ p : S → ℝ, MapClusterPt p atTop x → IsPos p

end Crn.Problems
