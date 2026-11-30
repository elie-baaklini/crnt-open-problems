import Crn.ReactionNetworks

/-!
# Identifiability of rate constants

Statement only. Status, sources and reviewer notes:
`problems/identifiability.json`.
A solution is a proof of `Crn.Problems.RateConstantIdentifiability`.
It is checked against `Challenges/RateConstantIdentifiability.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Craciun–Pantea (2008).** Identifiability of mass-action rate constants. -/
def RateConstantIdentifiability : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R),
    (∀ k k' : R → ℝ, (∀ r, 0 < k r) → (∀ r, 0 < k' r) →
      (∀ x : S → ℝ, IsPos x → N.massAction k x = N.massAction k' x) → k = k') ↔
    ∀ y : S → ℕ, LinearIndependent ℝ (fun r : {r : R // N.src r = y} => N.reactionVec r)

end Crn.Problems
