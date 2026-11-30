import Mathlib

/-!
# Test problem (not a real problem)

A deliberately trivial statement, used only to test the solution checker.
Metadata: `problems/test-problem.json`.
-/

namespace Crn.Problems

/-- Addition of natural numbers is commutative. -/
def TestProblem : Prop := ∀ a b : ℕ, a + b = b + a

end Crn.Problems
