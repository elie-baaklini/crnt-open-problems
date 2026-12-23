import Crn.StochasticDynamics

/-!
# Sanity checks for `Crn.StochasticDynamics`

Fully proved (no `sorry`).

1. The generator kills constant functions.
2. A network with no reactions is not explosive and is positive recurrent: every state is
   its own closed class, with the point mass as stationary distribution.
3. The autocatalytic reaction `2X → 3X` with rate constant `2` is explosive (positive check:
   the definition is not vacuous). Its jump rate from `n` molecules is `2n(n − 1)`, whose
   reciprocals are summable.
-/

open Filter Topology

namespace CRN

open ReactionNetwork

/-! ## 1. Constants -/

theorem generator_const {S R : Type*} [Fintype S] [Fintype R] (N : ReactionNetwork S R)
    (k : R → ℝ) (c : ℝ) (n : S → ℕ) : N.generator k (fun _ => c) n = 0 := by
  simp [generator]

/-! ## 2. No reactions -/

/-- The network on one species with no reactions. -/
def noReactions : ReactionNetwork (Fin 1) Empty where
  src := fun r => r.elim
  tgt := fun r => r.elim

theorem noReactions_generator (k : Empty → ℝ) (f : (Fin 1 → ℕ) → ℝ) (n : Fin 1 → ℕ) :
    noReactions.generator k f n = 0 := by
  simp [generator]

theorem noReactions_not_isStochExplosive (k : Empty → ℝ) :
    ¬ noReactions.IsStochExplosive k := by
  rintro ⟨u, -, hu, hgen⟩
  apply hu
  funext n
  rw [← hgen n, noReactions_generator]
  rfl

theorem noReactions_accessible_iff (n m : Fin 1 → ℕ) :
    noReactions.Accessible n m ↔ m = n := by
  constructor
  · intro h
    induction h with
    | refl => rfl
    | tail _ hstep _ => obtain ⟨r, _⟩ := hstep; exact r.elim
  · rintro rfl; exact Relation.ReflTransGen.refl

theorem noReactions_isIrreducibleComponent_iff (Γ : Set (Fin 1 → ℕ)) :
    noReactions.IsIrreducibleComponent Γ ↔ ∃ n, Γ = {n} := by
  constructor
  · rintro ⟨⟨n, hn⟩, h⟩
    refine ⟨n, Set.ext fun m => ?_⟩
    rw [← h n hn m, noReactions_accessible_iff, Set.mem_singleton_iff]
  · rintro ⟨n, rfl⟩
    refine ⟨Set.singleton_nonempty n, fun a ha m => ?_⟩
    rw [Set.mem_singleton_iff] at ha
    rw [noReactions_accessible_iff, Set.mem_singleton_iff, ha]

theorem noReactions_isPositiveRecurrent (k : Empty → ℝ) :
    noReactions.IsPositiveRecurrent k := by
  refine ⟨noReactions_not_isStochExplosive k, fun n => ⟨{n}, ?_, rfl⟩, fun Γ hΓ => ?_⟩
  · exact (noReactions_isIrreducibleComponent_iff _).mpr ⟨n, rfl⟩
  · obtain ⟨n, rfl⟩ := (noReactions_isIrreducibleComponent_iff Γ).mp hΓ
    classical
    refine ⟨Pi.single n 1, fun m hm => ?_, fun m hm => ?_, ?_, fun m => ?_⟩
    · rw [Set.mem_singleton_iff] at hm; subst hm; simp
    · rw [Set.mem_singleton_iff] at hm; simp [hm]
    · exact hasSum_pi_single n 1
    · simp [MasterBalanceAt, propensity]

/-! ## 3. `2X → 3X` is explosive -/

/-- The reaction `2X → 3X`. -/
def autocatalytic : ReactionNetwork (Fin 1) (Fin 1) where
  src := fun _ _ => 2
  tgt := fun _ _ => 3

/-- `p 2 = 1` and `p (m + 3) = p (m + 2) (1 + 1 / (2 (m + 2)(m + 1)))`; `p 0 = p 1 = 0`. -/
noncomputable def explosionWeight : ℕ → ℝ
  | 0 => 0
  | 1 => 0
  | 2 => 1
  | m + 3 => explosionWeight (m + 2) * (1 + 1 / (2 * (((m : ℝ) + 2) * ((m : ℝ) + 1))))

