import Crn.ReactionNetworks

/-!
# A positive steady state exists for some rates iff the network is consistent

Statement only. Status, sources and reviewer notes:
`problems/consistency-iff-steady-state.json`.
A solution is a proof of `Crn.Problems.ConsistencyIffSteadyState`.
It is checked against `Challenges/ConsistencyIffSteadyState.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Joshi–Shiu (2017), Lemma 2.7.** -/
def ConsistencyIffSteadyState : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R),
    (∃ k : R → ℝ, (∀ r, 0 < k r) ∧ ∃ x : S → ℝ, IsPos x ∧ N.massAction k x = 0) ↔
    ∃ α : R → ℝ, (∀ r, 0 < α r) ∧ ∑ r, α r • N.reactionVec r = 0

end Crn.Problems
