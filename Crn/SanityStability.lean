import Crn.Stability
import Crn.SanityDynamics

/-!
# Sanity checks for `Crn.Stability`

Fully proved (no `sorry`).

1. For the one-species network with `x' = −(x − 1)(x − 2)(x − 3)` (`cubic` from
   `Crn/SanityDynamics.lean`), the equilibrium `x = 1` is linearly stable and `x = 2` is
   linearly unstable (derivatives `−2` and `1`); `x = 3` is also linearly stable, so the
   class contains two stable equilibria.
2. Linear stability and linear instability exclude each other.
3. A stable periodic orbit is not constant.

No mass-action network is proved here to have a stable periodic orbit; constructing one in
Lean is itself a substantial task. See REVIEW.md.
-/

namespace CRN

open ReactionNetwork

/-! ## 1. The cubic network -/

/-- On the one-dimensional space, the only eigenvalue is the derivative `q'(c)`. -/
theorem cubic_hasEigenvalue_iff (c : Fin 1 → ℝ) (a b : ℝ) :
    cubic.HasEigenvalueOnStoich cubicRates c a b ↔
      a = -11 + 12 * c 0 - 3 * c 0 ^ 2 ∧ b = 0 := by
  set l := -11 + 12 * c 0 - 3 * c 0 ^ 2 with hl
  constructor
  · rintro ⟨u, -, w, -, hne, hu, hw⟩
    rw [cubic_fderiv] at hu hw
    have eu := congrFun hu 0
    have ew := congrFun hw 0
    simp only [Pi.sub_apply, Pi.smul_apply, Pi.add_apply, smul_eq_mul] at eu ew
    have hpos : 0 < u 0 ^ 2 + w 0 ^ 2 := by
      rcases hne with h | h
      · have : u 0 ≠ 0 := fun h0 => h (by ext i; fin_cases i; exact h0)
        positivity
      · have : w 0 ≠ 0 := fun h0 => h (by ext i; fin_cases i; exact h0)
        positivity
    have hb : b * (u 0 ^ 2 + w 0 ^ 2) = 0 := by linear_combination w 0 * eu - u 0 * ew
    have hb0 : b = 0 := by
      rcases mul_eq_zero.mp hb with h | h
      · exact h
      · linarith
    subst hb0
    have ha : (l - a) * (u 0 ^ 2 + w 0 ^ 2) = 0 := by
      linear_combination u 0 * eu + w 0 * ew
    rcases mul_eq_zero.mp ha with h | h
    · exact ⟨by linarith, rfl⟩
    · linarith
  · rintro ⟨rfl, rfl⟩
    refine ⟨fun _ => 1, by simp [cubic_stoichSubspace], 0, Submodule.zero_mem _,
      Or.inl fun h => by simpa using congrFun h 0, ?_, ?_⟩
    · rw [cubic_fderiv]; funext i; simp [hl]
    · rw [cubic_fderiv]; funext i; simp [hl]

theorem cubic_isLinearlyStable_one :
    cubic.IsLinearlyStable cubicRates (fun _ => 1) := by
  intro a b h
  obtain ⟨rfl, -⟩ := (cubic_hasEigenvalue_iff _ a b).mp h
  norm_num

theorem cubic_isLinearlyUnstable_two :
    cubic.IsLinearlyUnstable cubicRates (fun _ => 2) :=
  ⟨1, 0, one_pos, (cubic_hasEigenvalue_iff _ 1 0).mpr ⟨by norm_num, rfl⟩⟩

theorem cubic_isLinearlyStable_three :
    cubic.IsLinearlyStable cubicRates (fun _ => 3) := by
  intro a b h
  obtain ⟨rfl, -⟩ := (cubic_hasEigenvalue_iff _ a b).mp h
  norm_num

/-- `x = 1` and `x = 3` are two distinct linearly stable equilibria in one class, so the
stable count is at least `2` (the definition is not vacuous). -/
theorem cubic_two_le_stableEquilibriaIn :
    2 ≤ (cubic.stableEquilibriaIn cubicRates (fun _ => 1)).encard := by
  have h1 : (fun _ => (1 : ℝ)) ∈ cubic.stableEquilibriaIn cubicRates (fun _ => 1) :=
    ⟨⟨⟨fun _ => one_pos, by rw [cubic_massAction]; funext i; simp [cubicPoly]; norm_num⟩,
      by simp [cubic_stoichSubspace]⟩, cubic_isLinearlyStable_one⟩
  have h3 : (fun _ => (3 : ℝ)) ∈ cubic.stableEquilibriaIn cubicRates (fun _ => 1) :=
    ⟨⟨⟨fun _ => by norm_num, by rw [cubic_massAction]; funext i; simp [cubicPoly]; norm_num⟩,
      by simp [cubic_stoichSubspace]⟩, cubic_isLinearlyStable_three⟩
  have hne : (fun _ => (1 : ℝ)) ≠ (fun _ : Fin 1 => (3 : ℝ)) := by
    intro h; have := congrFun h 0; norm_num at this
  calc (2 : ℕ∞) = ({fun _ => 1, fun _ => 3} : Set (Fin 1 → ℝ)).encard := by
        rw [Set.encard_pair hne]
    _ ≤ _ := Set.encard_le_encard (Set.insert_subset h1 (Set.singleton_subset_iff.mpr h3))

/-! ## 2. Stable and unstable exclude each other -/

theorem not_isLinearlyStable_of_isLinearlyUnstable {S R : Type*} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ) (c : S → ℝ) (h : N.IsLinearlyUnstable k c) :
    ¬ N.IsLinearlyStable k c := by
  obtain ⟨a, b, ha, hab⟩ := h
  intro hs
  linarith [hs a b hab]

/-! ## 3. Stable periodic orbits are not constant -/

theorem IsStablePeriodicOrbit.not_const {S R : Type*} [Fintype S] [Fintype R]
    {N : ReactionNetwork S R} {k : R → ℝ} {γ : ℝ → S → ℝ} {T : ℝ}
    (h : N.IsStablePeriodicOrbit k γ T) (c : S → ℝ) : γ ≠ fun _ => c := by
  rintro rfl
  obtain ⟨t, -, ht⟩ := h.1.2.2.2.2
  exact ht rfl

end CRN
