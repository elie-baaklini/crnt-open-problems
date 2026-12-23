import Crn.ReactionNetworks

/-!
# Named families of reaction networks

Specific networks that appear in problem statements. Each has sanity checks (reaction
vectors on a small instance) in `Crn/SanityFamilies.lean`.
-/

open Filter Topology

noncomputable section

namespace CRN

/-- The **sequestration network** `K_{m,n}` (Joshi–Shiu): species `X₁, …, Xₙ` (here `Fin n`,
with `Xᵢ` = index `i − 1`), the reaction `X₁ → m Xₙ` (index `none`) and the sequestration
reactions `Xᵢ + Xᵢ₊₁ → 0` for `i = 1, …, n − 1` (index `some j` with `j = i − 1`). -/
def sequestration (m n : ℕ) : ReactionNetwork (Fin n) (Option (Fin (n - 1))) where
  src := fun o => match o with
    | none => fun s => if s.val = 0 then 1 else 0
    | some j => fun s => if s.val = j.val ∨ s.val = j.val + 1 then 1 else 0
  tgt := fun o => match o with
    | none => fun s => if s.val = n - 1 then m else 0
    | some _ => fun _ => 0

/-- Species of the sequential distributive `n`-site phosphorylation network: the substrate
forms `S₀, …, Sₙ` (`Sᵢ` has `i` phosphate groups), the kinase `E`, the phosphatase `F`, the
kinase–substrate complexes `ESᵢ` (`i < n`, kinase bound to `Sᵢ`) and the phosphatase–substrate
complexes `FSᵢ` (`i < n`, phosphatase bound to `Sᵢ₊₁`). -/
inductive PhosphoSpecies (n : ℕ) where
  | S (i : Fin (n + 1))
  | E
  | F
  | ES (i : Fin n)
  | FS (i : Fin n)
  deriving DecidableEq, Fintype

/-- Reactions of the `n`-site network, indexed by `Fin n` (the site) and a kind:
`kinBind i : Sᵢ + E → ESᵢ`, `kinUnbind i : ESᵢ → Sᵢ + E`, `kinCat i : ESᵢ → Sᵢ₊₁ + E`,
`phBind i : Sᵢ₊₁ + F → FSᵢ`, `phUnbind i : FSᵢ → Sᵢ₊₁ + F`, `phCat i : FSᵢ → Sᵢ + F`. -/
inductive PhosphoReaction (n : ℕ) where
  | kinBind (i : Fin n)
  | kinUnbind (i : Fin n)
  | kinCat (i : Fin n)
  | phBind (i : Fin n)
  | phUnbind (i : Fin n)
  | phCat (i : Fin n)
  deriving DecidableEq, Fintype

/-- The complex consisting of one molecule of species `a`. -/
def unitComplex {S : Type*} [DecidableEq S] (a : S) : S → ℕ := Pi.single a 1

open PhosphoSpecies PhosphoReaction in
/-- The **sequential distributive `n`-site phosphorylation network** (multiple futile cycle;
Wang–Sontag 2008): for each site `i < n`,
`Sᵢ + E ⇌ ESᵢ → Sᵢ₊₁ + E` and `Sᵢ₊₁ + F ⇌ FSᵢ → Sᵢ + F`.
For `n = 2` this is the dual futile cycle (double phosphorylation network). -/
def phosphorylation (n : ℕ) : ReactionNetwork (PhosphoSpecies n) (PhosphoReaction n) where
  src := fun r => match r with
    | kinBind i => unitComplex (S i.castSucc) + unitComplex E
    | kinUnbind i => unitComplex (ES i)
    | kinCat i => unitComplex (ES i)
    | phBind i => unitComplex (S i.succ) + unitComplex F
    | phUnbind i => unitComplex (FS i)
    | phCat i => unitComplex (FS i)
  tgt := fun r => match r with
    | kinBind i => unitComplex (ES i)
    | kinUnbind i => unitComplex (S i.castSucc) + unitComplex E
    | kinCat i => unitComplex (S i.succ) + unitComplex E
    | phBind i => unitComplex (FS i)
    | phUnbind i => unitComplex (S i.succ) + unitComplex F
    | phCat i => unitComplex (S i.castSucc) + unitComplex F

/-- A three-reaction planar network of Banaji, Boros and Hofbauer (2024, Section 6):
`2X → 3X + 2Y` (index `0`), `X + Y → 0` (index `1`), `Y → X + Y` (index `2`), with species
`X` = index `0` and `Y` = index `1`. Its mass-action system is
`ẋ = κ₁x² − κ₂xy + κ₃y`, `ẏ = 2κ₁x² − κ₂xy`. -/
def bbhPlanar : ReactionNetwork (Fin 2) (Fin 3) where
  src := ![![2, 0], ![1, 1], ![0, 1]]
  tgt := ![![3, 2], ![0, 0], ![1, 1]]

/-- The *mixed-mechanism phosphorylation network* of Suwanmajo–Krishnan and
Conradi–Mincheva–Shiu (2019, network (1)): processive phosphorylation and distributive
dephosphorylation,
`S₀ + K ⇌ S₀K → S₁K → S₂ + K`, `S₂ + P ⇌ S₂P → S₁ + P ⇌ S₁P → S₀ + P`.
Species, as `Fin 9` with index `i` for `x_{i+1}` of CMS: `x₁ = S₀`, `x₂ = K`, `x₃ = S₀K`,
`x₄ = S₁K`, `x₅ = S₂`, `x₆ = P`, `x₇ = S₂P`, `x₈ = S₁`, `x₉ = S₁P`. Reaction `j` has rate
constant `k_{j+1}` of CMS. -/
def mixedPhospho : ReactionNetwork (Fin 9) (Fin 10) where
  src := ![unitComplex 0 + unitComplex 1, unitComplex 2, unitComplex 2, unitComplex 3,
    unitComplex 4 + unitComplex 5, unitComplex 6, unitComplex 6, unitComplex 7 + unitComplex 5,
    unitComplex 8, unitComplex 8]
  tgt := ![unitComplex 2, unitComplex 0 + unitComplex 1, unitComplex 3,
    unitComplex 4 + unitComplex 1, unitComplex 6, unitComplex 4 + unitComplex 5,
    unitComplex 7 + unitComplex 5, unitComplex 8, unitComplex 7 + unitComplex 5,
    unitComplex 0 + unitComplex 5]

end CRN
