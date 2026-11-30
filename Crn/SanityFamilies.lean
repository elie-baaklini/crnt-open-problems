import Crn.Families

/-!
# Sanity checks for `Crn.Families`

Fully proved (no `sorry`). Reaction vectors of `K_{2,3}`: `X₁ → 2X₃`, `X₁ + X₂ → 0`,
`X₂ + X₃ → 0`.
-/

namespace CRN

open ReactionNetwork

theorem sequestration_two_three_none :
    (sequestration 2 3).reactionVec none = ![-1, 0, 2] := by
  ext i; fin_cases i <;> simp [reactionVec, sequestration]

theorem sequestration_two_three_zero :
    (sequestration 2 3).reactionVec (some 0) = ![-1, -1, 0] := by
  ext i; fin_cases i <;> simp [reactionVec, sequestration]

theorem sequestration_two_three_one :
    (sequestration 2 3).reactionVec (some 1) = ![0, -1, -1] := by
  ext i; fin_cases i <;> simp [reactionVec, sequestration]

end CRN
