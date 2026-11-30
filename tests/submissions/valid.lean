-- Expected: ACCEPTED. A correct proof of the exact problem statement.
import Crn.Problems.TestProblem

theorem solution : Crn.Problems.TestProblem := by
  intro a b
  exact Nat.add_comm a b
