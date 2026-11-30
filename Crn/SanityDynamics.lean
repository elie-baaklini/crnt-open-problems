import Crn.Dynamics
import Crn.SanityStructure

/-!
# Sanity checks for `Crn.Dynamics`

Fully proved (no `sorry`).

1. Permanence implies persistence.
2. The fully open extension has the whole space as stoichiometric subspace.
3. A ⇌ B is not multistationary (negative check).
4. A one-species network with three positive equilibria `x = 1, 2, 3` is nondegenerately
   multistationary (positive check; shows the definitions are not vacuous).
-/

open Filter Topology

namespace CRN

open ReactionNetwork

variable {S R : Type*} [Fintype S] [Fintype R]

/-! ## 1. Permanence implies persistence -/

theorem isPersistent_of_isPermanent (N : ReactionNetwork S R) (k : R → ℝ)
    (h : N.IsPermanent k) : N.IsPersistent k := by
  intro x hx hx0 s
  obtain ⟨ε, hε, hperm⟩ := h (x 0) hx0
  exact ⟨ε, hε, (hperm x hx hx0 (by simp) s).mono fun _ ht => ht.1⟩

/-! ## 2. The fully open extension spans everything -/

omit [Fintype S] [Fintype R] in
theorem openExtension_stoichSubspace [Finite S] (N : ReactionNetwork S R) :
    N.openExtension.stoichSubspace = ⊤ := by
  classical
  have := Fintype.ofFinite S
  rw [eq_top_iff]
  intro v _
  have hv : v = ∑ s, v s • N.openExtension.reactionVec (Sum.inr (Sum.inl s)) := by
    ext i
    simp [reactionVec, openExtension, Pi.single_apply, Finset.sum_apply]
  rw [hv]
  exact Submodule.sum_mem _ fun s _ =>
    Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩)

/-! ## 3. A ⇌ B is not multistationary -/

theorem reversibleAB_massAction_apply (k : Fin 2 → ℝ) (x : Fin 2 → ℝ) :
    reversibleAB.massAction k x 0 = k 1 * x 1 - k 0 * x 0 := by
  simp [massAction, Fin.sum_univ_two, monomial, reversibleAB, reactionVec, Pi.single_apply]
  ring

theorem reversibleAB_not_isMultistationary : ¬ reversibleAB.IsMultistationary := by
  rintro ⟨k, hk, c₁, c₂, hne, ⟨-, h₁⟩, ⟨-, h₂⟩, hS⟩
  rw [reversibleAB_stoichSubspace, Submodule.mem_span_singleton] at hS
  obtain ⟨a, ha⟩ := hS
  have e₀ := congrFun ha 0
  have e₁ := congrFun ha 1
  simp only [Fin.isValue, Pi.smul_apply, Matrix.cons_val_zero, smul_eq_mul, mul_neg, mul_one,
    Pi.sub_apply, Matrix.cons_val_one, Matrix.cons_val_fin_one] at e₀ e₁
  have f₁ := reversibleAB_massAction_apply k c₁
  have f₂ := reversibleAB_massAction_apply k c₂
  rw [h₁] at f₁
  rw [h₂] at f₂
  simp only [Pi.zero_apply] at f₁ f₂
  have : a * (k 0 + k 1) = 0 := by linear_combination k 1 * e₁ - k 0 * e₀ - f₁ + f₂
  have ha0 : a = 0 := by
    rcases mul_eq_zero.mp this with h | h
    · exact h
    · linarith [hk 0, hk 1]
  apply hne
  ext i
  fin_cases i <;> simp <;> linarith

/-! ## 4. A nondegenerately multistationary network

`0 → X` (rate 6), `X → 0` (rate 11), `2X → 3X` (rate 6), `3X → 2X` (rate 1), so
`x' = 6 − 11x + 6x² − x³ = −(x − 1)(x − 2)(x − 3)`. -/

/-- The one-species network with reactions `0 → X`, `X → 0`, `2X → 3X`, `3X → 2X`. -/
def cubic : ReactionNetwork (Fin 1) (Fin 4) where
  src := ![fun _ => 0, fun _ => 1, fun _ => 2, fun _ => 3]
  tgt := ![fun _ => 1, fun _ => 0, fun _ => 3, fun _ => 2]

