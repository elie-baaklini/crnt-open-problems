import Crn.Dynamics
import Crn.Families

/-!
# No periodic orbit in a three-reaction planar network

Statement only. Status, sources and reviewer notes:
`problems/bbh-planar-no-periodic-orbit.json`.
A solution is a proof of `Crn.Problems.BBHPlanarNoPeriodicOrbit`.
It is checked against `Challenges/BBHPlanarNoPeriodicOrbit.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Banaji–Boros–Hofbauer (2024), Section 6.** The network `2X → 3X + 2Y`, `X + Y → 0`,
`Y → X + Y` has no non-constant positive periodic solution. -/
def BBHPlanarNoPeriodicOrbit : Prop :=
  ∀ k : Fin 3 → ℝ, (∀ r, 0 < k r) → ∀ x : ℝ → Fin 2 → ℝ, bbhPlanar.IsSolution k x →
    IsPos (x 0) → ∀ T > 0, x T = x 0 → ∀ t, 0 ≤ t → x t = x 0

end Crn.Problems
