import Crn.Dynamics

/-!
# Adding inflows and outflows preserves nondegenerate multistationarity

Statement only. Status, sources and reviewer notes:
`problems/inheritance-open-extension.json`.
A solution is a proof of `Crn.Problems.InheritanceOpenExtension`.
It is checked against `Challenges/InheritanceOpenExtension.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Banaji–Pantea (2018), Theorem 2.** -/
def InheritanceOpenExtension : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R),
    N.IsNondegeneratelyMultistationary → N.openExtension.IsNondegeneratelyMultistationary

end Crn.Problems
