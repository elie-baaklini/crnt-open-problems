import Crn.Stochastic

/-!
# Explosion and positive recurrence of stochastic mass-action systems

The continuous-time Markov chain of a stochastic mass-action system is described here only
through its generator, so that explosion and positive recurrence are stated as algebraic
conditions on `ℕ^S`. Sanity checks are in `Crn/SanityStochasticDynamics.lean`.

## Choices for an expert to check

1. The *generator* acts on `f : ℕ^S → ℝ` by
   `(L f)(n) = ∑ᵣ λᵣ(n) (f(n − yᵣ + y'ᵣ) − f(n))`, with the propensities `λᵣ` of
   `Crn/Stochastic.lean`. A reaction whose source does not fit into `n` has `λᵣ(n) = 0`, so
   the truncated subtraction `n − yᵣ` does no harm. A reaction with `yᵣ = y'ᵣ` contributes
   `0`, as it should.
2. *Explosion* is defined by Reuter's criterion: the (minimal) chain explodes from some
   initial state with positive probability exactly when, for `λ = 1`, the equation
   `L u = λ u` has a solution `u` with `0 ≤ u ≤ 1` that is not identically zero. (Reuter,
   Acta Math. 97 (1957); stated as "the absence of nontrivial bounded nonnegative
   eigenvectors of the Q-matrix for any positive eigenvalue" in Y. Zhang, arXiv:1511.05011.)
   Any positive `λ` gives the same notion; bounded solutions can be rescaled into `[0, 1]`.
   This matches Xu (arXiv:2409.05340, Section 3): a system "is explosive if X_t explodes at
   some X_0".
3. *Positive recurrence* (every state positive recurrent, as in Anderson–Kim 2018,
   Section 6) is stated as: the chain is non-explosive, every state lies in a closed
   communicating class (`IsIrreducibleComponent`), and every such class carries a
   stationary probability distribution, positive on the class and zero off it. For an
   irreducible non-explosive chain, positive recurrence is equivalent to the existence of a
   stationary distribution (Norris, *Markov Chains*, Theorem 3.5.3); the class is closed, so
   the master equation holds at every state.
4. The *order* of a network (Xu, Section 2) is the largest molecularity of a source
   complex.
-/

open Filter Topology

noncomputable section

namespace CRN

namespace ReactionNetwork

variable {S R : Type*} [Fintype S] [Fintype R] (N : ReactionNetwork S R)

/-- The generator of the stochastic mass-action system, applied to `f`. -/
def generator (k : R → ℝ) (f : (S → ℕ) → ℝ) (n : S → ℕ) : ℝ :=
  ∑ r, N.propensity k r n * (f (n - N.src r + N.tgt r) - f n)

/-- The stochastic mass-action system is *explosive* (Reuter's criterion): `L u = u` has a
solution with values in `[0, 1]` that is not identically zero. -/
def IsStochExplosive (k : R → ℝ) : Prop :=
  ∃ u : (S → ℕ) → ℝ, (∀ n, 0 ≤ u n ∧ u n ≤ 1) ∧ u ≠ 0 ∧ ∀ n, N.generator k u n = u n

/-- Every state of the stochastic mass-action system is positive recurrent: the chain is
non-explosive, every state lies in a closed communicating class, and each such class
carries a stationary probability distribution that is positive on the class. -/
def IsPositiveRecurrent (k : R → ℝ) : Prop :=
  ¬ N.IsStochExplosive k ∧
  (∀ n, ∃ Γ, N.IsIrreducibleComponent Γ ∧ n ∈ Γ) ∧
  ∀ Γ, N.IsIrreducibleComponent Γ →
    ∃ π : (S → ℕ) → ℝ, (∀ n ∈ Γ, 0 < π n) ∧ (∀ n ∉ Γ, π n = 0) ∧ HasSum π 1 ∧
      ∀ n, N.MasterBalanceAt k π n

/-- The *order* of the network is at most `d`: every source complex has molecularity at most
`d`. -/
def HasOrderAtMost (d : ℕ) : Prop :=
  ∀ r, ∑ s, N.src r s ≤ d

end ReactionNetwork

end CRN
