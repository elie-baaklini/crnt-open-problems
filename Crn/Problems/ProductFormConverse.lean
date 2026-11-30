import Crn.Stochastic

/-!
# Product-form stationary distributions imply complex balance

Statement only. Status, sources and reviewer notes:
`problems/product-form-converse.json`.
A solution is a proof of `Crn.Problems.ProductFormConverse`.
It is checked against `Challenges/ProductFormConverse.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Cappelletti–Wiuf (2016), Theorem 5.1.** -/
def ProductFormConverse : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ) (c : S → ℝ),
    N.IsAlmostEssential → (∀ r, 0 < k r) → IsPos c →
    ((∀ Γ : Set (S → ℕ), N.IsIrreducibleComponent Γ →
        ∀ n ∈ Γ, N.MasterBalanceAt k (Γ.indicator (productPoisson c)) n) ↔
      N.IsComplexBalanced k c)

end Crn.Problems
