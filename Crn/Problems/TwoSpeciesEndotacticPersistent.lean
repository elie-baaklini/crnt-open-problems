import Crn.Endotactic

/-!
# Two-species endotactic systems are persistent and bounded

Statement only. Status, sources and reviewer notes:
`problems/two-species-endotactic-persistent.json`.
A solution is a proof of `Crn.Problems.TwoSpeciesEndotacticPersistent`.
It is checked against `Challenges/TwoSpeciesEndotacticPersistent.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Craciun–Nazarov–Pantea (2013), Theorem 6.2.** Two-species endotactic κ-variable
mass-action systems are persistent and have bounded trajectories. -/
def TwoSpeciesEndotacticPersistent : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R),
    Fintype.card S = 2 → N.IsEndotactic → ∀ κ : ℝ → R → ℝ, IsKappaVariable κ →
    N.IsKappaPersistent κ ∧ N.IsKappaBounded κ

end Crn.Problems
