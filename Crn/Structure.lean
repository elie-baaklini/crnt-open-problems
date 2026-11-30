import Crn.ReactionNetworks

/-!
# Structural definitions: complexes, linkage classes, deficiency

Graph-theoretic and linear-algebraic notions on a reaction network that several problem
statements use. Each one has fully proved sanity checks in `Crn/SanityStructure.lean`.

## Choices for an expert to check

1. The complexes of `N` are the vectors that occur as the source or target of some reaction.
   Reactions with `src r = tgt r` are allowed (as everywhere in this project). Such a
   reaction adds its complex and, if the complex is otherwise unused, one linkage class, so
   it leaves the deficiency unchanged.
2. Linkage classes are the connected components of the reaction graph with directions
   forgotten (`Relation.EqvGen N.Step`), counted on the set of complexes.
3. `deficiency = #complexes − #linkage classes − dim 𝒮`, an integer.
4. A complex `y` is *terminal* if every complex reachable from `y` can reach `y` back, i.e.
   `y` lies in a terminal strong linkage class. A complex with no outgoing reaction is
   terminal.
5. A siphon is a nonempty set `Σ` of species such that every reaction with a species of `Σ`
   in its product complex has a species of `Σ` in its reactant complex (Angeli, De Leenheer
   and Sontag 2007; Anderson calls these semi-locking sets).
-/

open Filter Topology

noncomputable section

namespace CRN

namespace ReactionNetwork

variable {S R : Type*} [Fintype S] [Fintype R] (N : ReactionNetwork S R)

/-- The complexes of the network: all sources and targets of reactions. -/
def complexes : Set (S → ℕ) := Set.range N.src ∪ Set.range N.tgt

/-- The number of complexes. -/
def numComplexes : ℕ := N.complexes.ncard

/-- The relation "connected in the reaction graph, ignoring directions". -/
def linkageSetoid : Setoid (S → ℕ) := Relation.EqvGen.setoid N.Step

/-- The linkage classes, as a set of equivalence classes of complexes. -/
def linkageClasses : Set (Quotient N.linkageSetoid) :=
  Quotient.mk N.linkageSetoid '' N.complexes

/-- The number of linkage classes, `ℓ`. -/
def numLinkageClasses : ℕ := N.linkageClasses.ncard

/-- The deficiency `δ = n − ℓ − s`. -/
def deficiency : ℤ :=
  (N.numComplexes : ℤ) - N.numLinkageClasses - Module.finrank ℝ N.stoichSubspace

/-- `y` lies in a terminal strong linkage class: everything reachable from `y` reaches `y`. -/
def IsTerminal (y : S → ℕ) : Prop :=
  ∀ z, Relation.ReflTransGen N.Step y z → Relation.ReflTransGen N.Step z y

/-- Every reaction has a reverse reaction. -/
def IsReversible : Prop :=
  ∀ r, ∃ r', N.src r' = N.tgt r ∧ N.tgt r' = N.src r

/-- No two reactions have the same source and the same target. -/
def NoDuplicateReactions : Prop :=
  ∀ r r', N.src r = N.src r' → N.tgt r = N.tgt r' → r = r'

/-- `c` is detailed-balanced: for every ordered pair of complexes `(y, y')`, the total flux
from `y` to `y'` equals the total flux from `y'` to `y`. -/
def IsDetailedBalanced (k : R → ℝ) (c : S → ℝ) : Prop :=
  ∀ y y' : S → ℕ,
    (∑ r, if N.src r = y ∧ N.tgt r = y' then k r * monomial c (N.src r) else 0) =
    (∑ r, if N.src r = y' ∧ N.tgt r = y then k r * monomial c (N.src r) else 0)

/-- Formal balancing (Wegscheider / Feinberg circuit conditions): around every closed walk
`w 0 → w 1 → ⋯ → w (n-1) → w 0` of reactions, the product of the rate constants equals the
product of the rate constants of the reverse reactions `w'`. -/
def IsFormallyBalanced (k : R → ℝ) : Prop :=
  ∀ (n : ℕ) (w w' : Fin n → R),
    (∀ i, N.tgt (w i) = N.src (w (finRotate n i))) →
    (∀ i, N.src (w' i) = N.tgt (w i) ∧ N.tgt (w' i) = N.src (w i)) →
    ∏ i, k (w i) = ∏ i, k (w' i)

/-- A siphon: a nonempty set of species such that every reaction producing a species of the
set consumes a species of the set. -/
def IsSiphon (T : Set S) : Prop :=
  T.Nonempty ∧ ∀ r, (∃ s ∈ T, 0 < N.tgt r s) → ∃ s ∈ T, 0 < N.src r s

/-- `w` is a linear conservation law: `w ⬝ v = 0` for every `v` in the stoichiometric
subspace. -/
def IsConservationLaw (w : S → ℝ) : Prop :=
  ∀ v ∈ N.stoichSubspace, ∑ s, w s * v s = 0

/-- A P-semiflow: a nonnegative, nonzero conservation law. -/
def IsPSemiflow (w : S → ℝ) : Prop :=
  N.IsConservationLaw w ∧ (∀ s, 0 ≤ w s) ∧ w ≠ 0

/-- Conservative: there is a strictly positive conservation law. -/
def IsConservative : Prop :=
  ∃ w : S → ℝ, IsPos w ∧ N.IsConservationLaw w

/-- A complex `y` is a *non-terminal complex* if it is a complex that is not terminal. -/
def IsNonterminalComplex (y : S → ℕ) : Prop := y ∈ N.complexes ∧ ¬ N.IsTerminal y

/-- **Concordance** (Shinar and Feinberg 2012, Definition 4.1). There are no `α` in the kernel
of `α ↦ ∑ᵣ αᵣ (tgt r − src r)` and nonzero `σ` in the stoichiometric subspace such that
(i) every reaction `r` with `αᵣ ≠ 0` has a species `s` in the support of its source with
`sign σₛ = sign αᵣ`, and (ii) every reaction with `αᵣ = 0` either has `σₛ = 0` for all `s` in
the support of its source, or has species `s, s'` in that support with
`sign σₛ = − sign σₛ' ≠ 0`. -/
def IsConcordant : Prop :=
  ¬ ∃ (α : R → ℝ) (σ : S → ℝ),
    ∑ r, α r • N.reactionVec r = 0 ∧ σ ∈ N.stoichSubspace ∧ σ ≠ 0 ∧
    (∀ r, α r ≠ 0 → ∃ s, 0 < N.src r s ∧ SignType.sign (σ s) = SignType.sign (α r)) ∧
    (∀ r, α r = 0 →
      (∀ s, 0 < N.src r s → σ s = 0) ∨
      ∃ s s', 0 < N.src r s ∧ 0 < N.src r s' ∧ σ s ≠ 0 ∧
        SignType.sign (σ s) = - SignType.sign (σ s'))

/-- At most bimolecular: every complex has total stoichiometric coefficient at most 2. -/
def IsAtMostBimolecular : Prop :=
  ∀ r, ∑ s, N.src r s ≤ 2 ∧ ∑ s, N.tgt r s ≤ 2

end ReactionNetwork

end CRN
