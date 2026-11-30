import Crn.Structure

/-!
# Under formal balance, detailed balance equals complex balance

Statement only. Status, sources and reviewer notes:
`problems/formal-balance-db-iff-cb.json`.
A solution is a proof of `Crn.Problems.FormalBalanceDetailedIffComplex`.
It is checked against `Challenges/FormalBalanceDetailedIffComplex.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Dickenstein–Pérez Millán (2011), Theorem 1.1.** -/
def FormalBalanceDetailedIffComplex : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    N.IsReversible → N.NoDuplicateReactions → (∀ r, 0 < k r) → N.IsFormallyBalanced k →
    ((∃ c, IsPos c ∧ N.IsDetailedBalanced k c) ↔ N.IsComplexBalancedSystem k)

end Crn.Problems
