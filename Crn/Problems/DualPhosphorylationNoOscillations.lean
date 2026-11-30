import Crn.Dynamics
import Crn.Families

/-!
# Does the dual futile cycle oscillate? (no)

Statement only. Status, sources and reviewer notes:
`problems/dual-phosphorylation-no-oscillations.json`.
A solution is a proof of `Crn.Problems.DualPhosphorylationNoOscillations`.
It is checked against `Challenges/DualPhosphorylationNoOscillations.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Oscillations in the dual futile cycle (no).** The negation of
`DualPhosphorylationOscillations`. -/
def DualPhosphorylationNoOscillations : Prop :=
  ¬ ∃ k : PhosphoReaction 2 → ℝ, (∀ r, 0 < k r) ∧
      ∃ x : ℝ → PhosphoSpecies 2 → ℝ, (phosphorylation 2).IsSolution k x ∧ IsPos (x 0) ∧
        ∃ T > 0, x T = x 0 ∧ ∃ t, 0 ≤ t ∧ x t ≠ x 0

end Crn.Problems
