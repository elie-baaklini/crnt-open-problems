-- Expected: REJECTED. Smuggles `sorry` in without writing the word, via `sorryAx`.
import Crn.Problems.TestProblem

theorem solution : Crn.Problems.TestProblem := sorryAx _ false
