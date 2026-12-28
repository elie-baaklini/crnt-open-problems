# CRNT Open Problems

Open problems and theorems of chemical reaction network theory, stated in
[Lean 4](https://lean-lang.org) over [Mathlib](https://github.com/leanprover-community/mathlib4).
A solution is a Lean proof that the checker in this repository accepts.

**Site:** https://elie-baaklini.github.io/crnt-open-problems/

No statement has been reviewed by an expert yet. Lean checks that a proof proves a
statement; whether the statement matches the literature is a question for experts in the
field. See [Review](#review).

## Problems

80 problems: 5 open, 18 with a proof proposed in the literature but
not formally verified, and 57 known theorems without a Lean proof.

| Problem | Status | Lean statement |
|---|---|---|
| [Nondegeneracy Conjecture](https://elie-baaklini.github.io/crnt-open-problems/p/nondegeneracy-conjecture/) | open | `Crn.Problems.NondegeneracyConjecture` |
| [The dual futile cycle does not oscillate](https://elie-baaklini.github.io/crnt-open-problems/p/dual-phosphorylation-no-oscillations/) | open | `Crn.Problems.DualPhosphorylationNoOscillations` |
| [The dual futile cycle oscillates](https://elie-baaklini.github.io/crnt-open-problems/p/dual-phosphorylation-oscillations/) | open | `Crn.Problems.DualPhosphorylationOscillations` |
| [Three steady states without bistability in a small network?](https://elie-baaklini.github.io/crnt-open-problems/p/small-network-three-steady-states-not-bistable/) | open | `Crn.Problems.SmallNetworkThreeNotBistable` |
| [Unstable steady state implies a stable periodic orbit (mixed mechanism)](https://elie-baaklini.github.io/crnt-open-problems/p/mixed-phospho-oscillation-conjecture/) | open | `Crn.Problems.MixedPhosphoOscillationConjecture` |
| [2n − 1 steady states for 3 and 4 sites](https://elie-baaklini.github.io/crnt-open-problems/p/n-site-bound-attained-small/) | proposed proof | `Crn.Problems.MultisiteBoundAttainedSmall` |
| [2n − 1 steady states for every number of sites](https://elie-baaklini.github.io/crnt-open-problems/p/n-site-bound-attained/) | proposed proof | `Crn.Problems.MultisiteBoundAttained` |
| [Boundedness Conjecture](https://elie-baaklini.github.io/crnt-open-problems/p/boundedness-conjecture/) | proposed proof | `Crn.Problems.BoundednessConjecture` |
| [Extended Permanence Conjecture](https://elie-baaklini.github.io/crnt-open-problems/p/extended-permanence-conjecture/) | proposed proof | `Crn.Problems.ExtendedPermanenceConjecture` |
| [Extended Persistence Conjecture](https://elie-baaklini.github.io/crnt-open-problems/p/extended-persistence-conjecture/) | proposed proof | `Crn.Problems.ExtendedPersistenceConjecture` |
| [Global Attractor Conjecture](https://elie-baaklini.github.io/crnt-open-problems/p/global-attractor-conjecture/) | proposed proof | `Crn.Problems.GlobalAttractorConjecture` |
| [Instability for large kinase amounts (mixed mechanism)](https://elie-baaklini.github.io/crnt-open-problems/p/mixed-phospho-instability-large-kinase/) | proposed proof | `Crn.Problems.MixedPhosphoInstabilityLargeKinase` |
| [Local stability does not imply global stability (mixed mechanism)](https://elie-baaklini.github.io/crnt-open-problems/p/mixed-phospho-local-not-global/) | proposed proof | `Crn.Problems.MixedPhosphoLocalNotGlobal` |
| [Multistationarity of networks with one-dimensional stoichiometric subspace](https://elie-baaklini.github.io/crnt-open-problems/p/rank-one-multistationarity/) | proposed proof | `Crn.Problems.RankOneMultistationarity` |
| [No endotactic system of order 3 explodes](https://elie-baaklini.github.io/crnt-open-problems/p/endotactic-explosive-order-three-no/) | proposed proof | `Crn.Problems.EndotacticExplosiveOrderThreeNo` |
| [No periodic orbit in a three-reaction planar network](https://elie-baaklini.github.io/crnt-open-problems/p/bbh-planar-no-periodic-orbit/) | proposed proof | `Crn.Problems.BBHPlanarNoPeriodicOrbit` |
| [Permanence Conjecture](https://elie-baaklini.github.io/crnt-open-problems/p/permanence-conjecture/) | proposed proof | `Crn.Problems.PermanenceConjecture` |
| [Persistence Conjecture](https://elie-baaklini.github.io/crnt-open-problems/p/persistence-conjecture/) | proposed proof | `Crn.Problems.PersistenceConjecture` |
| [Persistence Conjecture for three-dimensional stoichiometric subspace](https://elie-baaklini.github.io/crnt-open-problems/p/persistence-dim-three/) | proposed proof | `Crn.Problems.PersistenceDimThree` |
| [Persistence Conjecture, ω-limit form](https://elie-baaklini.github.io/crnt-open-problems/p/persistence-conjecture-strong/) | proposed proof | `Crn.Problems.StrongPersistenceConjecture` |
| [Positive Recurrence Conjecture](https://elie-baaklini.github.io/crnt-open-problems/p/positive-recurrence-conjecture/) | proposed proof | `Crn.Problems.PositiveRecurrenceConjecture` |
| [Positive Recurrence Conjecture, two species](https://elie-baaklini.github.io/crnt-open-problems/p/positive-recurrence-two-species/) | proposed proof | `Crn.Problems.PositiveRecurrenceTwoSpecies` |
| [Some endotactic system of order 3 explodes](https://elie-baaklini.github.io/crnt-open-problems/p/endotactic-explosive-order-three/) | proposed proof | `Crn.Problems.EndotacticExplosiveOrderThree` |
| [A positive steady state exists for some rates iff the network is consistent](https://elie-baaklini.github.io/crnt-open-problems/p/consistency-iff-steady-state/) | known | `Crn.Problems.ConsistencyIffSteadyState` |
| [Adding a dependent reaction preserves nondegenerate multistationarity](https://elie-baaklini.github.io/crnt-open-problems/p/inheritance-dependent-reaction/) | known | `Crn.Problems.InheritanceDependentReaction` |
| [Adding inflows and outflows preserves nondegenerate multistationarity](https://elie-baaklini.github.io/crnt-open-problems/p/inheritance-open-extension/) | known | `Crn.Problems.InheritanceOpenExtension` |
| [All positive equilibria of a complex-balanced system are complex-balanced](https://elie-baaklini.github.io/crnt-open-problems/p/horn-all-equilibria-cb/) | known | `Crn.Problems.AllEquilibriaComplexBalanced` |
| [At most 2n − 1 steady states in the n-site phosphorylation network](https://elie-baaklini.github.io/crnt-open-problems/p/n-site-upper-bound/) | known | `Crn.Problems.MultisiteUpperBound` |
| [Bistability of the dual futile cycle](https://elie-baaklini.github.io/crnt-open-problems/p/dual-futile-cycle-bistability/) | known | `Crn.Problems.DualFutileCycleBistability` |
| [Bounded trajectories are persistent when the stoichiometric subspace is two-dimensional](https://elie-baaklini.github.io/crnt-open-problems/p/persistence-dim-two-bounded/) | known | `Crn.Problems.PersistenceDimTwoBounded` |
| [Boundedness for two-species weakly reversible systems](https://elie-baaklini.github.io/crnt-open-problems/p/boundedness-two-species/) | known | `Crn.Problems.BoundednessTwoSpecies` |
| [Boundedness for weakly reversible networks with one linkage class](https://elie-baaklini.github.io/crnt-open-problems/p/wr-single-linkage-bounded/) | known | `Crn.Problems.BoundednessSingleLinkage` |
| [Complex balance forces weak reversibility](https://elie-baaklini.github.io/crnt-open-problems/p/cb-implies-weakly-reversible/) | known | `Crn.Problems.ComplexBalancedImpliesWeaklyReversible` |
| [Complex-balanced for all rates implies weakly reversible and deficiency zero](https://elie-baaklini.github.io/crnt-open-problems/p/deficiency-zero-converse/) | known | `Crn.Problems.DeficiencyZeroConverse` |
| [Complex-balanced points are equilibria](https://elie-baaklini.github.io/crnt-open-problems/p/cb-is-equilibrium/) | known | `Crn.Problems.ComplexBalancedIsEquilibrium` |
| [Concordant networks have at most one equilibrium per class](https://elie-baaklini.github.io/crnt-open-problems/p/concordance-uniqueness/) | known | `Crn.Problems.ConcordanceUniqueness` |
| [Deficiency Zero Theorem](https://elie-baaklini.github.io/crnt-open-problems/p/deficiency-zero-wr/) | known | `Crn.Problems.DeficiencyZeroTheorem` |
| [Deficiency one, one linkage class: a unique equilibrium per class](https://elie-baaklini.github.io/crnt-open-problems/p/deficiency-one-single-linkage/) | known | `Crn.Problems.DeficiencyOneSingleLinkage` |
| [Deficiency zero without weak reversibility: no positive equilibria](https://elie-baaklini.github.io/crnt-open-problems/p/deficiency-zero-not-wr/) | known | `Crn.Problems.DeficiencyZeroNotWeaklyReversible` |
| [Deficiency zero without weak reversibility: no positive periodic orbits](https://elie-baaklini.github.io/crnt-open-problems/p/deficiency-zero-no-cycle/) | known | `Crn.Problems.DeficiencyZeroNoPeriodicOrbit` |
| [Deficiency zero, no boundary equilibria: global stability](https://elie-baaklini.github.io/crnt-open-problems/p/deficiency-zero-no-boundary-equilibria/) | known | `Crn.Problems.DeficiencyZeroNoBoundaryEquilibria` |
| [Global Attractor Conjecture for strongly endotactic networks](https://elie-baaklini.github.io/crnt-open-problems/p/gac-strongly-endotactic/) | known | `Crn.Problems.GlobalAttractorStronglyEndotactic` |
| [Global Attractor Conjecture, single linkage class](https://elie-baaklini.github.io/crnt-open-problems/p/gac-single-linkage/) | known | `Crn.Problems.GlobalAttractorSingleLinkage` |
| [Global Attractor Conjecture, stoichiometric dimension ≤ 3](https://elie-baaklini.github.io/crnt-open-problems/p/gac-finrank-le-three/) | known | `Crn.Problems.GlobalAttractorConjectureFinrankLeThree` |
| [Horn–Jackson Lyapunov function decreases strictly off equilibria](https://elie-baaklini.github.io/crnt-open-problems/p/hj-lyapunov-strict/) | known | `Crn.Problems.HornJacksonLyapunovStrict` |
| [Horn–Jackson Lyapunov function is nonincreasing](https://elie-baaklini.github.io/crnt-open-problems/p/hj-lyapunov-nonincreasing/) | known | `Crn.Problems.HornJacksonLyapunov` |
| [Horn–Jackson theorem](https://elie-baaklini.github.io/crnt-open-problems/p/horn-jackson/) | known | `Crn.Problems.HornJackson` |
| [Identifiability of rate constants](https://elie-baaklini.github.io/crnt-open-problems/p/identifiability/) | known | `Crn.Problems.RateConstantIdentifiability` |
| [Jacobian criterion for injectivity of fully open networks](https://elie-baaklini.github.io/crnt-open-problems/p/jacobian-injectivity/) | known | `Crn.Problems.JacobianInjectivity` |
| [Many steady states in the n-site phosphorylation network](https://elie-baaklini.github.io/crnt-open-problems/p/n-site-lower-bound/) | known | `Crn.Problems.MultisiteLowerBound` |
| [Nondegenerately multistationary networks need r + s ≥ 4](https://elie-baaklini.github.io/crnt-open-problems/p/nondeg-multistationary-size/) | known | `Crn.Problems.NondegenerateMultistationarySize` |
| [Number of nondegenerate steady states of one-species networks](https://elie-baaklini.github.io/crnt-open-problems/p/one-species-T-alternating/) | known | `Crn.Problems.OneSpeciesNondegenerateCount` |
| [One reaction or one reversible pair is never multistationary](https://elie-baaklini.github.io/crnt-open-problems/p/one-reaction-not-multistationary/) | known | `Crn.Problems.OneReactionNotMultistationary` |
| [Permanence for weakly reversible networks with one linkage class](https://elie-baaklini.github.io/crnt-open-problems/p/wr-single-linkage-permanent/) | known | `Crn.Problems.PermanenceSingleLinkage` |
| [Persistence for two-species weakly reversible systems](https://elie-baaklini.github.io/crnt-open-problems/p/persistence-two-species/) | known | `Crn.Problems.PersistenceTwoSpecies` |
| [Persistence from siphons (Angeli–De Leenheer–Sontag)](https://elie-baaklini.github.io/crnt-open-problems/p/siphon-persistence/) | known | `Crn.Problems.SiphonPersistence` |
| [Positive equilibria of a complex-balanced system are log-linear](https://elie-baaklini.github.io/crnt-open-problems/p/hj-log-parametrization/) | known | `Crn.Problems.HornJacksonLogParametrization` |
| [Positive equilibria of complex-balanced systems are locally asymptotically stable](https://elie-baaklini.github.io/crnt-open-problems/p/hj-local-stability/) | known | `Crn.Problems.HornJacksonLocalStability` |
| [Product-form stationary distributions for complex-balanced systems](https://elie-baaklini.github.io/crnt-open-problems/p/product-form-stationary/) | known | `Crn.Problems.ProductFormStationary` |
| [Product-form stationary distributions imply complex balance](https://elie-baaklini.github.io/crnt-open-problems/p/product-form-converse/) | known | `Crn.Problems.ProductFormConverse` |
| [Sequestration networks are multistationary (odd n)](https://elie-baaklini.github.io/crnt-open-problems/p/sequestration-conjecture/) | known | `Crn.Problems.SequestrationConjecture` |
| [Sequestration networks with three species are multistationary](https://elie-baaklini.github.io/crnt-open-problems/p/sequestration-n3/) | known | `Crn.Problems.SequestrationThree` |
| [Shinar–Feinberg absolute concentration robustness](https://elie-baaklini.github.io/crnt-open-problems/p/shinar-feinberg-acr/) | known | `Crn.Problems.ShinarFeinbergACR` |
| [Small bimolecular networks are not nondegenerately multistationary](https://elie-baaklini.github.io/crnt-open-problems/p/bimolecular-small-not-multistationary/) | known | `Crn.Problems.BimolecularSmallNotMultistationary` |
| [Solutions of complex-balanced systems exist for all time](https://elie-baaklini.github.io/crnt-open-problems/p/cb-global-existence/) | known | `Crn.Problems.ComplexBalancedGlobalExistence` |
| [Strongly endotactic networks are permanent](https://elie-baaklini.github.io/crnt-open-problems/p/strongly-endotactic-permanent/) | known | `Crn.Problems.StronglyEndotacticPermanent` |
| [The deficiency is nonnegative](https://elie-baaklini.github.io/crnt-open-problems/p/deficiency-nonneg/) | known | `Crn.Problems.DeficiencyNonneg` |
| [The nonnegative orthant is forward invariant](https://elie-baaklini.github.io/crnt-open-problems/p/nonnegative-orthant-invariant/) | known | `Crn.Problems.NonnegativeOrthantInvariant` |
| [The positive orthant is forward invariant](https://elie-baaklini.github.io/crnt-open-problems/p/positive-orthant-invariant/) | known | `Crn.Problems.PositiveOrthantInvariant` |
| [Trajectories of complex-balanced systems are bounded](https://elie-baaklini.github.io/crnt-open-problems/p/cb-bounded/) | known | `Crn.Problems.ComplexBalancedBounded` |
| [Trajectories stay in their stoichiometric compatibility class](https://elie-baaklini.github.io/crnt-open-problems/p/trajectory-in-stoich-class/) | known | `Crn.Problems.TrajectoryInStoichClass` |
| [Two-species endotactic systems are permanent](https://elie-baaklini.github.io/crnt-open-problems/p/two-species-endotactic-permanent/) | known | `Crn.Problems.TwoSpeciesEndotacticPermanent` |
| [Two-species endotactic systems are persistent and bounded](https://elie-baaklini.github.io/crnt-open-problems/p/two-species-endotactic-persistent/) | known | `Crn.Problems.TwoSpeciesEndotacticPersistent` |
| [Under formal balance, detailed balance equals complex balance](https://elie-baaklini.github.io/crnt-open-problems/p/formal-balance-db-iff-cb/) | known | `Crn.Problems.FormalBalanceDetailedIffComplex` |
| [Unique steady state of the mixed-mechanism network](https://elie-baaklini.github.io/crnt-open-problems/p/mixed-phospho-unique-steady-state/) | known | `Crn.Problems.MixedPhosphoUniqueSteadyState` |
| [Weak reversibility means every linkage class is strongly connected](https://elie-baaklini.github.io/crnt-open-problems/p/wr-iff-linkage-strongly-connected/) | known | `Crn.Problems.WeaklyReversibleIffStronglyConnected` |
| [Weakly reversible networks are endotactic](https://elie-baaklini.github.io/crnt-open-problems/p/wr-implies-endotactic/) | known | `Crn.Problems.WeaklyReversibleImpliesEndotactic` |
| [Weakly reversible systems have a positive equilibrium in every class](https://elie-baaklini.github.io/crnt-open-problems/p/weak-reversibility-existence/) | known | `Crn.Problems.WeaklyReversibleExistence` |
| [Which one-species networks are multistationary](https://elie-baaklini.github.io/crnt-open-problems/p/one-species-classification/) | known | `Crn.Problems.OneSpeciesMultistationarity` |
| [Which two-reaction networks are multistationary](https://elie-baaklini.github.io/crnt-open-problems/p/two-reaction-multistationarity/) | known | `Crn.Problems.TwoReactionMultistationarity` |

## Review

- Definitions: [`Crn/ReactionNetworks.lean`](Crn/ReactionNetworks.lean) (core: mass-action
  kinetics, stoichiometric subspace, complex balance, weak reversibility),
  [`Structure.lean`](Crn/Structure.lean), [`Dynamics.lean`](Crn/Dynamics.lean),
  [`Stochastic.lean`](Crn/Stochastic.lean), [`Families.lean`](Crn/Families.lean),
  [`Endotactic.lean`](Crn/Endotactic.lean),
  [`StochasticDynamics.lean`](Crn/StochasticDynamics.lean) and
  [`Stability.lean`](Crn/Stability.lean). Each header lists the modelling choices a
  reviewer should check.
- [`Crn/Sanity*.lean`](Crn/Sanity.lean) prove facts the definitions must satisfy, for
  example that A ⇌ B is weakly reversible and A → B is not, and that the hypotheses of the
  Global Attractor Conjecture can all hold at once.
- [`REVIEWING.md`](REVIEWING.md) says what to check and how to send notes.
- [`REVIEW.md`](REVIEW.md) lists open questions about faithfulness to the literature.
- [`CHANGES.md`](CHANGES.md) logs every change to a statement and why it keeps the
  mathematical meaning.
- Each metadata file records `statement_reviewed_by_expert` and `citation_verified_by_expert`.


## Submitting a proof

1. Copy the challenge, e.g. `Challenges/GlobalAttractorConjecture.lean`, to
   `Solutions/global-attractor-conjecture/<your-name>.lean`.
2. Replace the `sorry`. Imports and lemmas may be added; the theorem stays as given:

   ```lean
   theorem solution : Crn.Problems.GlobalAttractorConjecture := by
     ...
   ```

3. Run the checker (below), then open a pull request that adds only that file.

A solution is accepted if and only if

- (a) it builds against the pinned toolchain and Mathlib (`lean-toolchain`, `lake-manifest.json`);
- (b) `solution` has type exactly `Crn.Problems.<Name>`; restatements, even definitionally
  equal ones, are rejected;
- (c) it uses no `sorry` or `admit` and no axioms beyond `propext`, `Classical.choice` and
  `Quot.sound` (so no new `axiom`s and no `native_decide`), and it replays in the kernel.

The pull-request check takes the statements and the checker from `main`, never from the
pull request.

## Checker

Requires Linux, [bubblewrap](https://github.com/containers/bubblewrap) (`bwrap` on `PATH`),
Python 3 and [elan](https://github.com/leanprover/elan). Run as an ordinary user.

```sh
lake exe cache get
python3 scripts/check_solution.py global-attractor-conjecture \
    Solutions/global-attractor-conjecture/alice.lean
```

Exit code 0 means accepted, 1 rejected, 2 the check could not run. The script wraps
`lake comparator`: it builds the solution in a sandbox without network access, compares
its statement with the challenge after export, checks axioms and replays the proof in the
kernel. It refuses to run if the statements, challenges or build files have uncommitted
changes.

## Website

`site/` generates the static site from this repository, so the site cannot drift from the
statements. `.github/workflows/pages.yml` publishes it to GitHub Pages on every push to
`main` when the repository variable `ENABLE_PAGES` is `true`.

```sh
python3 site/build.py                  # writes _site/
python3 site/test_site.py              # links, and briefs quoting the Lean files verbatim
python3 -m http.server -d _site 8000
```

## Layout

```
Crn/ReactionNetworks.lean      core definitions
Crn/{Structure,Dynamics,Stochastic,Families,Endotactic,StochasticDynamics,Stability}.lean
                               further definitions
Crn/Sanity*.lean               proved sanity checks of the definitions
Crn/Problems/*.lean            one `def … : Prop` per problem
Challenges/*.lean              `theorem solution : Crn.Problems.<Name> := sorry`
problems/*.json                metadata
Solutions/<id>/*.lean          accepted solutions
scripts/check_solution.py      the checker
tests/                         submissions that test the checker
audit/OriginalStatements.lean  checks the original statements against their first drafts
site/                          site generator, content, styles, fonts, tests
```

## Development

```sh
lake build                          # no warnings
lake build Challenges               # only the intended `sorry` warnings
lake env lean audit/OriginalStatements.lean
python3 tests/run_checker_tests.py  # a few minutes
```

Lean `v4.37.0-rc1`, Mathlib `v4.37.0-rc1`.

## Contributors

See [`CONTRIBUTORS.md`](CONTRIBUTORS.md).

## Licence

Apache License 2.0 ([`LICENSE`](LICENSE)). Fonts in `site/static/fonts/` keep their own
licences (SIL OFL 1.1 and the Bitstream Vera licence). Accepted solutions are credited to
the GitHub account that submitted them.
