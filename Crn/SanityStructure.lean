import Crn.Structure
import Crn.Sanity

/-!
# Sanity checks for `Crn.Structure`

Fully proved (no `sorry`). Mostly on the example `reversibleAB` (A ⇌ B) and the one-way
network `oneWayAB` (A → B) from `Crn/Sanity.lean`.
-/

open Filter Topology

namespace CRN

open ReactionNetwork

/-- The complex `A`. -/
abbrev cxA : Fin 2 → ℕ := Pi.single 0 1
/-- The complex `B`. -/
abbrev cxB : Fin 2 → ℕ := Pi.single 1 1

theorem cxA_ne_cxB : cxA ≠ cxB := by
  intro h; simpa using congrFun h 0

/-! ## Complexes, linkage classes and deficiency of A ⇌ B -/

theorem reversibleAB_complexes : reversibleAB.complexes = {cxA, cxB} := by
  ext y
  simp only [complexes, Set.mem_union, Set.mem_range, Set.mem_insert_iff,
    Set.mem_singleton_iff]
  constructor
  · rintro (⟨r, rfl⟩ | ⟨r, rfl⟩) <;> fin_cases r <;> simp [reversibleAB]
  · rintro (rfl | rfl)
    · exact Or.inl ⟨0, rfl⟩
    · exact Or.inl ⟨1, rfl⟩

theorem reversibleAB_numComplexes : reversibleAB.numComplexes = 2 := by
  rw [numComplexes, reversibleAB_complexes, Set.ncard_pair cxA_ne_cxB]

theorem reversibleAB_numLinkageClasses : reversibleAB.numLinkageClasses = 1 := by
  have hAB : Quotient.mk reversibleAB.linkageSetoid cxA =
      Quotient.mk reversibleAB.linkageSetoid cxB :=
    Quotient.sound (Relation.EqvGen.rel _ _ ⟨0, rfl, rfl⟩)
  rw [numLinkageClasses, linkageClasses, reversibleAB_complexes, Set.image_pair, hAB,
    Set.pair_eq_singleton, Set.ncard_singleton]

theorem reversibleAB_deficiency : reversibleAB.deficiency = 0 := by
  rw [deficiency, reversibleAB_numComplexes, reversibleAB_numLinkageClasses,
    reversibleAB_finrank_stoichSubspace]
  norm_num

/-! ## A deficiency-one example: `A → 2A`, `A → 0` (one species) -/

/-- `A → 2A` (reaction 0) and `A → 0` (reaction 1). -/
def birthDeath : ReactionNetwork (Fin 1) (Fin 2) where
  src := ![fun _ => 1, fun _ => 1]
  tgt := ![fun _ => 2, fun _ => 0]

theorem birthDeath_complexes :
    birthDeath.complexes = {fun _ => 1, fun _ => 2, fun _ => 0} := by
  ext y
  simp only [complexes, Set.mem_union, Set.mem_range, Set.mem_insert_iff,
    Set.mem_singleton_iff]
  constructor
  · rintro (⟨r, rfl⟩ | ⟨r, rfl⟩) <;> fin_cases r <;> simp [birthDeath]
  · rintro (rfl | rfl | rfl)
    · exact Or.inl ⟨0, rfl⟩
    · exact Or.inr ⟨0, rfl⟩
    · exact Or.inr ⟨1, rfl⟩

theorem birthDeath_numComplexes : birthDeath.numComplexes = 3 := by
  rw [numComplexes, birthDeath_complexes]
  have h12 : (fun _ => 1 : Fin 1 → ℕ) ≠ fun _ => 2 := fun h => by simpa using congrFun h 0
  have h10 : (fun _ => 1 : Fin 1 → ℕ) ≠ fun _ => 0 := fun h => by simpa using congrFun h 0
  have h20 : (fun _ => 2 : Fin 1 → ℕ) ≠ fun _ => 0 := fun h => by simpa using congrFun h 0
  rw [Set.ncard_insert_of_notMem (by simp [h12, h10]), Set.ncard_pair h20]

theorem birthDeath_numLinkageClasses : birthDeath.numLinkageClasses = 1 := by
  have h1 : Quotient.mk birthDeath.linkageSetoid (fun _ => 2) =
      Quotient.mk birthDeath.linkageSetoid (fun _ => 1) :=
    Quotient.sound (Relation.EqvGen.symm _ _ (Relation.EqvGen.rel _ _ ⟨0, rfl, rfl⟩))
  have h2 : Quotient.mk birthDeath.linkageSetoid (fun _ => 0) =
      Quotient.mk birthDeath.linkageSetoid (fun _ => 1) :=
    Quotient.sound (Relation.EqvGen.symm _ _ (Relation.EqvGen.rel _ _ ⟨1, rfl, rfl⟩))
  rw [numLinkageClasses, linkageClasses, birthDeath_complexes, Set.image_insert_eq,
    Set.image_pair, h1, h2]
  simp

theorem birthDeath_stoichSubspace : birthDeath.stoichSubspace = ⊤ := by
  rw [eq_top_iff]
  intro v _
  have hv : v = v 0 • birthDeath.reactionVec 0 := by
    ext i; fin_cases i; simp [reactionVec, birthDeath]; norm_num
  rw [hv]
  exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩)

theorem birthDeath_deficiency : birthDeath.deficiency = 1 := by
  rw [deficiency, birthDeath_numComplexes, birthDeath_numLinkageClasses,
    birthDeath_stoichSubspace, finrank_top, Module.finrank_fin_fun]
  norm_num

/-! ## Reversibility, detailed balance, formal balance -/

