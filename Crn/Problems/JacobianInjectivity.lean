import Crn.Dynamics

/-!
# Jacobian criterion for injectivity of fully open networks

Statement only. Status, sources and reviewer notes:
`problems/jacobian-injectivity.json`.
A solution is a proof of `Crn.Problems.JacobianInjectivity`.
It is checked against `Challenges/JacobianInjectivity.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Craciun–Feinberg (2005).** -/
def JacobianInjectivity : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R),
    (∀ k : R ⊕ (S ⊕ S) → ℝ, (∀ r, 0 < k r) →
      Set.InjOn (N.openExtension.massAction k) {x | IsPos x}) ↔
    (∀ k : R ⊕ (S ⊕ S) → ℝ, (∀ r, 0 < k r) → ∀ x : S → ℝ, IsPos x →
      LinearMap.det (fderiv ℝ (N.openExtension.massAction k) x : (S → ℝ) →ₗ[ℝ] (S → ℝ)) ≠ 0)

end Crn.Problems
