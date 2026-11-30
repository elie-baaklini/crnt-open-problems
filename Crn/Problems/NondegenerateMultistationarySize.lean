import Crn.Dynamics

/-!
# Nondegenerately multistationary networks need r + s ≥ 4

Statement only. Status, sources and reviewer notes:
`problems/nondeg-multistationary-size.json`.
A solution is a proof of `Crn.Problems.NondegenerateMultistationarySize`.
It is checked against `Challenges/NondegenerateMultistationarySize.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Joshi–Shiu (2017), Corollary 3.8.** -/
def NondegenerateMultistationarySize : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R),
    N.IsNondegeneratelyMultistationary → 4 ≤ Fintype.card R + Fintype.card S

end Crn.Problems
