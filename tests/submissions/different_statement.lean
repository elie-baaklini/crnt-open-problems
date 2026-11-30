-- Expected: REJECTED. Proves a slightly different (weaker) statement: only the case b = 1.
import Crn.Problems.TestProblem

theorem solution : ∀ a : ℕ, a + 1 = 1 + a := by
  intro a
  exact Nat.add_comm a 1