theorem explosionWeight_bounds (m : ℕ) :
    0 ≤ explosionWeight (m + 2) ∧ explosionWeight (m + 2) ≤ 2 - 1 / ((m : ℝ) + 1) := by
  induction m with
  | zero => norm_num [explosionWeight]
  | succ m ih =>
    obtain ⟨h0, h1⟩ := ih
    have hm : (0 : ℝ) < (m : ℝ) + 1 := by positivity
    have hc : (0 : ℝ) ≤ 1 / (2 * (((m : ℝ) + 2) * ((m : ℝ) + 1))) := by positivity
    rw [show m + 1 + 2 = m + 3 by ring, explosionWeight]
    refine ⟨by positivity, ?_⟩
    calc explosionWeight (m + 2) * (1 + 1 / (2 * (((m : ℝ) + 2) * ((m : ℝ) + 1))))
        ≤ (2 - 1 / ((m : ℝ) + 1)) * (1 + 1 / (2 * (((m : ℝ) + 2) * ((m : ℝ) + 1)))) := by
          gcongr
      _ ≤ 2 - 1 / (((m + 1 : ℕ) : ℝ) + 1) := by
          push_cast
          have e : (2 - 1 / ((m : ℝ) + 1 + 1)) -
              (2 - 1 / ((m : ℝ) + 1)) * (1 + 1 / (2 * (((m : ℝ) + 2) * ((m : ℝ) + 1)))) =
              1 / (2 * ((m : ℝ) + 1) ^ 2 * ((m : ℝ) + 2)) := by
            field_simp
            ring
          have : (0 : ℝ) ≤ 1 / (2 * ((m : ℝ) + 1) ^ 2 * ((m : ℝ) + 2)) := by positivity
          linarith

theorem explosionWeight_nonneg (n : ℕ) : 0 ≤ explosionWeight n := by
  rcases n with _ | _ | m
  · simp [explosionWeight]
  · simp [explosionWeight]
  · exact (explosionWeight_bounds m).1

theorem explosionWeight_le_two (n : ℕ) : explosionWeight n ≤ 2 := by
  rcases n with _ | _ | m
  · norm_num [explosionWeight]
  · norm_num [explosionWeight]
  · have := (explosionWeight_bounds m).2
    have : (0 : ℝ) ≤ 1 / ((m : ℝ) + 1) := by positivity
    linarith

theorem autocatalytic_generator (f : (Fin 1 → ℕ) → ℝ) (n : Fin 1 → ℕ) :
    autocatalytic.generator (fun _ => 2) f n =
      2 * ((n 0).descFactorial 2 : ℝ) * (f (n - (fun _ => 2) + fun _ => 3) - f n) := by
  simp only [generator, propensity, autocatalytic, Fin.sum_univ_one, Fin.prod_univ_one]

theorem autocatalytic_isStochExplosive : autocatalytic.IsStochExplosive (fun _ => 2) := by
  refine ⟨fun n => explosionWeight (n 0) / 2, fun n => ⟨?_, ?_⟩, ?_, fun n => ?_⟩
  · have := explosionWeight_nonneg (n 0); positivity
  · have := explosionWeight_le_two (n 0); linarith
  · intro h
    have := congrFun h (fun _ => 2)
    norm_num [explosionWeight] at this
  · rw [autocatalytic_generator]
    have hs : (n - (fun _ => 2) + (fun _ => 3) : Fin 1 → ℕ) 0 = n 0 - 2 + 3 := rfl
    simp only [hs]
    rcases hn : n 0 with _ | _ | m
    · simp [explosionWeight]
    · simp [explosionWeight]
    · rw [show m + 1 + 1 - 2 + 3 = m + 3 by omega, explosionWeight,
        show m + 1 + 1 = m + 2 by omega]
      simp only [Nat.descFactorial_succ, Nat.descFactorial_zero]
      push_cast
      field_simp
      ring

end CRN
