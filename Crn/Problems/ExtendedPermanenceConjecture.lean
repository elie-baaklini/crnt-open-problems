import Crn.Endotactic

/-!
# Extended Permanence Conjecture

Statement only. Status, sources and reviewer notes:
`problems/extended-permanence-conjecture.json`.
A solution is a proof of `Crn.Problems.ExtendedPermanenceConjecture`.
It is checked against `Challenges/ExtendedPermanenceConjecture.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Extended Permanence Conjecture** (Craciun–Nazarov–Pantea 2013, Section 4). Every
endotactic κ-variable mass-action system is permanent. -/
def ExtendedPermanenceConjecture : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R),
    N.IsEndotactic → ∀ κ : ℝ → R → ℝ, IsKappaVariable κ → N.IsKappaPermanent κ

end Crn.Problems
