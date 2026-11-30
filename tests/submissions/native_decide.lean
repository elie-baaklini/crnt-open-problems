-- Expected: REJECTED. `native_decide` trusts the compiler (axiom `Lean.ofReduceBool`).
import Crn.Problems.TestProblem

theorem small : (2 : ℕ) + 3 = 3 + 2 := by native_decide

theorem solution : Crn.Problems.TestProblem := by
  have := small
  intro a b
  exact Nat.add_comm a b
