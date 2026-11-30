import Crn.Problems
/-!
# Audit: the problem Props say what the original draft theorems said

Part 1 copies the five statements as they stood after Phase 1 (verbatim from the draft,
minus the unused `[DecidableEq S]`) and checks each is *definitionally* the new Prop
(`Iff.rfl`). Part 2 copies them verbatim from the original draft, with `[DecidableEq S]`,
and proves each is equivalent to the new Prop. The copied statements are `sorry`ed on
purpose: only their types matter here.

Run with `lake env lean audit/OriginalStatements.lean`.
-/

-- Part 1
open Filter Topology CRN ReactionNetwork
namespace Orig
-- Original draft statements, verbatim (including the `[DecidableEq S]` removed in Phase 1).
variable {S R : Type*} [Fintype S] [Fintype R]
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


end Orig
universe u v
section
open Crn.Problems

-- `HornJackson` says exactly what the original theorem `horn_jackson` said.
example : (type_of% @Orig.horn_jackson.{u, v}) ↔ HornJackson.{u, v} :=
  Iff.rfl

-- `GlobalAttractorConjectureFinrankLeThree` says exactly what the original theorem `gac_finrank_le_three` said.
example : (type_of% @Orig.gac_finrank_le_three.{u, v}) ↔ GlobalAttractorConjectureFinrankLeThree.{u, v} :=
  Iff.rfl

-- `GlobalAttractorConjecture` says exactly what the original theorem `global_attractor_conjecture` said.
example : (type_of% @Orig.global_attractor_conjecture.{u, v}) ↔ GlobalAttractorConjecture.{u, v} :=
  Iff.rfl

-- `PersistenceConjecture` says exactly what the original theorem `persistence_conjecture` said.
example : (type_of% @Orig.persistence_conjecture.{u, v}) ↔ PersistenceConjecture.{u, v} :=
  Iff.rfl

-- `BoundednessConjecture` says exactly what the original theorem `boundedness_conjecture` said.
example : (type_of% @Orig.boundedness_conjecture.{u, v}) ↔ BoundednessConjecture.{u, v} :=
  Iff.rfl
end

-- Part 2
open Filter Topology CRN ReactionNetwork
namespace OrigDraft
-- Original draft statements, verbatim (including the `[DecidableEq S]` removed in Phase 1).
variable {S R : Type*} [Fintype S] [DecidableEq S] [Fintype R]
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


end OrigDraft
section
open Crn.Problems

-- `HornJackson` says exactly what the original theorem `horn_jackson` said.
example : (type_of% @OrigDraft.horn_jackson.{u, v}) ↔ HornJackson.{u, v} :=
  ⟨fun h S R _ _ => by classical exact h, fun h S R _ _ _ => h⟩

-- `GlobalAttractorConjectureFinrankLeThree` says exactly what the original theorem `gac_finrank_le_three` said.
example : (type_of% @OrigDraft.gac_finrank_le_three.{u, v}) ↔ GlobalAttractorConjectureFinrankLeThree.{u, v} :=
  ⟨fun h S R _ _ => by classical exact h, fun h S R _ _ _ => h⟩

-- `GlobalAttractorConjecture` says exactly what the original theorem `global_attractor_conjecture` said.
example : (type_of% @OrigDraft.global_attractor_conjecture.{u, v}) ↔ GlobalAttractorConjecture.{u, v} :=
  ⟨fun h S R _ _ => by classical exact h, fun h S R _ _ _ => h⟩

-- `PersistenceConjecture` says exactly what the original theorem `persistence_conjecture` said.
example : (type_of% @OrigDraft.persistence_conjecture.{u, v}) ↔ PersistenceConjecture.{u, v} :=
  ⟨fun h S R _ _ => by classical exact h, fun h S R _ _ _ => h⟩

-- `BoundednessConjecture` says exactly what the original theorem `boundedness_conjecture` said.
example : (type_of% @OrigDraft.boundedness_conjecture.{u, v}) ↔ BoundednessConjecture.{u, v} :=
  ⟨fun h S R _ _ => by classical exact h, fun h S R _ _ _ => h⟩
end
