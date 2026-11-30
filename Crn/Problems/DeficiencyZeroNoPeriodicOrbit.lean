import Crn.Structure

/-!
# Deficiency zero without weak reversibility: no positive periodic orbits

Statement only. Status, sources and reviewer notes:
`problems/deficiency-zero-no-cycle.json`.
A solution is a proof of `Crn.Problems.DeficiencyZeroNoPeriodicOrbit`.
It is checked against `Challenges/DeficiencyZeroNoPeriodicOrbit.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Feinberg (1987).** Deficiency zero, not weakly reversible: no positive periodic orbit. -/
def DeficiencyZeroNoPeriodicOrbit : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    N.deficiency = 0 → ¬ N.IsWeaklyReversible → (∀ r, 0 < k r) →
    ∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) → ∀ T, 0 < T → x T ≠ x 0

end Crn.Problems
