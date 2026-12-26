/-
Formalization of B. Joshi and A. Shiu, "Which small reaction networks are
multistationary?" (2017), Theorem 5.1. The theorem is theirs.

The Lean proof was written by Claude (Anthropic), working with jegreaser.
-/
import Crn.Problems.TwoReactionMultistationarity

open Finset CRN CRN.ReactionNetwork

namespace TwoRxn

/-- The push: if `b < a` and `y < z`, raising `b` to `a` raises `x^z / x^y`. -/
lemma push {a b : ℝ} (hb : 0 < b) (hab : b < a) {y z : ℕ} (h : y < z) :
    a ^ y * b ^ z < a ^ z * b ^ y := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt h
  have ha : 0 < a := hb.trans hab
  have h1 : b ^ (d + 1) < a ^ (d + 1) := pow_lt_pow_left₀ hab hb.le (by omega)
  have h2 : 0 < a ^ y * b ^ y := by positivity
  calc a ^ y * b ^ (y + d + 1) = a ^ y * b ^ y * b ^ (d + 1) := by ring
    _ < a ^ y * b ^ y * a ^ (d + 1) := mul_lt_mul_of_pos_left h1 h2
    _ = a ^ (y + d + 1) * b ^ y := by ring

/-- Positive sign of `β` pushes the ratio up. -/
lemma push_pos {a b V : ℝ} {y z : ℕ} (hb : 0 < b) (ha : 0 < a)
    (hV : 0 < (a - b) * V) (hβ : 0 < V * ((z : ℝ) - y)) :
    a ^ y * b ^ z < a ^ z * b ^ y := by
  rcases lt_trichotomy V 0 with h | h | h
  · have hab : a < b := by nlinarith
    have hyz : (z : ℝ) < y := by nlinarith
    have := push ha hab (Nat.cast_lt.mp hyz)
    linarith [mul_comm (a ^ y) (b ^ z), mul_comm (a ^ z) (b ^ y)]
  · simp [h] at hβ
  · have hab : b < a := by nlinarith
    have hyz : (y : ℝ) < z := by nlinarith
    exact push hb hab (Nat.cast_lt.mp hyz)

/-- Every number above 1 has a `d`-th root above 1. -/
lemma root {X : ℝ} (hX : 1 < X) {d : ℕ} (hd : d ≠ 0) : ∃ r : ℝ, 1 < r ∧ r ^ d = X := by
  have hc : ContinuousOn (fun r : ℝ => r ^ d) (Set.Icc 1 X) := (continuous_pow d).continuousOn
  have hm : X ∈ Set.Icc ((1 : ℝ) ^ d) (X ^ d) := by
    refine ⟨by simpa using hX.le, le_self_pow₀ hX.le hd⟩
  obtain ⟨r, hr, hrX⟩ := intermediate_value_Icc hX.le hc hm
  refine ⟨r, lt_of_le_of_ne hr.1 ?_, hrX⟩
  rintro rfl
  simp at hrX
  exact hX.ne hrX

/-- Tuning when the species goes up: take `b = V / (r - 1)`, so `(b + V) / b = r`. -/
lemma tune_up {V X : ℝ} (hV : 0 < V) (hX : 1 < X) {y z : ℕ} (h : y < z) :
    ∃ b : ℝ, 0 < b ∧ (b + V) ^ z * b ^ y = X * ((b + V) ^ y * b ^ z) := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt h
  obtain ⟨r, hr, hrX⟩ := root hX (Nat.succ_ne_zero d)
  have hr' : 0 < r - 1 := by linarith
  refine ⟨V / (r - 1), by positivity, ?_⟩
  have e : V / (r - 1) + V = r * (V / (r - 1)) := by field_simp; ring
  rw [e, ← hrX, Nat.succ_eq_add_one]
  ring

/-- Tuning: a species with positive `β` can multiply the ratio by any `X > 1`. -/
lemma tune {V X : ℝ} (hX : 1 < X) {y z : ℕ} (hβ : 0 < V * ((z : ℝ) - y)) :
    ∃ b : ℝ, 0 < b ∧ 0 < b + V ∧ (b + V) ^ z * b ^ y = X * ((b + V) ^ y * b ^ z) := by
  rcases lt_trichotomy V 0 with h | h | h
  · have hyz : (z : ℝ) < y := by nlinarith
    obtain ⟨b, hb, e⟩ := tune_up (neg_pos.mpr h) hX (Nat.cast_lt.mp hyz)
    refine ⟨b + -V, by linarith, by linarith, ?_⟩
    have : b + -V + V = b := by ring
    rw [this, mul_comm, e]; ring
  · simp [h] at hβ
  · have hyz : (y : ℝ) < z := by nlinarith
    obtain ⟨b, hb, e⟩ := tune_up h hX (Nat.cast_lt.mp hyz)
    exact ⟨b, hb, by linarith, e⟩

