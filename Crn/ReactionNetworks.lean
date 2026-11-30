import Mathlib

/-!
# Chemical reaction network theory: first problem set

Draft definitions for mass-action reaction networks, plus five problem statements
(two known theorems, three open or not yet verified), each left as `sorry`.

STATUS: draft, not yet compiled against Mathlib. Expect small fixes.

## Problems

| Name                          | Status                                                  |
|-------------------------------|---------------------------------------------------------|
| `horn_jackson`                | Known (Horn & Jackson 1972), no Lean proof yet           |
| `gac_finrank_le_three`        | Known (Anderson & Shiu 2010; Pantea 2012), no Lean proof |
| `global_attractor_conjecture` | Proposed proof: Craciun, arXiv:1501.02860 (rev. 2026),   |
|                               | not yet formally verified                                |
| `persistence_conjecture`      | Open (Feinberg)                                          |
| `boundedness_conjecture`      | Open                                                     |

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

/-! ## Known theorems (warm-ups, no Lean proof yet) -/

/-- **Horn–Jackson (1972).** A complex-balanced mass-action system has exactly one
positive equilibrium in each positive stoichiometric compatibility class. -/
theorem horn_jackson (N : ReactionNetwork S R) (k : R → ℝ) (hk : ∀ r, 0 < k r)
    (hcb : N.IsComplexBalancedSystem k) (x₀ : S → ℝ) (hx₀ : IsPos x₀) :
    ∃! c : S → ℝ, IsPos c ∧ c - x₀ ∈ N.stoichSubspace ∧ N.massAction k c = 0 := by
  sorry

/-- **Global Attractor Conjecture, dimension ≤ 3.** Known: Anderson & Shiu (2010)
for dimension 2, Pantea (2012) for dimension 3. -/
theorem gac_finrank_le_three (N : ReactionNetwork S R) (k : R → ℝ) (hk : ∀ r, 0 < k r)
    (hcb : N.IsComplexBalancedSystem k)
    (hdim : Module.finrank ℝ N.stoichSubspace ≤ 3)
    (x : ℝ → S → ℝ) (hx : N.IsSolution k x) (hx₀ : IsPos (x 0)) :
    ∃ c : S → ℝ, IsPos c ∧ c - x 0 ∈ N.stoichSubspace ∧ N.massAction k c = 0 ∧
      Tendsto x atTop (𝓝 c) := by
  sorry

/-! ## Open or unverified -/

/-- **Global Attractor Conjecture** (Horn 1974). For a complex-balanced mass-action
system, every positive trajectory converges to the positive equilibrium in its
stoichiometric compatibility class.

Craciun proposed a full proof (arXiv:1501.02860, revised 2026). A Lean proof would
settle whether it is correct. -/
theorem global_attractor_conjecture (N : ReactionNetwork S R) (k : R → ℝ)
    (hk : ∀ r, 0 < k r) (hcb : N.IsComplexBalancedSystem k)
    (x : ℝ → S → ℝ) (hx : N.IsSolution k x) (hx₀ : IsPos (x 0)) :
    ∃ c : S → ℝ, IsPos c ∧ c - x 0 ∈ N.stoichSubspace ∧ N.massAction k c = 0 ∧
      Tendsto x atTop (𝓝 c) := by
  sorry

/-- **Persistence Conjecture** (Feinberg). In a weakly reversible mass-action system,
no species dies out along a positive trajectory. Implies the Global Attractor
Conjecture. -/
theorem persistence_conjecture (N : ReactionNetwork S R) (k : R → ℝ)
    (hk : ∀ r, 0 < k r) (hwr : N.IsWeaklyReversible)
    (x : ℝ → S → ℝ) (hx : N.IsSolution k x) (hx₀ : IsPos (x 0)) :
    ∀ s, ∃ ε > 0, ∀ᶠ t in atTop, ε ≤ x t s := by
  sorry

/-- **Boundedness Conjecture.** Trajectories of weakly reversible mass-action systems
are bounded. -/
theorem boundedness_conjecture (N : ReactionNetwork S R) (k : R → ℝ)
    (hk : ∀ r, 0 < k r) (hwr : N.IsWeaklyReversible)
    (x : ℝ → S → ℝ) (hx : N.IsSolution k x) (hx₀ : IsPos (x 0)) :
    ∃ M, ∀ t, 0 ≤ t → ‖x t‖ ≤ M := by
  sorry

end CRN
