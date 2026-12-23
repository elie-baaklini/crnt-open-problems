import Crn.Families

/-!
# Sanity checks for `Crn.Families`

Fully proved (no `sorry`). Reaction vectors of `K_{2,3}`: `X₁ → 2X₃`, `X₁ + X₂ → 0`,
`X₂ + X₃ → 0`. Species and reaction counts of the `n`-site phosphorylation network
(`3n + 3` and `6n`), and two reaction vectors of the dual futile cycle. The mass-action
vector field of the Banaji–Boros–Hofbauer planar network.
-/

namespace CRN

open ReactionNetwork

theorem sequestration_two_three_none :
    (sequestration 2 3).reactionVec none = ![-1, 0, 2] := by
  ext i; fin_cases i <;> simp [reactionVec, sequestration]

theorem sequestration_two_three_zero :
    (sequestration 2 3).reactionVec (some 0) = ![-1, -1, 0] := by
  ext i; fin_cases i <;> simp [reactionVec, sequestration]

theorem sequestration_two_three_one :
    (sequestration 2 3).reactionVec (some 1) = ![0, -1, -1] := by
  ext i; fin_cases i <;> simp [reactionVec, sequestration]


/-! ## The `n`-site phosphorylation network -/

/-- `PhosphoSpecies n` as a sum type. -/
def phosphoSpeciesEquiv (n : ℕ) :
    PhosphoSpecies n ≃ Fin (n + 1) ⊕ (Unit ⊕ (Unit ⊕ (Fin n ⊕ Fin n))) where
  toFun := fun s => match s with
    | .S i => .inl i
    | .E => .inr (.inl ())
    | .F => .inr (.inr (.inl ()))
    | .ES i => .inr (.inr (.inr (.inl i)))
    | .FS i => .inr (.inr (.inr (.inr i)))
  invFun := fun x => match x with
    | .inl i => .S i
    | .inr (.inl _) => .E
    | .inr (.inr (.inl _)) => .F
    | .inr (.inr (.inr (.inl i))) => .ES i
    | .inr (.inr (.inr (.inr i))) => .FS i
  left_inv := fun s => by cases s <;> rfl
  right_inv := fun x => by rcases x with _ | _ | _ | _ | _ <;> rfl

theorem card_phosphoSpecies (n : ℕ) : Fintype.card (PhosphoSpecies n) = 3 * n + 3 := by
  rw [Fintype.card_congr (phosphoSpeciesEquiv n)]
  simp only [Fintype.card_sum, Fintype.card_fin, Fintype.card_unit]
  ring

/-- `PhosphoReaction n` as `Fin 6 × Fin n`. -/
def phosphoReactionEquiv (n : ℕ) : PhosphoReaction n ≃ Fin 6 × Fin n where
  toFun := fun r => match r with
    | .kinBind i => (0, i)
    | .kinUnbind i => (1, i)
    | .kinCat i => (2, i)
    | .phBind i => (3, i)
    | .phUnbind i => (4, i)
    | .phCat i => (5, i)
  invFun := fun x => match x with
    | (0, i) => .kinBind i
    | (1, i) => .kinUnbind i
    | (2, i) => .kinCat i
    | (3, i) => .phBind i
    | (4, i) => .phUnbind i
    | (5, i) => .phCat i
  left_inv := fun r => by cases r <;> rfl
  right_inv := fun x => by
    obtain ⟨a, i⟩ := x
    fin_cases a <;> rfl

theorem card_phosphoReaction (n : ℕ) : Fintype.card (PhosphoReaction n) = 6 * n := by
  rw [Fintype.card_congr (phosphoReactionEquiv n)]
  simp

/-- Kinase catalysis at site 0 of the dual futile cycle: `ES₀ → S₁ + E`. -/
theorem phosphorylation_two_kinCat_zero (s : PhosphoSpecies 2) :
    (phosphorylation 2).reactionVec (.kinCat 0) s =
      if s = .S 1 ∨ s = .E then 1 else if s = .ES 0 then -1 else 0 := by
  rcases s with i | _ | _ | i | i <;> (try fin_cases i) <;>
    simp [reactionVec, phosphorylation, unitComplex]

/-- Phosphatase catalysis at site 1 of the dual futile cycle: `FS₁ → S₁ + F`
(`FS₁` is the phosphatase bound to `S₂`). -/
theorem phosphorylation_two_phCat_one (s : PhosphoSpecies 2) :
    (phosphorylation 2).reactionVec (.phCat 1) s =
      if s = .S 1 ∨ s = .F then 1 else if s = .FS 1 then -1 else 0 := by
  rcases s with i | _ | _ | i | i <;> (try fin_cases i) <;>
    simp [reactionVec, phosphorylation, unitComplex]

/-! ## The Banaji–Boros–Hofbauer planar network -/

/-- Its mass-action vector field is `(κ₁x² − κ₂xy + κ₃y, 2κ₁x² − κ₂xy)`. -/
theorem bbhPlanar_massAction (k : Fin 3 → ℝ) (x : Fin 2 → ℝ) :
    bbhPlanar.massAction k x =
      ![k 0 * x 0 ^ 2 - k 1 * x 0 * x 1 + k 2 * x 1, 2 * k 0 * x 0 ^ 2 - k 1 * x 0 * x 1] := by
  ext i
  fin_cases i <;>
    simp [ReactionNetwork.massAction, ReactionNetwork.reactionVec, monomial, bbhPlanar,
      Fin.sum_univ_three, Fin.prod_univ_two] <;> ring

end CRN
