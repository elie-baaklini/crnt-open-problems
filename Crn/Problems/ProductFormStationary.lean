import Crn.Stochastic

/-!
# Product-form stationary distributions for complex-balanced systems

Statement only. Status, sources and reviewer notes:
`problems/product-form-stationary.json`.
A solution is a proof of `Crn.Problems.ProductFormStationary`.
It is checked against `Challenges/ProductFormStationary.lean`.
-/

open Filter Topology CRN

namespace Crn.Problems

universe u v

/-- **Anderson–Craciun–Kurtz (2010), Theorem 4.1.** -/
def ProductFormStationary : Prop :=
  ∀ {S : Type u} {R : Type v} [Fintype S] [Fintype R]
    (N : ReactionNetwork S R) (k : R → ℝ) (c : S → ℝ),
    (∀ r, 0 < k r) → IsPos c → N.IsComplexBalanced k c →
    ∀ n : S → ℕ, N.MasterBalanceAt k (productPoisson c) n

end Crn.Problems
