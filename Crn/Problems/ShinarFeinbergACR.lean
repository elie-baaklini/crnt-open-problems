import Crn.Structure

/-!
# Shinar–Feinberg absolute concentration robustness

Statement only. Status, sources and reviewer notes:
`problems/shinar-feinberg-acr.json`.
A solution is a proof of `Crn.Problems.ShinarFeinbergACR`.
It is checked against `Challenges/ShinarFeinbergACR.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Shinar–Feinberg (2010).** -/
def ShinarFeinbergACR : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R),
    N.deficiency = 1 →
    ∀ (y y' : S → ℕ) (s : S), N.IsNonterminalComplex y → N.IsNonterminalComplex y' →
    y s ≠ y' s → (∀ t, t ≠ s → y t = y' t) →
    ∀ k : R → ℝ, (∀ r, 0 < k r) → ∀ c₁ c₂ : S → ℝ, IsPos c₁ → IsPos c₂ →
    N.massAction k c₁ = 0 → N.massAction k c₂ = 0 → c₁ s = c₂ s

end Crn.Problems
