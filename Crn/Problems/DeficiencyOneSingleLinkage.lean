import Crn.Structure

/-!
# Deficiency one, one linkage class: a unique equilibrium per class

Statement only. Status, sources and reviewer notes:
`problems/deficiency-one-single-linkage.json`.
A solution is a proof of `Crn.Problems.DeficiencyOneSingleLinkage`.
It is checked against `Challenges/DeficiencyOneSingleLinkage.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Deficiency One Theorem, single linkage class.** -/
def DeficiencyOneSingleLinkage : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R),
    N.IsWeaklyReversible → N.deficiency = 1 → N.numLinkageClasses = 1 →
    ∀ k : R → ℝ, (∀ r, 0 < k r) → ∀ x₀ : S → ℝ, IsPos x₀ →
    ∃! c : S → ℝ, IsPos c ∧ c - x₀ ∈ N.stoichSubspace ∧ N.massAction k c = 0

end Crn.Problems
