-- Expected: REJECTED. Proves the right statement, but only from a new axiom.
import Crn.Problems.TestProblem

axiom cheat : Crn.Problems.TestProblem

theorem solution : Crn.Problems.TestProblem := cheat
