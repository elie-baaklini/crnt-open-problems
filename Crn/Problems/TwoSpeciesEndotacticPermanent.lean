import Crn.Endotactic

/-!
# Two-species endotactic systems are permanent

Statement only. Status, sources and reviewer notes:
`problems/two-species-endotactic-permanent.json`.
A solution is a proof of `Crn.Problems.TwoSpeciesEndotacticPermanent`.
It is checked against `Challenges/TwoSpeciesEndotacticPermanent.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Craciun–Nazarov–Pantea (2013), Theorem 6.4.** Two-species endotactic κ-variable
mass-action systems are permanent. -/
def TwoSpeciesEndotacticPermanent : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R),
    Fintype.card S = 2 → N.IsEndotactic → ∀ κ : ℝ → R → ℝ, IsKappaVariable κ →
    N.IsKappaPermanent κ

end Crn.Problems
