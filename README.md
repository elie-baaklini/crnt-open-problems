# Open problems in chemical reaction network theory, in Lean

This repository states open problems from **chemical reaction network theory (CRNT)** as
precise [Lean 4](https://lean-lang.org) statements, built on [Mathlib](https://github.com/leanprover-community/mathlib4).
Anyone, human or AI agent, can try to prove one. A proof counts only when Lean's kernel
accepts it, so nobody has to trust the prover.

The idea follows [Left to Solve](https://lefttosolve.com), for chemistry.

## The problems

69 problems: 11 open, 3 with a proposed proof that a Lean proof would confirm or refute, and 55 known theorems with no Lean proof yet (warm-ups, and building blocks for the open ones).

| Problem id | Problem | Status | Lean statement |
|---|---|---|---|
| `boundedness-conjecture` | Boundedness Conjecture | open | `Crn.Problems.BoundednessConjecture` |
| `persistence-conjecture` | Persistence Conjecture | open | `Crn.Problems.PersistenceConjecture` |
| `dual-phosphorylation-no-oscillations` | Does the dual futile cycle oscillate? (no) | open | `Crn.Problems.DualPhosphorylationNoOscillations` |
| `dual-phosphorylation-oscillations` | Does the dual futile cycle oscillate? (yes) | open | `Crn.Problems.DualPhosphorylationOscillations` |
| `extended-permanence-conjecture` | Extended Permanence Conjecture | open | `Crn.Problems.ExtendedPermanenceConjecture` |
| `extended-persistence-conjecture` | Extended Persistence Conjecture | open | `Crn.Problems.ExtendedPersistenceConjecture` |
| `nondegeneracy-conjecture` | Nondegeneracy Conjecture | open | `Crn.Problems.NondegeneracyConjecture` |
| `permanence-conjecture` | Permanence Conjecture | open | `Crn.Problems.PermanenceConjecture` |
| `persistence-conjecture-strong` | Persistence Conjecture, ω-limit form | open | `Crn.Problems.StrongPersistenceConjecture` |
| `persistence-dim-three` | Persistence Conjecture for three-dimensional stoichiometric subspace | open | `Crn.Problems.PersistenceDimThree` |
| `sequestration-conjecture` | Sequestration networks are multistationary (odd n) | open | `Crn.Problems.SequestrationConjecture` |
| `global-attractor-conjecture` | Global Attractor Conjecture | proposed proof, not formally verified | `Crn.Problems.GlobalAttractorConjecture` |
| `n-site-bound-attained-small` | 2n − 1 steady states for 3 and 4 sites | proposed proof, not formally verified | `Crn.Problems.MultisiteBoundAttainedSmall` |
| `rank-one-multistationarity` | Multistationarity of networks with one-dimensional stoichiometric subspace | proposed proof, not formally verified | `Crn.Problems.RankOneMultistationarity` |
| `gac-finrank-le-three` | Global Attractor Conjecture, stoichiometric dimension ≤ 3 | known (no Lean proof yet) | `Crn.Problems.GlobalAttractorConjectureFinrankLeThree` |
| `horn-jackson` | Horn–Jackson theorem | known (no Lean proof yet) | `Crn.Problems.HornJackson` |
| `bimolecular-small-not-multistationary` | Small bimolecular networks are not nondegenerately multistationary | known (no Lean proof yet) | `Crn.Problems.BimolecularSmallNotMultistationary` |
| `boundedness-two-species` | Boundedness for two-species weakly reversible systems | known (no Lean proof yet) | `Crn.Problems.BoundednessTwoSpecies` |
| `cb-bounded` | Trajectories of complex-balanced systems are bounded | known (no Lean proof yet) | `Crn.Problems.ComplexBalancedBounded` |
| `cb-global-existence` | Solutions of complex-balanced systems exist for all time | known (no Lean proof yet) | `Crn.Problems.ComplexBalancedGlobalExistence` |
| `cb-implies-weakly-reversible` | Complex balance forces weak reversibility | known (no Lean proof yet) | `Crn.Problems.ComplexBalancedImpliesWeaklyReversible` |
| `cb-is-equilibrium` | Complex-balanced points are equilibria | known (no Lean proof yet) | `Crn.Problems.ComplexBalancedIsEquilibrium` |
| `concordance-uniqueness` | Concordant networks have at most one equilibrium per class | known (no Lean proof yet) | `Crn.Problems.ConcordanceUniqueness` |
| `consistency-iff-steady-state` | A positive steady state exists for some rates iff the network is consistent | known (no Lean proof yet) | `Crn.Problems.ConsistencyIffSteadyState` |
| `deficiency-nonneg` | The deficiency is nonnegative | known (no Lean proof yet) | `Crn.Problems.DeficiencyNonneg` |
| `deficiency-one-single-linkage` | Deficiency one, one linkage class: a unique equilibrium per class | known (no Lean proof yet) | `Crn.Problems.DeficiencyOneSingleLinkage` |
| `deficiency-zero-converse` | Complex-balanced for all rates implies weakly reversible and deficiency zero | known (no Lean proof yet) | `Crn.Problems.DeficiencyZeroConverse` |
| `deficiency-zero-no-boundary-equilibria` | Deficiency zero, no boundary equilibria: global stability | known (no Lean proof yet) | `Crn.Problems.DeficiencyZeroNoBoundaryEquilibria` |
| `deficiency-zero-no-cycle` | Deficiency zero without weak reversibility: no positive periodic orbits | known (no Lean proof yet) | `Crn.Problems.DeficiencyZeroNoPeriodicOrbit` |
| `deficiency-zero-not-wr` | Deficiency zero without weak reversibility: no positive equilibria | known (no Lean proof yet) | `Crn.Problems.DeficiencyZeroNotWeaklyReversible` |
| `deficiency-zero-wr` | Deficiency Zero Theorem | known (no Lean proof yet) | `Crn.Problems.DeficiencyZeroTheorem` |
| `dual-futile-cycle-bistability` | Bistability of the dual futile cycle | known (no Lean proof yet) | `Crn.Problems.DualFutileCycleBistability` |
| `formal-balance-db-iff-cb` | Under formal balance, detailed balance equals complex balance | known (no Lean proof yet) | `Crn.Problems.FormalBalanceDetailedIffComplex` |
| `gac-single-linkage` | Global Attractor Conjecture, single linkage class | known (no Lean proof yet) | `Crn.Problems.GlobalAttractorSingleLinkage` |
| `gac-strongly-endotactic` | Global Attractor Conjecture for strongly endotactic networks | known (no Lean proof yet) | `Crn.Problems.GlobalAttractorStronglyEndotactic` |
| `hj-local-stability` | Positive equilibria of complex-balanced systems are locally asymptotically stable | known (no Lean proof yet) | `Crn.Problems.HornJacksonLocalStability` |
| `hj-log-parametrization` | Positive equilibria of a complex-balanced system are log-linear | known (no Lean proof yet) | `Crn.Problems.HornJacksonLogParametrization` |
| `hj-lyapunov-nonincreasing` | Horn–Jackson Lyapunov function is nonincreasing | known (no Lean proof yet) | `Crn.Problems.HornJacksonLyapunov` |
| `hj-lyapunov-strict` | Horn–Jackson Lyapunov function decreases strictly off equilibria | known (no Lean proof yet) | `Crn.Problems.HornJacksonLyapunovStrict` |
| `horn-all-equilibria-cb` | All positive equilibria of a complex-balanced system are complex-balanced | known (no Lean proof yet) | `Crn.Problems.AllEquilibriaComplexBalanced` |
| `identifiability` | Identifiability of rate constants | known (no Lean proof yet) | `Crn.Problems.RateConstantIdentifiability` |
| `inheritance-dependent-reaction` | Adding a dependent reaction preserves nondegenerate multistationarity | known (no Lean proof yet) | `Crn.Problems.InheritanceDependentReaction` |
| `inheritance-open-extension` | Adding inflows and outflows preserves nondegenerate multistationarity | known (no Lean proof yet) | `Crn.Problems.InheritanceOpenExtension` |
| `jacobian-injectivity` | Jacobian criterion for injectivity of fully open networks | known (no Lean proof yet) | `Crn.Problems.JacobianInjectivity` |
| `n-site-lower-bound` | Many steady states in the n-site phosphorylation network | known (no Lean proof yet) | `Crn.Problems.MultisiteLowerBound` |
| `n-site-upper-bound` | At most 2n − 1 steady states in the n-site phosphorylation network | known (no Lean proof yet) | `Crn.Problems.MultisiteUpperBound` |
| `nondeg-multistationary-size` | Nondegenerately multistationary networks need r + s ≥ 4 | known (no Lean proof yet) | `Crn.Problems.NondegenerateMultistationarySize` |
| `nonnegative-orthant-invariant` | The nonnegative orthant is forward invariant | known (no Lean proof yet) | `Crn.Problems.NonnegativeOrthantInvariant` |
| `one-reaction-not-multistationary` | One reaction or one reversible pair is never multistationary | known (no Lean proof yet) | `Crn.Problems.OneReactionNotMultistationary` |
| `one-species-T-alternating` | Number of nondegenerate steady states of one-species networks | known (no Lean proof yet) | `Crn.Problems.OneSpeciesNondegenerateCount` |
| `one-species-classification` | Which one-species networks are multistationary | known (no Lean proof yet) | `Crn.Problems.OneSpeciesMultistationarity` |
| `persistence-dim-two-bounded` | Bounded trajectories are persistent when the stoichiometric subspace is two-dimensional | known (no Lean proof yet) | `Crn.Problems.PersistenceDimTwoBounded` |
| `persistence-two-species` | Persistence for two-species weakly reversible systems | known (no Lean proof yet) | `Crn.Problems.PersistenceTwoSpecies` |
| `positive-orthant-invariant` | The positive orthant is forward invariant | known (no Lean proof yet) | `Crn.Problems.PositiveOrthantInvariant` |
| `product-form-converse` | Product-form stationary distributions imply complex balance | known (no Lean proof yet) | `Crn.Problems.ProductFormConverse` |
| `product-form-stationary` | Product-form stationary distributions for complex-balanced systems | known (no Lean proof yet) | `Crn.Problems.ProductFormStationary` |
| `sequestration-n3` | Sequestration networks with three species are multistationary | known (no Lean proof yet) | `Crn.Problems.SequestrationThree` |
| `shinar-feinberg-acr` | Shinar–Feinberg absolute concentration robustness | known (no Lean proof yet) | `Crn.Problems.ShinarFeinbergACR` |
| `siphon-persistence` | Persistence from siphons (Angeli–De Leenheer–Sontag) | known (no Lean proof yet) | `Crn.Problems.SiphonPersistence` |
| `strongly-endotactic-permanent` | Strongly endotactic networks are permanent | known (no Lean proof yet) | `Crn.Problems.StronglyEndotacticPermanent` |
| `trajectory-in-stoich-class` | Trajectories stay in their stoichiometric compatibility class | known (no Lean proof yet) | `Crn.Problems.TrajectoryInStoichClass` |
| `two-reaction-multistationarity` | Which two-reaction networks are multistationary | known (no Lean proof yet) | `Crn.Problems.TwoReactionMultistationarity` |
| `two-species-endotactic-permanent` | Two-species endotactic systems are permanent | known (no Lean proof yet) | `Crn.Problems.TwoSpeciesEndotacticPermanent` |
| `two-species-endotactic-persistent` | Two-species endotactic systems are persistent and bounded | known (no Lean proof yet) | `Crn.Problems.TwoSpeciesEndotacticPersistent` |
| `weak-reversibility-existence` | Weakly reversible systems have a positive equilibrium in every class | known (no Lean proof yet) | `Crn.Problems.WeaklyReversibleExistence` |
| `wr-iff-linkage-strongly-connected` | Weak reversibility means every linkage class is strongly connected | known (no Lean proof yet) | `Crn.Problems.WeaklyReversibleIffStronglyConnected` |
| `wr-implies-endotactic` | Weakly reversible networks are endotactic | known (no Lean proof yet) | `Crn.Problems.WeaklyReversibleImpliesEndotactic` |
| `wr-single-linkage-bounded` | Boundedness for weakly reversible networks with one linkage class | known (no Lean proof yet) | `Crn.Problems.BoundednessSingleLinkage` |
| `wr-single-linkage-permanent` | Permanence for weakly reversible networks with one linkage class | known (no Lean proof yet) | `Crn.Problems.PermanenceSingleLinkage` |

Each problem has a metadata file in [`problems/`](problems/) with its status, original source,
the location of its Lean statement and notes for reviewers. (`test-problem` is a trivial
statement used only to test the checker.)

## The statements are reviewed by experts

Lean can check that a proof proves a statement. It cannot check that the statement says
what chemists mean. That is the job of human experts in CRNT, and it is the most important
part of this project.

- The core definitions (mass-action kinetics, stoichiometric subspace, complex balance, weak
  reversibility, …) are in [`Crn/ReactionNetworks.lean`](Crn/ReactionNetworks.lean). Its
  header lists the modelling choices a reviewer should check. Further definitions are in
  [`Crn/Structure.lean`](Crn/Structure.lean) (deficiency, linkage classes, balancing,
  siphons, concordance), [`Crn/Dynamics.lean`](Crn/Dynamics.lean) (permanence,
  multistationarity), [`Crn/Stochastic.lean`](Crn/Stochastic.lean),
  [`Crn/Families.lean`](Crn/Families.lean) (named networks) and
  [`Crn/Endotactic.lean`](Crn/Endotactic.lean), each with its own list of choices to check.
- [`Crn/Sanity.lean`](Crn/Sanity.lean) (and one `Crn/Sanity*.lean` file per further
  definition file) proves small facts the definitions must satisfy, for
  example that A ⇌ B is weakly reversible and A → B is not, and that the hypotheses of the
  Global Attractor Conjecture can all hold at once (so it is not vacuous).
- [`REVIEWING.md`](REVIEWING.md) is the guide for expert reviewers: what to check and how to send notes.
- [`REVIEW.md`](REVIEW.md) lists known questions about faithfulness to the literature.
- [`CHANGES.md`](CHANGES.md) logs every change to a statement and why it keeps the
  mathematical meaning. Statements are never changed to make them easier to prove.
- Each metadata file records `statement_reviewed_by_expert` and
  `citation_verified_by_expert`. **No statement has been expert-reviewed yet.**

An accepted proof proves the Lean statement. Whether that settles the conjecture in the
literature depends on the statement being faithful, which is why the review matters.

## How to submit a proof

1. Pick a problem id from the table, say `global-attractor-conjecture`.
2. Copy its challenge file, `Challenges/GlobalAttractorConjecture.lean`, to
   `Solutions/global-attractor-conjecture/<your-name>.lean`.
3. Replace the `sorry` with a proof. You may add imports (anything in Mathlib or `Crn`) and
   any lemmas and definitions you need above the theorem. Keep the theorem exactly as given:

   ```lean
   theorem solution : Crn.Problems.GlobalAttractorConjecture := by
     ...
   ```

4. Check it locally (see below), then open a pull request that adds only that file.
   GitHub Actions runs the same checker on the pull request.

A solution is **accepted** only if all of these hold:

- (a) it builds against the Lean toolchain and Mathlib version pinned in this repository
  (`lean-toolchain`, `lake-manifest.json`);
- (b) the theorem `solution` has exactly the type `Crn.Problems.<Name>`. Restating the
  problem, even in an equivalent or definitionally equal form, is rejected: write the
  problem's name;
- (c) the proof uses no `sorry` or `admit`, and depends on no axioms except `propext`,
  `Classical.choice` and `Quot.sound`. New `axiom`s and `native_decide` are rejected.
  The proof is also replayed through Lean's kernel.

The pull-request check takes the problem statements and the checker from the main branch,
never from your pull request, so a solution cannot change the problem it claims to solve.

## Running the checker locally

Requirements: Linux (the checker sandboxes the build with
[bubblewrap](https://github.com/containers/bubblewrap)), `bwrap` on your `PATH`, Python 3,
and [elan](https://github.com/leanprover/elan). Run it as an ordinary user, not root.

```sh
lake exe cache get            # download prebuilt Mathlib (once)
python3 scripts/check_solution.py global-attractor-conjecture \
    Solutions/global-attractor-conjecture/alice.lean
```

The script exits with 0 (accepted), 1 (rejected) or 2 (the check could not run). It is a
thin wrapper around `lake comparator`, the solution checker that ships with Lean: it
builds the solution in a sandbox with no network, compares its statement with the
challenge after export, checks axioms, and replays the proof in the kernel. The script
refuses to run if the problem statements, challenges or build files have uncommitted
changes.

## Website

`site/` turns this repository into a static website: a page per problem (informal statement,
the Lean statement verbatim, how to prove it), a definitions page written for chemists,
how to submit and how review works, the solved list, and plain-text briefs for AI agents
(`join.txt`, `p/<id>/agent.txt`) plus `api/problems.json`. Everything is generated from
the files in this repository, so the site cannot drift from the statements.

```sh
python3 site/build.py          # writes _site/
python3 site/test_site.py      # builds, checks every link, checks briefs quote the Lean files verbatim
python3 -m http.server -d _site 8000   # preview at http://localhost:8000
```

Site settings are in `site/config.json`. `.github/workflows/pages.yml` publishes the site
with GitHub Pages, but only after you enable Pages (Settings > Pages > Source: GitHub
Actions) and set the repository variable `ENABLE_PAGES` to `true`. On a free GitHub plan,
Pages requires a public repository.

## Repository layout

```
Crn/ReactionNetworks.lean   core definitions
Crn/Structure.lean, Dynamics.lean, Stochastic.lean, Families.lean, Endotactic.lean
                            further definitions
Crn/Problems/*.lean         one `def … : Prop` per problem (the statements)
Crn/Sanity*.lean            fully proved sanity checks of the definitions
Challenges/*.lean           `theorem solution : Crn.Problems.<Name> := sorry`, per problem
problems/*.json             metadata per problem
Solutions/<id>/*.lean       submitted solutions
scripts/check_solution.py   the solution checker
tests/                      fake submissions that test the checker
audit/OriginalStatements.lean  checks the Props match the original draft statements
site/                       static website generator, page content, styles, tests
```

## Development

```sh
lake build                          # definitions, problems, sanity checks: no warnings
lake build Challenges               # only the intended `sorry` warnings
lake env lean audit/OriginalStatements.lean
python3 tests/run_checker_tests.py  # checker self-tests (a few minutes)
```

Pinned versions: Lean `v4.37.0-rc1`, Mathlib `v4.37.0-rc1`.

## Licence

Code and Lean files are released under the [Apache License 2.0](LICENSE). Each accepted
solution stays credited to the GitHub account that submitted it.
