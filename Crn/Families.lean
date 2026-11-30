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

end CRN
