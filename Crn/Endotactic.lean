import Crn.Dynamics

/-!
# Endotactic networks and κ-variable mass-action systems

Definitions needed for the extended persistence and permanence conjectures of Craciun,
Nazarov and Pantea (2013) and the results of Gopalkrishnan, Miller and Shiu (2014). Sanity
checks are in `Crn/SanityEndotactic.lean`.

## Choices for an expert to check

1. *Endotactic* follows Gopalkrishnan–Miller–Shiu (2014, Definition 3.14), which works in
   any number of species: for every `w ∈ ℝ^S`, every reaction `y → y'` with
   `⟨w, y' − y⟩ ≠ 0` whose source maximises `⟨w, ·⟩` among the sources of such reactions
   satisfies `⟨w, y' − y⟩ < 0`. GMS (Remark 3.10) say this is equivalent to the
   Craciun–Nazarov–Pantea definition (CNP Definition 4.3, which uses minimal sources and
   `v = −w`).
2. *Strongly endotactic* follows GMS Definition 3.14: endotactic, and for every `w` not
   orthogonal to the stoichiometric subspace some reaction `y → y'` has `⟨w, y' − y⟩ < 0`
   and `y` maximises `⟨w, ·⟩` among **all** sources.
3. *κ-variable systems* (CNP Definition 2.6) let the rate constants vary in time inside
   `(η, 1/η)` for some `0 < η < 1`. CNP ask the rate function to be piecewise
   differentiable. Here it must be differentiable everywhere, a special case. Statements
   "every κ-variable system is …" are therefore implied by, and may be weaker than, the
   corresponding statements of CNP. See REVIEW.md.
4. A solution of a κ-variable system is a function solving
   `x'(t) = ∑ᵣ κᵣ(t) x(t)^{yᵣ} (y'ᵣ − yᵣ)` on `[0, ∞)`, in the same sense as `IsSolution`.
-/

open Filter Topology

noncomputable section

namespace CRN

namespace ReactionNetwork

variable {S R : Type*} [Fintype S] [Fintype R] (N : ReactionNetwork S R)

/-- **Endotactic** (Gopalkrishnan–Miller–Shiu, Definition 3.14). For every direction `w`, a
reaction that changes `⟨w, ·⟩` and whose source is `w`-maximal among the sources of such
reactions decreases `⟨w, ·⟩`. -/
def IsEndotactic : Prop :=
  ∀ (w : S → ℝ) (r : R), ∑ s, w s * N.reactionVec r s ≠ 0 →
    (∀ r', ∑ s, w s * N.reactionVec r' s ≠ 0 →
      ∑ s, w s * (N.src r' s : ℝ) ≤ ∑ s, w s * (N.src r s : ℝ)) →
    ∑ s, w s * N.reactionVec r s < 0

/-- **Strongly endotactic** (Gopalkrishnan–Miller–Shiu, Definition 3.14). Endotactic, and for
every `w` not orthogonal to the stoichiometric subspace there is a reaction decreasing
`⟨w, ·⟩` whose source is `w`-maximal among all sources. -/
def IsStronglyEndotactic : Prop :=
  N.IsEndotactic ∧
    ∀ w : S → ℝ, (∃ v ∈ N.stoichSubspace, ∑ s, w s * v s ≠ 0) →
      ∃ r, ∑ s, w s * N.reactionVec r s < 0 ∧
        ∀ r', ∑ s, w s * (N.src r' s : ℝ) ≤ ∑ s, w s * (N.src r s : ℝ)

end ReactionNetwork

/-- A **κ-variable rate function** (Craciun–Nazarov–Pantea, Definition 2.6, specialised to
differentiable functions): `κ` is differentiable and there is `0 < η < 1` with
`η < κᵣ(t) < 1/η` for all `t` and `r`. -/
def IsKappaVariable {R : Type*} [Fintype R] (κ : ℝ → R → ℝ) : Prop :=
  Differentiable ℝ κ ∧ ∃ η : ℝ, 0 < η ∧ η < 1 ∧ ∀ t r, η < κ t r ∧ κ t r < 1 / η

namespace ReactionNetwork

variable {S R : Type*} [Fintype S] [Fintype R] (N : ReactionNetwork S R)

/-- `x` solves the κ-variable mass-action system `x'(t) = massAction (κ t) (x t)` for all
`t ≥ 0`. -/
def IsKappaSolution (κ : ℝ → R → ℝ) (x : ℝ → S → ℝ) : Prop :=
  ∀ t, 0 ≤ t → HasDerivWithinAt x (N.massAction (κ t) (x t)) (Set.Ici 0) t

/-- Persistence of the κ-variable system (CNP Definition 2.7): along every positive
trajectory, each species is eventually bounded below by a positive constant. -/
def IsKappaPersistent (κ : ℝ → R → ℝ) : Prop :=
  ∀ x : ℝ → S → ℝ, N.IsKappaSolution κ x → IsPos (x 0) →
    ∀ s, ∃ ε > 0, ∀ᶠ t in atTop, ε ≤ x t s

/-- Every positive trajectory of the κ-variable system is bounded. -/
def IsKappaBounded (κ : ℝ → R → ℝ) : Prop :=
  ∀ x : ℝ → S → ℝ, N.IsKappaSolution κ x → IsPos (x 0) →
    ∃ M, ∀ t, 0 ≤ t → ‖x t‖ ≤ M

/-- Permanence of the κ-variable system (CNP Definitions 2.9 and 2.10), in the same form as
`IsPermanent`. -/
def IsKappaPermanent (κ : ℝ → R → ℝ) : Prop :=
  ∀ x₀ : S → ℝ, IsPos x₀ → ∃ ε > 0, ∀ x : ℝ → S → ℝ, N.IsKappaSolution κ x → IsPos (x 0) →
    x 0 - x₀ ∈ N.stoichSubspace → ∀ s, ∀ᶠ t in atTop, ε ≤ x t s ∧ x t s ≤ 1 / ε

end ReactionNetwork

end CRN
