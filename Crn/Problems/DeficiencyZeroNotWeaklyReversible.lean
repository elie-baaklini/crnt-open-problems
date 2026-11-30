import Crn.Structure

/-!
# Deficiency zero without weak reversibility: no positive equilibria

Statement only. Status, sources and reviewer notes:
`problems/deficiency-zero-not-wr.json`.
A solution is a proof of `Crn.Problems.DeficiencyZeroNotWeaklyReversible`.
It is checked against `Challenges/DeficiencyZeroNotWeaklyReversible.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Feinberg (1987).** Deficiency zero, not weakly reversible: no positive equilibrium. -/
def DeficiencyZeroNotWeaklyReversible : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R),
    N.deficiency = 0 → ¬ N.IsWeaklyReversible →
    ∀ k : R → ℝ, (∀ r, 0 < k r) → ∀ x : S → ℝ, IsPos x → N.massAction k x ≠ 0

end Crn.Problems
