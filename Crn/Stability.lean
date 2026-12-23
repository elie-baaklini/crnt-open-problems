import Crn.Dynamics

/-!
# Linear stability of equilibria and stable periodic orbits

Definitions for problems about oscillations and stability, such as the conjectures of
Conradi, Mincheva and Shiu on the mixed-mechanism phosphorylation network. Sanity checks are
in `Crn/SanityStability.lean`.

## Choices for an expert to check

1. *Eigenvalues on the stoichiometric subspace.* Let `J` be the Jacobian of the mass-action
   vector field at `c`. Since the vector field takes values in `𝒮`, `J` maps `𝒮` into
   itself. A complex number `a + i b` is an eigenvalue of `J|𝒮` exactly when there are
   `u, w ∈ 𝒮`, not both zero, with `J u = a u − b w` and `J w = b u + a w` (real and
   imaginary parts of `J (u + i w) = (a + i b)(u + i w)`). This avoids complexifying `𝒮`.
2. *Linearly stable*: every eigenvalue of `J|𝒮` has negative real part. This is the
   "locally asymptotically stable" of Conradi–Mincheva–Shiu (Section 2.2: "each of the
   σ := dim(S) nonzero eigenvalues of dg(x*) has negative real part") and the "stable" of
   Tang–Xu. *Linearly unstable*: some eigenvalue of `J|𝒮` has positive real part. An
   equilibrium can be neither (a purely imaginary or zero eigenvalue and the rest stable).
3. *Stable periodic orbit*: a non-constant `T`-periodic positive solution `γ` whose orbit
   `O = γ([0, T])` is orbitally asymptotically stable relative to the stoichiometric
   compatibility class: solutions starting in the class close to `O` stay close to `O`,
   and those starting close enough converge to `O` (distance to `O` tends to `0`). This is
   the usual notion of an orbitally asymptotically stable (attracting) periodic orbit; the
   sources do not define "stable periodic orbit" formally. See REVIEW.md.
4. *Globally attracting equilibrium*: every positive trajectory in the class of `c`
   converges to `c`.
5. *Capacities* (Tang–Xu, Section 2): `cap_pos` is the largest number of positive
   equilibria in one stoichiometric compatibility class over all positive rate constants
   (possibly `∞`). Stable equilibria are the linearly stable ones; Tang–Xu call them
   "exponentially stable (or, simply stable)".
-/

open Filter Topology

noncomputable section

namespace CRN

namespace ReactionNetwork

variable {S R : Type*} [Fintype S] [Fintype R] (N : ReactionNetwork S R)

/-- `a + i b` is an eigenvalue of the Jacobian at `c`, restricted to the stoichiometric
subspace: there are `u, w ∈ 𝒮`, not both zero, with `J u = a u − b w` and `J w = b u + a w`. -/
def HasEigenvalueOnStoich (k : R → ℝ) (c : S → ℝ) (a b : ℝ) : Prop :=
  ∃ u ∈ N.stoichSubspace, ∃ w ∈ N.stoichSubspace, (u ≠ 0 ∨ w ≠ 0) ∧
    fderiv ℝ (N.massAction k) c u = a • u - b • w ∧
    fderiv ℝ (N.massAction k) c w = b • u + a • w

/-- Every eigenvalue of the Jacobian at `c` on the stoichiometric subspace has negative real
part. -/
def IsLinearlyStable (k : R → ℝ) (c : S → ℝ) : Prop :=
  ∀ a b, N.HasEigenvalueOnStoich k c a b → a < 0

/-- Some eigenvalue of the Jacobian at `c` on the stoichiometric subspace has positive real
part. -/
def IsLinearlyUnstable (k : R → ℝ) (c : S → ℝ) : Prop :=
  ∃ a b, 0 < a ∧ N.HasEigenvalueOnStoich k c a b

/-- `γ` is a non-constant positive periodic solution with period `T`. -/
def IsPeriodicOrbit (k : R → ℝ) (γ : ℝ → S → ℝ) (T : ℝ) : Prop :=
  N.IsSolution k γ ∧ IsPos (γ 0) ∧ 0 < T ∧ γ T = γ 0 ∧ ∃ t, 0 ≤ t ∧ γ t ≠ γ 0

/-- A stable periodic orbit: a non-constant positive `T`-periodic solution whose orbit
`γ '' [0, T]` is orbitally asymptotically stable relative to its stoichiometric
compatibility class. -/
def IsStablePeriodicOrbit (k : R → ℝ) (γ : ℝ → S → ℝ) (T : ℝ) : Prop :=
  N.IsPeriodicOrbit k γ T ∧
  (∀ ε > 0, ∃ δ > 0, ∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) →
    x 0 - γ 0 ∈ N.stoichSubspace → Metric.infDist (x 0) (γ '' Set.Icc 0 T) < δ →
    ∀ t, 0 ≤ t → Metric.infDist (x t) (γ '' Set.Icc 0 T) < ε) ∧
  (∃ δ > 0, ∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) →
    x 0 - γ 0 ∈ N.stoichSubspace → Metric.infDist (x 0) (γ '' Set.Icc 0 T) < δ →
    Tendsto (fun t => Metric.infDist (x t) (γ '' Set.Icc 0 T)) atTop (𝓝 0))

/-- Every positive trajectory in the stoichiometric compatibility class of `c` converges to
`c`. -/
def IsGloballyAttracting (k : R → ℝ) (c : S → ℝ) : Prop :=
  ∀ x : ℝ → S → ℝ, N.IsSolution k x → IsPos (x 0) → x 0 - c ∈ N.stoichSubspace →
    Tendsto x atTop (𝓝 c)

/-- The *positive steady-state capacity* is `m` (Joshi–Shiu, Tang–Xu `cap_pos`): for some
positive rate constants some stoichiometric compatibility class contains at least `m`
positive equilibria, and no class ever contains more than `m`. -/
def IsPosCapacity (m : ℕ∞) : Prop :=
  (∃ k : R → ℝ, (∀ r, 0 < k r) ∧ ∃ x₀ : S → ℝ, m ≤ (N.posEquilibriaIn k x₀).encard) ∧
  ∀ k : R → ℝ, (∀ r, 0 < k r) → ∀ x₀ : S → ℝ, (N.posEquilibriaIn k x₀).encard ≤ m

/-- The linearly stable positive equilibria for `k` in the class of `x₀`. -/
def stableEquilibriaIn (k : R → ℝ) (x₀ : S → ℝ) : Set (S → ℝ) :=
  {c | c ∈ N.posEquilibriaIn k x₀ ∧ N.IsLinearlyStable k c}

end ReactionNetwork

end CRN