variable {S : Type*} [Fintype S]

lemma monomial_pos {x : S → ℝ} (hx : IsPos x) (y : S → ℕ) : 0 < monomial x y :=
  prod_pos fun s _ => pow_pos (hx s) _

/-- Direction 1, core: equal ratios at two points along `v` force `β` zero or mixed. -/
lemma sign_of_eq {c c' v : S → ℝ} {y z : S → ℕ} (hc : IsPos c) (hc' : IsPos c')
    {t : ℝ} (ht : 0 < t) (hcc : ∀ s, c' s - c s = t * v s)
    (h : monomial c' z * monomial c y = monomial c' y * monomial c z) :
    (∀ s, v s * ((z s : ℝ) - y s) = 0) ∨
      ((∃ s, 0 < v s * ((z s : ℝ) - y s)) ∧ ∃ s, v s * ((z s : ℝ) - y s) < 0) := by
  have up : ∀ s, 0 < v s * ((z s : ℝ) - y s) →
      c' s ^ y s * c s ^ z s < c' s ^ z s * c s ^ y s := fun s hs => by
    refine push_pos (hc s) (hc' s) ?_ hs
    have : v s ≠ 0 := by rintro h0; simp [h0] at hs
    rw [hcc, mul_assoc]; have := mul_self_pos.mpr this; positivity
  have down : ∀ s, v s * ((z s : ℝ) - y s) < 0 →
      c' s ^ z s * c s ^ y s < c' s ^ y s * c s ^ z s := fun s hs => by
    refine push_pos (hc s) (hc' s) (V := v s) ?_ (by linarith)
    have : v s ≠ 0 := by rintro h0; simp [h0] at hs
    rw [hcc, mul_assoc]; have := mul_self_pos.mpr this; positivity
  have flat : ∀ s, v s * ((z s : ℝ) - y s) = 0 →
      c' s ^ z s * c s ^ y s = c' s ^ y s * c s ^ z s := fun s hs => by
    rcases mul_eq_zero.mp hs with h0 | h0
    · have : c' s = c s := by have := hcc s; rw [h0] at this; linarith
      rw [this]; ring
    · have : z s = y s := by exact_mod_cast sub_eq_zero.mp h0
      rw [this]
  simp only [monomial, ← prod_mul_distrib] at h
  by_contra hcon
  push Not at hcon
  obtain ⟨⟨s₀, hs₀⟩, hmix⟩ := hcon
  rcases lt_or_gt_of_ne hs₀ with hneg | hpos
  · have hall : ∀ s, v s * ((z s : ℝ) - y s) ≤ 0 := fun s => by
      by_contra hs; push Not at hs
      exact absurd (hmix ⟨s, hs⟩ s₀) (not_le.mpr hneg)
    refine h.not_lt (prod_lt_prod₀ (fun s _ => ?_) (fun s _ => ?_) ⟨s₀, mem_univ _, down s₀ hneg⟩)
    · have := hc s; have := hc' s; positivity
    · rcases (hall s).lt_or_eq with h' | h'
      · exact (down s h').le
      · exact (flat s h').le
  · have hall := hmix ⟨s₀, hpos⟩
    refine h.not_gt (prod_lt_prod₀ (fun s _ => ?_) (fun s _ => ?_) ⟨s₀, mem_univ _, up s₀ hpos⟩)
    · have := hc s; have := hc' s; positivity
    · rcases (hall s).lt_or_eq with h' | h'
      · exact (up s h').le
      · exact (flat s h'.symm).ge

/-- Direction 2, core: if `β` is zero or mixed, some `c` and `c + v` have equal ratios. -/
lemma exists_pair (v : S → ℝ) (y z : S → ℕ)
    (h : (∀ s, v s * ((z s : ℝ) - y s) = 0) ∨
      ((∃ s, 0 < v s * ((z s : ℝ) - y s)) ∧ ∃ s, v s * ((z s : ℝ) - y s) < 0)) :
    ∃ c : S → ℝ, IsPos c ∧ IsPos (c + v) ∧
      monomial (c + v) z * monomial c y = monomial (c + v) y * monomial c z := by
  classical
  have base : ∀ s, 0 < 1 + |v s| ∧ 0 < 1 + |v s| + v s := fun s =>
    ⟨by positivity, by linarith [neg_abs_le (v s)]⟩
  rcases h with h | ⟨⟨p, hp⟩, q, hq⟩
  · refine ⟨fun s => 1 + |v s|, fun s => (base s).1, fun s => (base s).2, ?_⟩
    simp only [monomial, ← prod_mul_distrib]
    refine prod_congr rfl fun s _ => ?_
    rcases mul_eq_zero.mp (h s) with h0 | h0
    · simp [h0]
    · have : z s = y s := by exact_mod_cast sub_eq_zero.mp h0
      rw [this]
  · have hpq : p ≠ q := by rintro rfl; linarith
    let F : S → ℝ → ℝ := fun s b => (b + v s) ^ z s * b ^ y s
    let G : S → ℝ → ℝ := fun s b => (b + v s) ^ y s * b ^ z s
    let rest := (univ.erase p).erase q
    let P := ∏ s ∈ rest, F s (1 + |v s|)
    let Q := ∏ s ∈ rest, G s (1 + |v s|)
    have hP : 0 < P := prod_pos fun s _ => mul_pos (pow_pos (base s).2 _) (pow_pos (base s).1 _)
    have hQ : 0 < Q := prod_pos fun s _ => mul_pos (pow_pos (base s).2 _) (pow_pos (base s).1 _)
    obtain ⟨bp, hbp, hbp', ep⟩ := tune (X := 1 + Q / P) (by have := div_pos hQ hP; linarith) hp
    obtain ⟨bq, hbq, hbq', eq⟩ := tune (V := v q) (y := z q) (z := y q) (X := 1 + P / Q)
      (by have := div_pos hP hQ; linarith) (by linarith)
    let c : S → ℝ := fun s => if s = p then bp else if s = q then bq else 1 + |v s|
    have cp : c p = bp := by simp [c]
    have cq : c q = bq := by simp [c, hpq.symm]
    have cr : ∀ s ∈ rest, c s = 1 + |v s| := fun s hs => by
      simp only [rest, mem_erase] at hs
      simp [c, hs.1, hs.2.1]
    have split : ∀ f : S → ℝ, ∏ s, f s = f p * (f q * ∏ s ∈ rest, f s) := fun f => by
      rw [mul_prod_erase _ _ (by simp [hpq.symm]), mul_prod_erase _ _ (mem_univ p)]
    refine ⟨c, fun s => ?_, fun s => ?_, ?_⟩
    · by_cases h1 : s = p
      · subst h1; rw [cp]; exact hbp
      · by_cases h2 : s = q
        · subst h2; rw [cq]; exact hbq
        · simp only [c, h1, h2, ite_false]; exact (base s).1
    · by_cases h1 : s = p
      · subst h1; rw [Pi.add_apply, cp]; exact hbp'
      · by_cases h2 : s = q
        · subst h2; rw [Pi.add_apply, cq]; exact hbq'
        · simp only [Pi.add_apply, c, h1, h2, ite_false]; exact (base s).2
    · simp only [monomial, ← prod_mul_distrib, Pi.add_apply]
      have eF : ∏ s, F s (c s) = F p bp * (F q bq * P) := by
        rw [split, cp, cq, prod_congr rfl fun s hs => by rw [cr s hs]]
      have eG : ∏ s, G s (c s) = G p bp * (G q bq * Q) := by
        rw [split, cp, cq, prod_congr rfl fun s hs => by rw [cr s hs]]
      change ∏ s, F s (c s) = ∏ s, G s (c s)
      have ep' : F p bp = (1 + Q / P) * G p bp := ep
      have eq' : G q bq = (1 + P / Q) * F q bq := eq
      rw [eF, eG, ep', eq']
      field_simp
      ring

end TwoRxn

open TwoRxn in
theorem solution : Crn.Problems.TwoReactionMultistationarity := by
  intro S _ N hne
  have hv0 : ∃ s, N.reactionVec 0 s ≠ 0 := by
    by_contra hcon
    push Not at hcon
    refine hne 0 (funext fun s => ?_)
    have := hcon s
    simp only [reactionVec] at this
    exact_mod_cast (sub_eq_zero.mp this).symm
  constructor
  · rintro ⟨k, hk, c₁, c₂, hcne, ⟨hc₁, h₁⟩, ⟨hc₂, h₂⟩, hS⟩
    obtain ⟨s₀, hs₀⟩ := hv0
    have e : ∀ c, N.massAction k c = 0 → ∀ s,
        k 0 * monomial c (N.src 0) * N.reactionVec 0 s +
          k 1 * monomial c (N.src 1) * N.reactionVec 1 s = 0 := fun c hc s => by
      have := congrFun hc s
      simpa [massAction, Fin.sum_univ_two] using this
    have A₁ := mul_pos (hk 0) (monomial_pos hc₁ (N.src 0))
    have B₁ := mul_pos (hk 1) (monomial_pos hc₁ (N.src 1))
    set l := k 1 * monomial c₁ (N.src 1) / (k 0 * monomial c₁ (N.src 0)) with hl
    have lpos : 0 < l := div_pos B₁ A₁
    have hopp : ∀ s, N.reactionVec 0 s = -l * N.reactionVec 1 s := fun s => by
      have := e c₁ h₁ s
      have hA := A₁.ne'
      rw [hl, neg_mul, div_mul_eq_mul_div, ← neg_div, eq_div_iff hA]
      linarith
    refine ⟨⟨l, lpos, funext fun s => by simpa using hopp s⟩, ?_⟩
    have ratio : monomial c₂ (N.src 1) * monomial c₁ (N.src 0) =
        monomial c₂ (N.src 0) * monomial c₁ (N.src 1) := by
      have a := e c₁ h₁ s₀
      have b := e c₂ h₂ s₀
      have hk' : k 0 * k 1 * N.reactionVec 0 s₀ ≠ 0 :=
        mul_ne_zero (mul_pos (hk 0) (hk 1)).ne' hs₀
      apply mul_left_cancel₀ hk'
      linear_combination (k 1 * monomial c₂ (N.src 1)) * a - (k 1 * monomial c₁ (N.src 1)) * b
    obtain ⟨t, ht⟩ : ∃ t : ℝ, ∀ s, c₁ s - c₂ s = t * N.reactionVec 0 s := by
      obtain ⟨a, ha⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hS
      refine ⟨a 0 - a 1 / l, fun s => ?_⟩
      have := congrFun ha s
      simp only [Fin.sum_univ_two, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.sub_apply] at this
      rw [← this, hopp s]; field_simp; ring
    rcases lt_trichotomy t 0 with h | h | h
    · exact sign_of_eq hc₁ hc₂ (neg_pos.mpr h) (fun s => by linarith [ht s]) ratio
    · exact absurd (funext fun s => by have := ht s; rw [h] at this; linarith) hcne
    · exact sign_of_eq hc₂ hc₁ h ht (by linarith)
  · rintro ⟨⟨l, hl, hopp⟩, hβ⟩
    obtain ⟨c, hc, hc', hr⟩ := exists_pair (N.reactionVec 0) (N.src 0) (N.src 1) hβ
    have m₁ := monomial_pos hc (N.src 1)
    have m₀ := monomial_pos hc (N.src 0)
    have hopp' : ∀ s, N.reactionVec 0 s = -l * N.reactionVec 1 s := fun s => by
      simpa using congrFun hopp s
    refine ⟨![1, l * monomial c (N.src 0) / monomial c (N.src 1)], ?_, c + N.reactionVec 0, c,
      ?_, ⟨hc', ?_⟩, ⟨hc, ?_⟩, ?_⟩
    · intro r; fin_cases r
      · simp
      · simpa using div_pos (mul_pos hl m₀) m₁
    · obtain ⟨s, hs⟩ := hv0
      intro h; exact hs (by simpa using congrFun h s)
    · funext s
      simp only [massAction, Fin.sum_univ_two, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
        Matrix.cons_val_zero, Matrix.cons_val_one, Pi.zero_apply]
      rw [hopp' s]; field_simp
      linear_combination (l * N.reactionVec 1 s) * hr
    · funext s
      simp only [massAction, Fin.sum_univ_two, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
        Matrix.cons_val_zero, Matrix.cons_val_one, Pi.zero_apply]
      rw [hopp' s]; field_simp; ring
    · rw [add_sub_cancel_left]
      exact Submodule.subset_span ⟨0, rfl⟩
