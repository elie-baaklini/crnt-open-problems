import Crn.Stochastic
import Crn.Sanity

/-!
# Sanity checks for `Crn.Stochastic`

Fully proved (no `sorry`).

1. Propensities: `A → B` at state `(3, 0)` has propensity `3k`; a reaction whose source does
   not fit has propensity `0`.
2. For A ⇌ B with rates `1`, the product of Poissons with means `(1, 1)` satisfies the
   stationary master equation at every state. (A single instance of the
   Anderson–Craciun–Kurtz theorem, checking that the definitions fit together.)
3. Accessibility: `(1, 0)` reaches `(0, 1)` in A ⇌ B.
-/

namespace CRN

open ReactionNetwork

/-! ## 1. Propensities -/

theorem reversibleAB_propensity_zero (k : Fin 2 → ℝ) (a b : ℕ) :
    reversibleAB.propensity k 0 ![a, b] = k 0 * a := by
  simp [propensity, reversibleAB, Fin.prod_univ_two, Pi.single_apply]

theorem reversibleAB_propensity_three :
    reversibleAB.propensity (fun _ => 2) 0 ![3, 0] = 6 := by
  rw [reversibleAB_propensity_zero]; norm_num

theorem reversibleAB_propensity_one (k : Fin 2 → ℝ) (a b : ℕ) :
    reversibleAB.propensity k 1 ![a, b] = k 1 * b := by
  simp [propensity, reversibleAB, Fin.prod_univ_two, Pi.single_apply]

theorem reversibleAB_propensity_eq_zero_of_empty (k : Fin 2 → ℝ) :
    reversibleAB.propensity k 1 ![5, 0] = 0 := by
  rw [reversibleAB_propensity_one]; simp

/-! ## 2. Product-form stationary distribution for A ⇌ B -/

theorem productPoisson_one (n : Fin 2 → ℕ) :
    productPoisson (fun _ : Fin 2 => (1 : ℝ)) n = 1 / ((n 0).factorial * (n 1).factorial) := by
  simp [productPoisson, Fin.prod_univ_two]

theorem vec_eta (n : Fin 2 → ℕ) : n = ![n 0, n 1] := by
  ext i; fin_cases i <;> rfl

theorem reversibleAB_masterBalance (n : Fin 2 → ℕ) :
    reversibleAB.MasterBalanceAt 1 (productPoisson (fun _ => 1)) n := by
  rw [MasterBalanceAt, Fin.sum_univ_two, Fin.sum_univ_two]
  obtain ⟨a, b, rfl⟩ : ∃ a b, n = ![a, b] := ⟨n 0, n 1, vec_eta n⟩
  rw [reversibleAB_propensity_zero, reversibleAB_propensity_one]
  have t0 : reversibleAB.tgt 0 = ![0, 1] := by ext i; fin_cases i <;> simp [reversibleAB]
  have t1 : reversibleAB.tgt 1 = ![1, 0] := by ext i; fin_cases i <;> simp [reversibleAB]
  have s0 : reversibleAB.src 0 = ![1, 0] := by ext i; fin_cases i <;> simp [reversibleAB]
  have s1 : reversibleAB.src 1 = ![0, 1] := by ext i; fin_cases i <;> simp [reversibleAB]
  -- the two pre-image states
  have le0 : reversibleAB.tgt 0 ≤ ![a, b] ↔ 1 ≤ b := by
    simp [t0, Pi.le_def, Fin.forall_fin_two]
  have le1 : reversibleAB.tgt 1 ≤ ![a, b] ↔ 1 ≤ a := by
    simp [t1, Pi.le_def, Fin.forall_fin_two]
  have pre0 : ![a, b] - reversibleAB.tgt 0 + reversibleAB.src 0 = ![a + 1, b - 1] := by
    ext i; fin_cases i <;> simp [t0, s0]
  have pre1 : ![a, b] - reversibleAB.tgt 1 + reversibleAB.src 1 = ![a - 1, b + 1] := by
    ext i; fin_cases i <;> simp [t1, s1]
  rw [pre0, pre1, reversibleAB_propensity_zero, reversibleAB_propensity_one]
  simp only [productPoisson_one, Matrix.cons_val_zero, Matrix.cons_val_one, Pi.one_apply,
    one_mul]
  have fa := Nat.factorial_pos a
  have fb := Nat.factorial_pos b
  by_cases ha : 1 ≤ a <;> by_cases hb : 1 ≤ b <;> simp only [le0, le1, ha, hb, ite_true,
    ite_false]
  · obtain ⟨a, rfl⟩ : ∃ a', a = a' + 1 := ⟨a - 1, by omega⟩
    obtain ⟨b, rfl⟩ : ∃ b', b = b' + 1 := ⟨b - 1, by omega⟩
    simp only [Nat.add_sub_cancel, Nat.factorial_succ]
    push_cast
    field_simp
    ring
  · obtain rfl : b = 0 := by omega
    obtain ⟨a, rfl⟩ : ∃ a', a = a' + 1 := ⟨a - 1, by omega⟩
    simp only [Nat.add_sub_cancel, Nat.factorial_succ, Nat.factorial_zero, zero_add]
    push_cast
    field_simp
    ring
  · obtain rfl : a = 0 := by omega
    obtain ⟨b, rfl⟩ : ∃ b', b = b' + 1 := ⟨b - 1, by omega⟩
    simp only [Nat.add_sub_cancel, Nat.factorial_succ, Nat.factorial_zero, zero_add]
    push_cast
    field_simp
    ring
  · obtain rfl : a = 0 := by omega
    obtain rfl : b = 0 := by omega
    simp

/-! ## 3. Accessibility -/

theorem reversibleAB_accessible : reversibleAB.Accessible ![1, 0] ![0, 1] := by
  have s0 : reversibleAB.src 0 = ![1, 0] := by ext i; fin_cases i <;> simp [reversibleAB]
  have t0 : reversibleAB.tgt 0 = ![0, 1] := by ext i; fin_cases i <;> simp [reversibleAB]
  refine .single ⟨0, ?_, ?_⟩
  · rw [s0]
  · rw [s0, t0]; ext i; fin_cases i <;> rfl

end CRN