theorem reversibleAB_isReversible : reversibleAB.IsReversible := by
  intro r; fin_cases r
  · exact ⟨1, rfl, rfl⟩
  · exact ⟨0, rfl, rfl⟩

theorem oneWayAB_not_isReversible : ¬ oneWayAB.IsReversible := by
  intro h
  obtain ⟨r, hr, -⟩ := h 0
  fin_cases r
  simpa [oneWayAB] using congrFun hr 0

theorem reversibleAB_isDetailedBalanced : reversibleAB.IsDetailedBalanced 1 cAB := by
  intro y y'
  simp only [Fin.sum_univ_two, monomial_cAB, Pi.one_apply, mul_one]
  simp only [reversibleAB, Fin.isValue, Matrix.cons_val_zero, Matrix.cons_val_one]
  by_cases h1 : cxA = y <;> by_cases h2 : cxB = y' <;> by_cases h3 : cxA = y' <;>
    by_cases h4 : cxB = y <;> simp_all [eq_comm]

theorem reversibleAB_isFormallyBalanced : reversibleAB.IsFormallyBalanced 1 := by
  intro n w w' _ _
  simp

/-! ## Terminal and non-terminal complexes of A → B -/

theorem oneWayAB_isTerminal_B : oneWayAB.IsTerminal cxB := by
  intro z hz
  rcases Relation.ReflTransGen.cases_head hz with rfl | ⟨c, ⟨r, hsrc, _⟩, _⟩
  · exact .refl
  · fin_cases r
    exact absurd (congrFun hsrc 0) (by simp [oneWayAB])

theorem oneWayAB_isNonterminal_A : oneWayAB.IsNonterminalComplex cxA := by
  refine ⟨Or.inl ⟨0, rfl⟩, fun h => ?_⟩
  have hBA := h cxB (.single ⟨0, rfl, rfl⟩)
  exact oneWayAB_not_isWeaklyReversible (fun r => by fin_cases r; exact hBA)

/-! ## Siphons and conservation laws -/

theorem reversibleAB_isSiphon_univ : reversibleAB.IsSiphon Set.univ := by
  refine ⟨Set.univ_nonempty, fun r _ => ?_⟩
  fin_cases r
  · exact ⟨0, trivial, by simp [reversibleAB]⟩
  · exact ⟨1, trivial, by simp [reversibleAB]⟩

/-- `{A}` is not a siphon of A ⇌ B: `B → A` produces `A` without consuming it. -/
theorem reversibleAB_not_isSiphon_A : ¬ reversibleAB.IsSiphon {0} := by
  rintro ⟨-, h⟩
  obtain ⟨s, hs, hpos⟩ := h 1 ⟨0, rfl, by simp [reversibleAB]⟩
  rw [Set.mem_singleton_iff] at hs
  subst hs
  simp [reversibleAB] at hpos

theorem reversibleAB_isConservative : reversibleAB.IsConservative := by
  refine ⟨fun _ => 1, fun _ => one_pos, fun v hv => ?_⟩
  rw [reversibleAB_stoichSubspace, Submodule.mem_span_singleton] at hv
  obtain ⟨a, rfl⟩ := hv
  simp [Fin.sum_univ_two]

theorem reversibleAB_isAtMostBimolecular : reversibleAB.IsAtMostBimolecular := by
  intro r; fin_cases r <;> simp [reversibleAB]

/-! ## Concordance -/

/-- A ⇌ B is concordant. -/
theorem reversibleAB_isConcordant : reversibleAB.IsConcordant := by
  rintro ⟨α, σ, hα, hσ, hσ0, h1, h2⟩
  rw [reversibleAB_stoichSubspace, Submodule.mem_span_singleton] at hσ
  obtain ⟨b, rfl⟩ := hσ
  have hb : b ≠ 0 := by rintro rfl; simp at hσ0
  rw [Fin.sum_univ_two, reversibleAB_reactionVec_zero, reversibleAB_reactionVec_one] at hα
  have hα01 : α 0 = α 1 := by
    have := congrFun hα 0
    simp at this
    linarith
  -- the support of each source complex is a single species
  have supp0 : ∀ s, 0 < reversibleAB.src 0 s → s = 0 := by
    intro s hs; fin_cases s
    · rfl
    · simp [reversibleAB] at hs
  have supp1 : ∀ s, 0 < reversibleAB.src 1 s → s = 1 := by
    intro s hs; fin_cases s
    · simp [reversibleAB] at hs
    · rfl
  by_cases ha : α 0 = 0
  · rcases h2 0 ha with h | ⟨s, s', hs, hs', hne, hsg⟩
    · exact hb (by simpa using h 0 (by simp [reversibleAB]))
    · obtain rfl := supp0 s hs
      obtain rfl := supp0 s' hs'
      have key : ∀ t : SignType, t = -t → t = 0 := by decide
      exact hne (sign_eq_zero_iff.mp (key _ hsg))
  · obtain ⟨s, hs, hsg⟩ := h1 0 ha
    obtain ⟨t, ht, htg⟩ := h1 1 (hα01 ▸ ha)
    obtain rfl := supp0 s hs
    obtain rfl := supp1 t ht
    rw [← hα01, ← hsg] at htg
    have e0 : (b • ![(-1 : ℝ), 1]) 0 = -b := by simp
    have e1 : (b • ![(-1 : ℝ), 1]) 1 = b := by simp
    rw [e0, e1, Left.sign_neg] at htg
    have key : ∀ t : SignType, t = -t → t = 0 := by decide
    exact hb (sign_eq_zero_iff.mp (key _ htg))

end CRN
