import Crn.ReactionNetworks

/-!
# Sanity checks for the definitions in `Crn.ReactionNetworks`

If a definition is wrong, every problem statement built on it is meaningless.
These are small, fully proved facts (no `sorry`) that the definitions should satisfy.

1. `monomial x 0 = 1`.
2. The mass-action vector field always lies in the stoichiometric subspace.
3. `reversibleAB` (A ⇌ B) is weakly reversible.
4. Its stoichiometric subspace has dimension 1.
5. With all rates `1`, `c = ![1, 1]` is a positive complex-balanced equilibrium,
   so the hypotheses of `Crn.Problems.GlobalAttractorConjecture` can be satisfied. We go further and
   show that *all* its hypotheses hold at once, for the constant trajectory `x t = c`.
6. Negative check: the one-way network A → B is *not* weakly reversible.
-/

open Filter Topology

namespace CRN

open ReactionNetwork

variable {S R : Type*} [Fintype S] [Fintype R]

/-! ## 1. The empty monomial is `1` -/

theorem monomial_zero (x : S → ℝ) : monomial x 0 = 1 := by
  simp [monomial]

/-! ## 2. The vector field is tangent to the stoichiometric subspace -/

theorem massAction_mem_stoichSubspace (N : ReactionNetwork S R) (k : R → ℝ) (x : S → ℝ) :
    N.massAction k x ∈ N.stoichSubspace :=
  Submodule.sum_mem _ fun r _ =>
    Submodule.smul_mem _ _ (Submodule.subset_span ⟨r, rfl⟩)

/-! ## 3. A ⇌ B is weakly reversible -/

theorem reversibleAB_isWeaklyReversible : reversibleAB.IsWeaklyReversible := by
  intro r
  fin_cases r
  · exact .single ⟨1, rfl, rfl⟩
  · exact .single ⟨0, rfl, rfl⟩

/-! ## 4. The stoichiometric subspace of A ⇌ B is 1-dimensional -/

/-- The reaction vector of `A → B` is `(-1, 1)`. -/
theorem reversibleAB_reactionVec_zero : reversibleAB.reactionVec 0 = ![-1, 1] := by
  ext s
  fin_cases s <;> simp [reactionVec, reversibleAB]

/-- The reaction vector of `B → A` is `(1, -1)`. -/
theorem reversibleAB_reactionVec_one : reversibleAB.reactionVec 1 = -![-1, 1] := by
  ext s
  fin_cases s <;> simp [reactionVec, reversibleAB]

theorem reversibleAB_stoichSubspace :
    reversibleAB.stoichSubspace = ℝ ∙ (![-1, 1] : Fin 2 → ℝ) := by
  apply le_antisymm
  · refine Submodule.span_le.mpr ?_
    rintro _ ⟨r, rfl⟩
    fin_cases r
    · change reversibleAB.reactionVec 0 ∈ _
      rw [reversibleAB_reactionVec_zero]
      exact Submodule.mem_span_singleton_self _
    · change reversibleAB.reactionVec 1 ∈ _
      rw [reversibleAB_reactionVec_one]
      exact Submodule.neg_mem _ (Submodule.mem_span_singleton_self _)
  · rw [Submodule.span_singleton_le_iff_mem, ← reversibleAB_reactionVec_zero]
    exact Submodule.subset_span ⟨0, rfl⟩

theorem reversibleAB_finrank_stoichSubspace :
    Module.finrank ℝ reversibleAB.stoichSubspace = 1 := by
  rw [reversibleAB_stoichSubspace]
  apply finrank_span_singleton
  intro h
  simpa using congrFun h 0

/-! ## 5. A positive complex-balanced equilibrium of A ⇌ B (all rates `1`) -/

/-- The candidate equilibrium `c = (1, 1)`. -/
def cAB : Fin 2 → ℝ := ![1, 1]

theorem monomial_cAB (y : Fin 2 → ℕ) : monomial cAB y = 1 := by
  simp [monomial, cAB, Fin.prod_univ_two]

theorem cAB_isPos : IsPos cAB := by
  intro s
  fin_cases s <;> simp [cAB]

theorem reversibleAB_isComplexBalanced_cAB : reversibleAB.IsComplexBalanced 1 cAB := by
  intro y
  simp only [Fin.sum_univ_two, monomial_cAB, Pi.one_apply, mul_one]
  simp only [reversibleAB, Fin.isValue, Matrix.cons_val_zero, Matrix.cons_val_one]
  -- Flux out of `y` and flux into `y` are the same two terms in the other order.
  convert add_comm _ _ using 3 <;> exact if_congr Iff.rfl rfl rfl

theorem reversibleAB_isComplexBalancedSystem : reversibleAB.IsComplexBalancedSystem 1 :=
  ⟨cAB, cAB_isPos, reversibleAB_isComplexBalanced_cAB⟩

/-- `cAB` is also an equilibrium: the vector field vanishes there. -/
theorem reversibleAB_massAction_cAB : reversibleAB.massAction 1 cAB = 0 := by
  simp only [massAction, Fin.sum_univ_two, monomial_cAB, Pi.one_apply, mul_one, one_smul,
    reversibleAB_reactionVec_zero, reversibleAB_reactionVec_one, add_neg_cancel]

/-- The constant trajectory at `cAB` solves the mass-action ODE. -/
theorem reversibleAB_isSolution_const :
    reversibleAB.IsSolution 1 (fun _ => cAB) := by
  intro t _
  rw [reversibleAB_massAction_cAB]
  exact hasDerivWithinAt_const _ _ _

/-- Non-vacuity of `Crn.Problems.GlobalAttractorConjecture`: every one of its hypotheses holds
simultaneously for `N = reversibleAB`, `k = 1`, and the constant trajectory `x t = cAB`. -/
theorem global_attractor_conjecture_hypotheses_satisfiable :
    ∃ (k : Fin 2 → ℝ) (x : ℝ → Fin 2 → ℝ),
      (∀ r, 0 < k r) ∧ reversibleAB.IsComplexBalancedSystem k ∧
      reversibleAB.IsSolution k x ∧ IsPos (x 0) :=
  ⟨1, fun _ => cAB, fun _ => one_pos, reversibleAB_isComplexBalancedSystem,
    reversibleAB_isSolution_const, cAB_isPos⟩

/-! ## 6. Negative check: A → B alone is not weakly reversible -/

/-- The one-way reaction `A → B` (species 0 = A, 1 = B). -/
def oneWayAB : ReactionNetwork (Fin 2) (Fin 1) where
  src := ![Pi.single 0 1]
  tgt := ![Pi.single 1 1]

theorem oneWayAB_not_isWeaklyReversible : ¬ oneWayAB.IsWeaklyReversible := by
  intro h
  -- The only reaction is `A → B`, so we would need a path from `B` back to `A`.
  have hpath := h 0
  simp only [oneWayAB, Matrix.cons_val_fin_one] at hpath
  rcases Relation.ReflTransGen.cases_head hpath with heq | ⟨c, ⟨r, hsrc, _⟩, _⟩
  · -- No path of length 0: the complexes `B` and `A` differ.
    simpa using congrFun heq 0
  · -- No path of positive length: no reaction starts at `B`.
    fin_cases r
    simpa [oneWayAB] using congrFun hsrc 0

end CRN
