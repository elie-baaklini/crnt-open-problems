import Crn.Structure

/-!
# Concordant networks have at most one equilibrium per class

Statement only. Status, sources and reviewer notes:
`problems/concordance-uniqueness.json`.
A solution is a proof of `Crn.Problems.ConcordanceUniqueness`.
It is checked against `Challenges/ConcordanceUniqueness.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Shinar–Feinberg (2012), Proposition 4.8, mass-action case.** -/
def ConcordanceUniqueness : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R),
    N.IsConcordant → ∀ k : R → ℝ, (∀ r, 0 < k r) →
    ∀ c₁ c₂ : S → ℝ, (∀ s, 0 ≤ c₁ s) → IsPos c₂ → c₁ - c₂ ∈ N.stoichSubspace →
    N.massAction k c₁ = 0 → N.massAction k c₂ = 0 → c₁ = c₂

end Crn.Problems
