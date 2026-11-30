import Crn.Dynamics

/-!
# Adding a dependent reaction preserves nondegenerate multistationarity

Statement only. Status, sources and reviewer notes:
`problems/inheritance-dependent-reaction.json`.
A solution is a proof of `Crn.Problems.InheritanceDependentReaction`.
It is checked against `Challenges/InheritanceDependentReaction.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Banaji–Pantea (2018), Theorem 1.** -/
def InheritanceDependentReaction : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (y y' : S → ℕ),
    (fun s => (y' s : ℝ) - y s) ∈ N.stoichSubspace →
    N.IsNondegeneratelyMultistationary → (N.addReaction y y').IsNondegeneratelyMultistationary

end Crn.Problems
