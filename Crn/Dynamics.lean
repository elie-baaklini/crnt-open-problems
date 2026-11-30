import Crn.Structure

/-!
# Dynamical and steady-state notions

Permanence, nondegenerate equilibria, multistationarity, and two ways of enlarging a
network. Sanity checks are in `Crn/SanityDynamics.lean`.

## Choices for an expert to check

1. *Permanence* follows Craciun, Nazarov and Pantea (2013, Definitions 2.9 and 2.10): for
   every stoichiometric compatibility class there is `ε > 0` such that every positive
   trajectory in that class eventually satisfies `ε ≤ xₛ(t) ≤ 1/ε` for every species. (CNP
   write `ε < liminf` and `limsup < 1/ε`; with `ε` existentially quantified the two forms are
   equivalent.)
2. A positive equilibrium `c` is *nondegenerate* if the Jacobian of the vector field at `c`,
   restricted to the stoichiometric subspace `𝒮`, is injective (equivalently, since the
   vector field takes values in `𝒮`, it is an isomorphism `𝒮 → 𝒮`). This is the
   nondegeneracy of Joshi–Shiu and of Banaji–Pantea ("reduced Jacobian determinant ≠ 0").
3. *Multistationary*: for some positive rate constants, some stoichiometric compatibility
   class contains two distinct positive equilibria.
4. The *fully open extension* adds the inflow `0 → s` and the outflow `s → 0` for every
   species `s`.
-/

open Filter Topology

noncomputable section

namespace CRN

namespace ReactionNetwork

variable {S R : Type*} [Fintype S] [Fintype R] (N : ReactionNetwork S R)

/-- Persistence: along every positive trajectory, each species is eventually bounded below
by a positive constant (`liminf xₛ(t) > 0`). The same condition as in
`Crn.Problems.PersistenceConjecture`. -/
def IsPersistent (k : R → ℝ) : Prop :=
  ∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) →
    ∀ s, ∃ ε > 0, ∀ᶠ t in atTop, ε ≤ x t s

/-- Permanence (Craciun–Nazarov–Pantea): for each positive point `x₀` there is `ε > 0` such
that every positive trajectory in the stoichiometric compatibility class of `x₀` eventually
stays in the box `[ε, 1/ε]^S`. -/
def IsPermanent (k : R → ℝ) : Prop :=
  ∀ x₀ : S → ℝ, IsPos x₀ → ∃ ε > 0, ∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) →
    x 0 - x₀ ∈ N.stoichSubspace → ∀ s, ∀ᶠ t in atTop, ε ≤ x t s ∧ x t s ≤ 1 / ε

/-- `c` is a positive equilibrium for the rate constants `k`. -/
def IsPosEquilibrium (k : R → ℝ) (c : S → ℝ) : Prop :=
  IsPos c ∧ N.massAction k c = 0

/-- The Jacobian of the mass-action vector field at `c` is injective on the stoichiometric
subspace. -/
def IsNondegenerate (k : R → ℝ) (c : S → ℝ) : Prop :=
  ∀ v ∈ N.stoichSubspace, fderiv ℝ (N.massAction k) c v = 0 → v = 0

/-- Some positive rate constants give two distinct positive equilibria in one stoichiometric
compatibility class. -/
def IsMultistationary : Prop :=
  ∃ k : R → ℝ, (∀ r, 0 < k r) ∧ ∃ c₁ c₂ : S → ℝ, c₁ ≠ c₂ ∧
    N.IsPosEquilibrium k c₁ ∧ N.IsPosEquilibrium k c₂ ∧ c₁ - c₂ ∈ N.stoichSubspace

/-- As `IsMultistationary`, with both equilibria nondegenerate. -/
def IsNondegeneratelyMultistationary : Prop :=
  ∃ k : R → ℝ, (∀ r, 0 < k r) ∧ ∃ c₁ c₂ : S → ℝ, c₁ ≠ c₂ ∧
    N.IsPosEquilibrium k c₁ ∧ N.IsPosEquilibrium k c₂ ∧ c₁ - c₂ ∈ N.stoichSubspace ∧
    N.IsNondegenerate k c₁ ∧ N.IsNondegenerate k c₂

/-- The positive equilibria for `k` in the stoichiometric compatibility class of `x₀`. -/
def posEquilibriaIn (k : R → ℝ) (x₀ : S → ℝ) : Set (S → ℝ) :=
  {c | N.IsPosEquilibrium k c ∧ c - x₀ ∈ N.stoichSubspace}

open Classical in
/-- The fully open extension: `N` together with `0 → s` (indexed `inr (inl s)`) and
`s → 0` (indexed `inr (inr s)`) for every species `s`. -/
def openExtension : ReactionNetwork S (R ⊕ (S ⊕ S)) where
  src := Sum.elim N.src (Sum.elim (fun _ => 0) (fun s => Pi.single s 1))
  tgt := Sum.elim N.tgt (Sum.elim (fun s => Pi.single s 1) (fun _ => 0))

/-- `N` with one extra reaction `y → y'` (indexed `none`). -/
def addReaction (y y' : S → ℕ) : ReactionNetwork S (Option R) where
  src := fun o => o.elim y N.src
  tgt := fun o => o.elim y' N.tgt

end ReactionNetwork

end CRN
