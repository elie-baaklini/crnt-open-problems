# Notes for expert reviewers

Places where a Lean statement may not say exactly what the literature means.
Nothing here has been changed in the statements; these are open questions for a CRNT expert.

## 1. Boundedness and persistence only talk about solutions that exist for all time

`IsSolution k x` asks `x` to solve the ODE on all of `[0, ∞)`. So `Crn.Problems.BoundednessConjecture`
and `Crn.Problems.PersistenceConjecture` say "every *global* positive solution is bounded / persistent".

The Boundedness Conjecture is usually read as "every trajectory is bounded", which also rules
out blow-up in finite time. A trajectory that blows up at time `T < ∞` has no extension to
`[0, ∞)`, so it is not an `IsSolution` at all, and the Lean statement says nothing about it.
The Lean statement is therefore (slightly) weaker than the conjecture: it would follow from
the conjecture, but a proof of it would not by itself exclude finite-time blow-up.

This matches modeling choice 3 in the file header ("global existence and uniqueness are
treated as separate facts"), so it may be intended. If not, one option is to add a separate
problem stating global existence for weakly reversible systems.

(For complex-balanced systems, i.e. `HornJackson`, `GlobalAttractorConjectureFinrankLeThree`
and `GlobalAttractorConjecture`, global existence is known, so the same issue is harmless there.)

## 2. Smaller points to confirm

- **Citations for `GlobalAttractorConjectureFinrankLeThree`.** The docstring credits Anderson & Shiu (2010) for
  dimension 2 and Pantea (2012) for dimension 3. A reviewer should confirm these are the
  right attributions (Craciun–Nazarov–Pantea 2013 is also often cited for dimension ≤ 3).
- **Persistence Conjecture hypotheses.** Stated for all weakly reversible mass-action systems
  with positive rate constants and a positive initial condition, with no boundedness
  assumption. Check this matches the form intended (some sources state it for bounded
  trajectories, or for the stronger "permanence" property).

## 3. Problems added in the November 2026 expansion

64 problems were added (53 known, 9 open, 2 proposed proof), with five new definition files.
Each problem's metadata has a `citation_check` field saying how far its source was read
(statement read in the paper, read in a survey, or only found by web search). Points that
most need an expert:

- **`persistence-dim-three` is open by inference.** No paper states the dimension-3 case as
  a separate problem. Yu and Craciun (2018) say the Persistence Conjecture is proved only in
  dimension two, and Pantea (2012) proves dimension two with bounded trajectories. The
  problem is a restriction of `PersistenceConjecture`, not a conjecture from the literature.
- **`persistence-dim-two-bounded` reads Pantea's result per trajectory.** The Lean statement
  assumes only that the given trajectory is bounded, not that every trajectory of the
  system is. Check that Pantea's corollary of Theorem 5.1 gives this form.
- **`identifiability` was stated from the Craciun–Pantea (2008) characterisation without
  re-reading the paper** (the journal version could not be opened). Rate constants are
  identifiable from the vector field on the positive orthant exactly when, for each source
  complex, the reaction vectors of the reactions leaving it are linearly independent.
- **`nondegeneracy-conjecture`** follows Joshi–Shiu's form, with a uniform bound `M` on the
  number of positive steady states. Feliu–Henriksson–Pascual-Escudero state a variant that
  only asks for finiteness at each parameter value; that variant implies this one.
- **Reactions with equal source and target.** Lean allows a reaction `y → y`. Where a source
  assumes reactions change their complex (for example `rank-one-multistationarity`), the
  statement adds that hypothesis and says so in its notes.
- **κ-variable systems** (`extended-persistence-conjecture`, `extended-permanence-conjecture`,
  `two-species-endotactic-*`) ask the rate function to be differentiable. Craciun, Nazarov
  and Pantea allow piecewise differentiable rate functions. The Lean statements quantify over
  a smaller class, so they are implied by CNP's and may be strictly weaker. For the two open
  conjectures this matters: a proof of the Lean statement would not settle CNP's form.
  Allowing piecewise differentiable functions needs a solution notion for ODEs with
  discontinuous right-hand side; a reviewer may prefer that.
- **`strongly-endotactic-permanent`** states Gopalkrishnan–Miller–Shiu's Theorem 1.1 for
  constant rate constants, a special case of their differential inclusions, and reads their
  permanence in CNP's uniform form (one compact set per compatibility class).
- **`n-site-bound-attained-small` is marked "proposed proof".** Flockerzi, Holstein and
  Conradi found the 5 and 7 steady states by numerical continuation, with rate constants
  given to finitely many decimals. A Lean proof would certify the examples.
- **`dual-futile-cycle-bistability` states part of Hell–Rendall's Theorem 2**: three
  positive steady states in one class, two of them stable relative to the class. The saddle
  and heteroclinic orbits are left out, so it is weaker than their theorem.
- **`dual-phosphorylation-oscillations` and `dual-phosphorylation-no-oscillations`** are one
  open question posed both ways; exactly one of them is true. A 2026 preprint (Vassena,
  arXiv:2608.27081, not peer-reviewed) argues that no Hopf bifurcation occurs under mass
  action, which is evidence for "no" but does not rule out periodic orbits.
- **`deficiency-one-single-linkage`** is stated for one linkage class, the form we could
  check in Boros's paper, rather than Feinberg's full Deficiency One Theorem, whose
  multi-linkage hypotheses we could not verify against the source.

Candidates considered but **not** added, because the exact statement or its
hypotheses could not be verified: the Feinberg–Horn coincidence of kinetic and
stoichiometric subspaces, the matrix-tree formula for complex-balanced equilibria,
Feinberg's 1989 detailed-balance characterisation (replaced by Dickenstein–Pérez Millán
under formal balance), Meshkat–Shiu–Torres two-reaction absolute concentration robustness,
the Craciun–Feinberg determinant criterion, the sign conditions of Müller et al., the
SR-graph criterion, the Tang–Xu count of stable steady states, a Joshi–Shiu Theorem 5.2 case
that was ambiguous, Shiu–de Wolff and Feliu et al. small-network results, two-reaction
multistability, mixed-mechanism oscillations, processive phosphorylation convergence and
cyclic distributive Hopf bifurcations.

