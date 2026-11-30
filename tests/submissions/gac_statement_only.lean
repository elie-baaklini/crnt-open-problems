-- Expected: REJECTED, but with the statement check PASSING. Shows that the checker
-- matches the universe-polymorphic statement of a real problem written the way the
-- README asks; the proof is a hidden `sorry`, so the axiom check must fail.
import Crn.Problems.GlobalAttractorConjecture

theorem solution : Crn.Problems.GlobalAttractorConjecture := sorryAx _ false
