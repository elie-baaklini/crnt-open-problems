import Mathlib

/-!
# Chemical reaction network theory: definitions

Definitions for mass-action reaction networks. The problem statements built on them live in
`Crn/Problems/`, one file per problem, each as a `def … : Prop`. Their metadata (status,
sources, reviewer notes) lives in `problems/*.json`.

## Modeling choices for an expert to check

Lean only checks that a proof matches its statement. These choices decide whether
the statements say what chemists mean, so a domain expert should review them.

1. Finitely many species `S` and reactions `R`. A complex is a vector `S → ℕ` of
   stoichiometric coefficients. Duplicate reactions are allowed (their rates add).
2. Mass-action kinetics with constant rate constants `k r > 0`:
   `x' = ∑ᵣ kᵣ · x^(src r) · (tgt r - src r)`.
3. Trajectories are any functions solving the ODE on `[0, ∞)`. Statements quantify
   over such solutions; global existence and uniqueness are treated as separate facts.
4. "Complex-balanced system" means there exists at least one positive complex-balanced
   equilibrium. By Horn's theorem every positive equilibrium is then complex-balanced.
5. Persistence means `liminf xₛ(t) > 0` for every species, written as
   "eventually `xₛ(t) ≥ ε` for some `ε > 0`".
-/

open Filter Topology

noncomputable section

namespace CRN

/-- A reaction network with species `S` and reactions `R`.
Reaction `r` turns the complex `src r` into the complex `tgt r`. -/
structure ReactionNetwork (S R : Type*) where
  src : R → S → ℕ
  tgt : R → S → ℕ

variable {S R : Type*} [Fintype S] [Fintype R]

/-- The monomial `x ^ y = ∏ₛ xₛ ^ yₛ` (with `0 ^ 0 = 1`). -/
def monomial (x : S → ℝ) (y : S → ℕ) : ℝ := ∏ s, x s ^ y s

/-- Every coordinate is strictly positive. -/
def IsPos (x : S → ℝ) : Prop := ∀ s, 0 < x s

namespace ReactionNetwork

variable (N : ReactionNetwork S R)

/-- The reaction vector `tgt r - src r`, as a real vector. -/
def reactionVec (r : R) : S → ℝ := fun s => (N.tgt r s : ℝ) - (N.src r s : ℝ)

/-- The stoichiometric subspace: the span of all reaction vectors.
The stoichiometric compatibility class of `x₀` is `(x₀ + stoichSubspace) ∩ ℝ≥0^S`. -/
def stoichSubspace : Submodule ℝ (S → ℝ) :=
  Submodule.span ℝ (Set.range N.reactionVec)

/-- The mass-action vector field with rate constants `k`. -/
def massAction (k : R → ℝ) (x : S → ℝ) : S → ℝ :=
  ∑ r, (k r * monomial x (N.src r)) • N.reactionVec r

/-- `x` solves `x' = massAction k x` for all `t ≥ 0`. -/
def IsSolution (k : R → ℝ) (x : ℝ → S → ℝ) : Prop :=
  ∀ t, 0 ≤ t → HasDerivWithinAt x (N.massAction k (x t)) (Set.Ici 0) t

/-- `c` is complex-balanced: at every complex `y`, total flux out equals total flux in. -/
def IsComplexBalanced (k : R → ℝ) (c : S → ℝ) : Prop :=
  ∀ y : S → ℕ,
    (∑ r, if N.src r = y then k r * monomial c (N.src r) else 0) =
    (∑ r, if N.tgt r = y then k r * monomial c (N.src r) else 0)

/-- The system has a positive complex-balanced equilibrium. -/
def IsComplexBalancedSystem (k : R → ℝ) : Prop :=
  ∃ c, IsPos c ∧ N.IsComplexBalanced k c

/-- One-step reachability between complexes in the reaction graph. -/
def Step (a b : S → ℕ) : Prop := ∃ r, N.src r = a ∧ N.tgt r = b

/-- Weakly reversible: every reaction lies on a directed cycle of the reaction graph. -/
def IsWeaklyReversible : Prop :=
  ∀ r, Relation.ReflTransGen N.Step (N.tgt r) (N.src r)

end ReactionNetwork

open ReactionNetwork

/-! ## Example: the reversible reaction A ⇌ B (species 0 = A, 1 = B) -/

/-- `A → B` and `B → A`. -/
def reversibleAB : ReactionNetwork (Fin 2) (Fin 2) where
  src := ![Pi.single 0 1, Pi.single 1 1]
  tgt := ![Pi.single 1 1, Pi.single 0 1]

end CRN
