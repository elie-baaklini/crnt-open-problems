import Crn.ReactionNetworks

/-!
# Stochastic mass-action models: the algebraic part

Only what is needed to state the stationary master equation, which is pure algebra on
`ℕ^S`. Continuous-time Markov chains themselves (explosion, recurrence) are not defined.
Sanity checks are in `Crn/SanityStochastic.lean`.

## Choices for an expert to check

1. Stochastic mass-action propensity, as in Anderson, Craciun and Kurtz (2010, eq. (3.4)):
   `λᵣ(n) = kᵣ ∏ₛ nₛ! / (nₛ − yₛ)!` if `n ≥ y = src r`, and `0` otherwise. In Lean this is
   `kᵣ ∏ₛ (nₛ).descFactorial yₛ`, since `descFactorial n m = n!/(n−m)!` for `m ≤ n` and `0`
   for `m > n`. Rate constants are the deterministic ones (no volume scaling, `V = 1`).
2. The stationary master equation at `n` (ACK eq. (3.5)) is written with the sum over the
   reactions `r` with `tgt r ≤ n`, whose pre-image state is `n − tgt r + src r`. A reaction
   with `tgt r ≰ n` cannot lead to `n`, so it contributes nothing.
3. Accessibility: `m` is reachable from `n` in one step if some reaction with `src r ≤ n`
   gives `m = n − src r + tgt r`. Positive rate constants are assumed wherever this is used,
   so every reaction whose source fits can fire.
-/

open Filter Topology

noncomputable section

namespace CRN

/-- The unnormalized product of Poisson distributions with means `c`. -/
def productPoisson {S : Type*} [Fintype S] (c : S → ℝ) (n : S → ℕ) : ℝ :=
  ∏ s, c s ^ n s / (n s).factorial

namespace ReactionNetwork

variable {S R : Type*} [Fintype S] [Fintype R] (N : ReactionNetwork S R)

/-- Stochastic mass-action propensity of reaction `r` at state `n`. -/
def propensity (k : R → ℝ) (r : R) (n : S → ℕ) : ℝ :=
  k r * ∏ s, ((n s).descFactorial (N.src r s) : ℝ)

/-- `π` satisfies the stationary master equation at the state `n`: probability flux into
`n` equals probability flux out of `n`. -/
def MasterBalanceAt (k : R → ℝ) (π : (S → ℕ) → ℝ) (n : S → ℕ) : Prop :=
  (∑ r, if N.tgt r ≤ n then
      π (n - N.tgt r + N.src r) * N.propensity k r (n - N.tgt r + N.src r) else 0) =
    π n * ∑ r, N.propensity k r n

/-- One step of the stochastic system: some reaction whose source fits into `n` fires. -/
def StochStep (n m : S → ℕ) : Prop :=
  ∃ r, N.src r ≤ n ∧ m = n - N.src r + N.tgt r

/-- `m` is accessible from `n`. -/
def Accessible (n m : S → ℕ) : Prop := Relation.ReflTransGen N.StochStep n m

/-- An irreducible component (Cappelletti–Wiuf, Definition 5): a nonempty set `Γ` such that,
for `n ∈ Γ`, a state is accessible from `n` exactly when it lies in `Γ`. -/
def IsIrreducibleComponent (Γ : Set (S → ℕ)) : Prop :=
  Γ.Nonempty ∧ ∀ n ∈ Γ, ∀ m, N.Accessible n m ↔ m ∈ Γ

/-- Almost essential (Cappelletti–Wiuf, Definition 6): all but finitely many states lie in
some irreducible component. -/
def IsAlmostEssential : Prop :=
  {n : S → ℕ | ∀ Γ, N.IsIrreducibleComponent Γ → n ∉ Γ}.Finite

end ReactionNetwork

end CRN