## 4. Problems added in December 2026

Six problems, with a new definition file `Crn/StochasticDynamics.lean` (explosion and
positive recurrence of the stochastic model). Points for an expert:

- **Explosion is defined by Reuter's criterion**, not through sample paths: `L u = u` has a
  nonzero solution with `0 ≤ u ≤ 1`. We took the criterion from secondary sources (Reuter,
  Acta Math. 1957, as stated in Y. Zhang, arXiv:1511.05011); the exact theorem in Reuter's
  paper was not read. `Crn/SanityStochasticDynamics.lean` proves that `2X → 3X` is explosive
  in this sense.
- **Positive recurrence** is stated as non-explosion, every state in a closed communicating
  class, and a stationary distribution on each class. This is equivalent to "every state is
  positive recurrent" by Norris, *Markov Chains*, Theorem 3.5.3, applied class by class.
- **`endotactic-explosive-order-three` and `-no`** pose Xu's question (arXiv:2409.05340,
  Remark 4.8) as a yes/no pair at order 3. They use Gopalkrishnan–Miller–Shiu's endotactic
  definition from `Crn/Endotactic.lean`. Xu's Definitions 4.2–4.4 are worded with a set
  `C_+` of complexes; we read them as the same notion but did not check this line by line.
  Xu's "second-order" in Theorem 4.6 is read as "order at most 2".
- **`bbh-planar-no-periodic-orbit`** excludes all non-constant periodic orbits, which is
  stronger than the source's "no limit cycle". The claimed proof (a Dulac function) gives
  the stronger form.
- **`positive-recurrence-conjecture`, `positive-recurrence-two-species`,
  `n-site-bound-attained` and `bbh-planar-no-periodic-orbit` are `proposed proof`**: each
  has a 2026 claimed proof that has not been refereed. Only the Xu pair is open; we found
  no claimed resolution in openai/math, Hexagon, basedpolymer/chemistry-open-problems or
  arXiv up to 2026-12-23.

Candidates checked and not added this round: Conradi–Mincheva–Shiu Conjectures 6.1–6.2
(need stable periodic orbits), the Tang–Xu question on stable steady states in small
networks (low confidence in its status), and several Banaji–Boros–Hofbauer, Banaji–Feliu,
McClure–Shiu, Kaihnsa–Nguyen–Shiu, García Puente et al. and Craciun–Erban questions, which
all have 2026 claimed resolutions and whose exact wording we could not read in the source.

## 5. Stability and oscillation problems (December 2026)

Five problems, with a new definition file `Crn/Stability.lean`. Points for an expert:

- **"Unstable" and "stable" are linear notions.** An equilibrium is linearly stable if
  every eigenvalue of the Jacobian on the stoichiometric subspace has negative real part
  (Conradi–Mincheva–Shiu Section 2.2; Tang–Xu Section 2.2), and linearly unstable if one has
  positive real part. CMS never define "unstable"; reading it as linear instability makes
  the hypothesis of `mixed-phospho-oscillation-conjecture` stronger, so the Lean statement
  may be weaker than another reading (for example "not Lyapunov stable").
- **"Stable periodic orbit" is orbital asymptotic stability relative to the class.** Neither
  source defines it. `Crn/SanityStability.lean` does not prove that any mass-action network
  has a stable periodic orbit; that would itself be a hard result. The definition is checked
  only for basic consistency, so a reviewer should read it directly.
- **`mixed-phospho-instability-large-kinase`** states only the first sentence of CMS
  Conjecture 6.2. The second part, that the periodic orbit "in x₅ … does not depend on the
  value of K_tot", is left out: it is not precise, and the repository claiming the first part
  reports a period that depends on K_tot.
- **`mixed-phospho-local-not-global`** states the answer "no" to CMS's closing question,
  because that answer has a claimed (computer-assisted, AI-generated, unverified) proof.
  Global stability is read as "attracts every positive trajectory in the class".
- **`small-network-three-steady-states-not-bistable`** encodes Tang–Xu's classes 𝒢₀, 𝒢₁, 𝒢₂
  directly: two reactions; three reactions with the last two mutually reverse; four
  reactions in two reverse pairs. Each reaction changes its complex and no reaction is
  repeated. Reading a reversible reaction as such a pair is inferred from their notation.
- Status: `mixed-phospho-oscillation-conjecture` and the Tang–Xu question are open; we
  found no claimed resolution up to 2026-12-23. The other two non-known problems have only
  AI-assisted, unrefereed claims.
