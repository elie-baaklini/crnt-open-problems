import Crn.Endotactic

/-!
# Extended Persistence Conjecture

Statement only. Status, sources and reviewer notes:
`problems/extended-persistence-conjecture.json`.
A solution is a proof of `Crn.Problems.ExtendedPersistenceConjecture`.
It is checked against `Challenges/ExtendedPersistenceConjecture.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Extended Persistence Conjecture** (Craciun–Nazarov–Pantea 2013, Section 4). Every
endotactic κ-variable mass-action system is persistent. -/
def ExtendedPersistenceConjecture : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R),
    N.IsEndotactic → ∀ κ : ℝ → R → ℝ, IsKappaVariable κ → N.IsKappaPersistent κ

end Crn.Problems
