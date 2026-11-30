-- Expected: REJECTED, by policy. It states the unfolded definition of the problem
-- (definitionally equal, but not literally `Crn.Problems.TestProblem`). Solutions must
-- name the problem's Prop, so that the statement check is a plain syntactic match.
import Crn.Problems.TestProblem

theorem solution : ∀ a b : ℕ, a + b = b + a := by
  intro a b
  exact Nat.add_comm a b
