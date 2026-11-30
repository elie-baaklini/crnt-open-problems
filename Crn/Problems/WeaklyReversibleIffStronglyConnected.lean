import Crn.Structure

/-!
# Weak reversibility means every linkage class is strongly connected

Statement only. Status, sources and reviewer notes:
`problems/wr-iff-linkage-strongly-connected.json`.
A solution is a proof of `Crn.Problems.WeaklyReversibleIffStronglyConnected`.
It is checked against `Challenges/WeaklyReversibleIffStronglyConnected.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Two definitions of weak reversibility agree.** -/
def WeaklyReversibleIffStronglyConnected : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R),
    N.IsWeaklyReversible ↔
      ∀ y z, y ∈ N.complexes → z ∈ N.complexes → Relation.EqvGen N.Step y z →
        Relation.ReflTransGen N.Step y z

end Crn.Problems