/-- Rate constants `6, 11, 6, 1`. -/
def cubicRates : Fin 4 → ℝ := ![6, 11, 6, 1]

/-- The polynomial `q(t) = 6 − 11t + 6t² − t³`. -/
def cubicPoly (t : ℝ) : ℝ := 6 - 11 * t + 6 * t ^ 2 - t ^ 3

theorem cubic_massAction :
    cubic.massAction cubicRates = fun x _ => cubicPoly (x 0) := by
  funext x i
  fin_cases i
  simp [massAction, Fin.sum_univ_four, monomial, cubic, cubicRates, reactionVec, cubicPoly]
  ring

theorem cubic_stoichSubspace : cubic.stoichSubspace = ⊤ := by
  rw [eq_top_iff]
  intro v _
  have hv : v = v 0 • cubic.reactionVec 0 := by
    ext i; fin_cases i; simp [reactionVec, cubic]
  rw [hv]
  exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩)

theorem hasDerivAt_cubicPoly (t : ℝ) :
    HasDerivAt cubicPoly (-11 + 12 * t - 3 * t ^ 2) t := by
  have := ((((hasDerivAt_id t).const_mul 11).const_sub 6).add
    (((hasDerivAt_id t).pow 2).const_mul 6)).sub ((hasDerivAt_id t).pow 3)
  convert this using 1
  · funext s; simp [cubicPoly]
  · simp; ring

theorem cubic_fderiv (c v : Fin 1 → ℝ) :
    fderiv ℝ (cubic.massAction cubicRates) c v =
      fun _ => (-11 + 12 * c 0 - 3 * c 0 ^ 2) * v 0 := by
  rw [cubic_massAction]
  have h1 : HasFDerivAt (fun x : Fin 1 → ℝ => cubicPoly (x 0))
      ((ContinuousLinearMap.toSpanSingleton ℝ (-11 + 12 * c 0 - 3 * c 0 ^ 2)).comp
        (ContinuousLinearMap.proj 0)) c := by
    have := (hasDerivAt_cubicPoly (c 0)).hasFDerivAt.comp c
      (hasFDerivAt_apply (𝕜 := ℝ) (F' := fun _ : Fin 1 => ℝ) 0 c)
    exact this
  have h2 : HasFDerivAt (fun x : Fin 1 → ℝ => fun _ : Fin 1 => cubicPoly (x 0))
      (ContinuousLinearMap.pi fun _ =>
        (ContinuousLinearMap.toSpanSingleton ℝ (-11 + 12 * c 0 - 3 * c 0 ^ 2)).comp
          (ContinuousLinearMap.proj 0)) c :=
    hasFDerivAt_pi.2 fun _ => h1
  rw [h2.fderiv]
  funext i
  simp [mul_comm]

theorem cubic_isNondegenerate (c : Fin 1 → ℝ) (hc : -11 + 12 * c 0 - 3 * c 0 ^ 2 ≠ 0) :
    cubic.IsNondegenerate cubicRates c := by
  intro v _ hv
  rw [cubic_fderiv] at hv
  have := congrFun hv 0
  simp only [Pi.zero_apply, mul_eq_zero, hc, false_or] at this
  ext i; fin_cases i; exact this

theorem cubic_isNondegeneratelyMultistationary : cubic.IsNondegeneratelyMultistationary := by
  refine ⟨cubicRates, ?_, fun _ => 1, fun _ => 2, ?_, ⟨fun _ => one_pos, ?_⟩,
    ⟨fun _ => two_pos, ?_⟩, by simp [cubic_stoichSubspace],
    cubic_isNondegenerate _ (by norm_num), cubic_isNondegenerate _ (by norm_num)⟩
  · intro r; fin_cases r <;> simp [cubicRates]
  · intro h; simpa using congrFun h 0
  · rw [cubic_massAction]; funext i; simp [cubicPoly]; norm_num
  · rw [cubic_massAction]; funext i; simp [cubicPoly]; norm_num

end CRN
