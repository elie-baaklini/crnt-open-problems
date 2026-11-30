import Crn.ReactionNetworks

/-!
# Trajectories stay in their stoichiometric compatibility class

Statement only. Status, sources and reviewer notes:
`problems/trajectory-in-stoich-class.json`.
A solution is a proof of `Crn.Problems.TrajectoryInStoichClass`.
It is checked against `Challenges/TrajectoryInStoichClass.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Stoichiometric compatibility.** Every solution stays in the affine space
`x 0 + stoichSubspace`. -/
def TrajectoryInStoichClass : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ) (x : ℝ → S → ℝ),
    N.IsSolution k x → ∀ t, 0 ≤ t → x t - x 0 ∈ N.stoichSubspace

end Crn.Problems
