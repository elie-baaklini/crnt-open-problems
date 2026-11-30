import Crn.Endotactic

/-!
# Strongly endotactic networks are permanent

Statement only. Status, sources and reviewer notes:
`problems/strongly-endotactic-permanent.json`.
A solution is a proof of `Crn.Problems.StronglyEndotacticPermanent`.
It is checked against `Challenges/StronglyEndotacticPermanent.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Gopalkrishnan–Miller–Shiu (2014), Theorem 1.1.** Strongly endotactic mass-action systems
are permanent. -/
def StronglyEndotacticPermanent : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ),
    (∀ r, 0 < k r) → N.IsStronglyEndotactic → N.IsPermanent k

end Crn.Problems
