import Crn.Endotactic
import Crn.Sanity

/-!
# Sanity checks for `Crn.Endotactic`

Fully proved (no `sorry`).

1. A ⇌ B is endotactic and strongly endotactic (positive checks).
2. A → B is not endotactic (negative check).
3. Constant rate constants form a κ-variable rate function, and a κ-variable solution with
   constant `κ` is exactly a mass-action solution.
-/

namespace CRN

open ReactionNetwork

/-! ## 1. A ⇌ B is (strongly) endotactic -/

theorem reversibleAB_dot_vec_zero (w : Fin 2 → ℝ) :
    ∑ s, w s * reversibleAB.reactionVec 0 s = w 1 - w 0 := by
  simp [reversibleAB_reactionVec_zero, Fin.sum_univ_two]; ring

theorem reversibleAB_dot_vec_one (w : Fin 2 → ℝ) :
    ∑ s, w s * reversibleAB.reactionVec 1 s = w 0 - w 1 := by
  simp [reversibleAB_reactionVec_one, Fin.sum_univ_two]; ring

theorem reversibleAB_dot_src_zero (w : Fin 2 → ℝ) :
    ∑ s, w s * (reversibleAB.src 0 s : ℝ) = w 0 := by
  simp [reversibleAB, Fin.sum_univ_two]

theorem reversibleAB_dot_src_one (w : Fin 2 → ℝ) :
    ∑ s, w s * (reversibleAB.src 1 s : ℝ) = w 1 := by
  simp [reversibleAB, Fin.sum_univ_two]

theorem reversibleAB_isEndotactic : reversibleAB.IsEndotactic := by
  intro w r hne hmax
  obtain rfl | rfl : r = 0 ∨ r = 1 := by fin_cases r <;> simp
  · have h := hmax 1 (by rw [reversibleAB_dot_vec_one]; intro h; apply hne
                         rw [reversibleAB_dot_vec_zero]; linarith)
    simp only [reversibleAB_dot_src_zero, reversibleAB_dot_src_one] at h
    rw [reversibleAB_dot_vec_zero] at hne ⊢
    exact lt_of_le_of_ne (by linarith) hne
  · have h := hmax 0 (by rw [reversibleAB_dot_vec_zero]; intro h; apply hne
                         rw [reversibleAB_dot_vec_one]; linarith)
    simp only [reversibleAB_dot_src_zero, reversibleAB_dot_src_one] at h
    rw [reversibleAB_dot_vec_one] at hne ⊢
    exact lt_of_le_of_ne (by linarith) hne

theorem reversibleAB_isStronglyEndotactic : reversibleAB.IsStronglyEndotactic := by
  refine ⟨reversibleAB_isEndotactic, ?_⟩
  rintro w ⟨v, hv, hne⟩
  rw [reversibleAB_stoichSubspace, Submodule.mem_span_singleton] at hv
  obtain ⟨a, rfl⟩ := hv
  have hw : w 0 ≠ w 1 := by
    intro h; apply hne
    simp [Fin.sum_univ_two, h]
  rcases lt_or_gt_of_ne hw with h | h
  · refine ⟨1, by rw [reversibleAB_dot_vec_one]; linarith, fun r' => ?_⟩
    obtain rfl | rfl : r' = 0 ∨ r' = 1 := by fin_cases r' <;> simp
    · rw [reversibleAB_dot_src_zero, reversibleAB_dot_src_one]; linarith
    · exact le_refl _
  · refine ⟨0, by rw [reversibleAB_dot_vec_zero]; linarith, fun r' => ?_⟩
    obtain rfl | rfl : r' = 0 ∨ r' = 1 := by fin_cases r' <;> simp
    · exact le_refl _
    · rw [reversibleAB_dot_src_zero, reversibleAB_dot_src_one]; linarith

/-! ## 2. A → B is not endotactic -/

theorem oneWayAB_not_isEndotactic : ¬ oneWayAB.IsEndotactic := by
  intro h
  have key : ∑ s, (![0, 1] : Fin 2 → ℝ) s * oneWayAB.reactionVec 0 s = 1 := by
    simp [oneWayAB, reactionVec, Fin.sum_univ_two]
  have := h ![0, 1] 0 (by rw [key]; norm_num) (fun r' _ => by fin_cases r'; exact le_refl _)
  rw [key] at this
  norm_num at this

/-! ## 3. Constant rate constants -/

theorem isKappaVariable_one {R : Type*} [Fintype R] :
    IsKappaVariable (fun _ : ℝ => (1 : R → ℝ)) :=
  ⟨differentiable_const _, 1 / 2, by norm_num, by norm_num,
    fun _ _ => ⟨by norm_num, by norm_num⟩⟩

theorem isKappaSolution_const_iff {S R : Type*} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ) (x : ℝ → S → ℝ) :
    N.IsKappaSolution (fun _ => k) x ↔ N.IsSolution k x :=
  Iff.rfl

end CRN
