# Changes to the problem file and project setup

Every change to `Crn/ReactionNetworks.lean` relative to the original draft is logged here,
with the reason. None of them changes the mathematical meaning of any statement.

## Phase 1: getting it to compile

The original draft compiled unchanged against Mathlib `v4.37.0-rc1` (Lean `v4.37.0-rc1`).
The only output beyond the 5 intended `sorry` warnings was linter noise, removed as follows.

### `Crn/ReactionNetworks.lean`

- **Removed `[DecidableEq S]` from the section `variable` line** (line 51).
  - Before: `variable {S R : Type*} [Fintype S] [DecidableEq S] [Fintype R]`
  - After:  `variable {S R : Type*} [Fintype S] [Fintype R]`
  - Why: no definition or statement uses it (the linter `unusedDecidableInType` flagged it on
    all 5 theorems). The `if N.src r = y` tests in `IsComplexBalanced` compare functions
    `S → ℕ`, which only need `Fintype S` and decidable equality on `ℕ`.
  - Meaning: unchanged. `DecidableEq S` is a subsingleton and appeared in no hypothesis or
    conclusion, so each theorem with the extra argument is equivalent to the one without.
    Leaving it in would force every solution to carry an unused instance argument.

### Project configuration (`lakefile.toml`, not the statements)

- Mathlib is required by its git URL at tag `v4.37.0-rc1`
  (commit `31ce06eaadf4a200c0e1407c5f10953cf606b8f8`) instead of through the Reservoir
  registry, which is unreachable from the build machine. Same pinned version.
- `allowNonModules = true`: silences Lake's suggestion to convert the file to the new
  `module` system. Converting would change declaration visibility rules; not needed.
- `weak.linter.style.header = false`: Mathlib's copyright-header style check, which is
  Mathlib-specific.

## Phase 3: one `def … : Prop` per problem

The five `theorem … := by sorry` statements were moved out of `Crn/ReactionNetworks.lean`
into `Crn/Problems/<Name>.lean`, each as a `def <Name> : Prop`. The file keeps the
definitions, the `reversibleAB` example and the modelling-choices header; the problem
table moved to `problems/*.json` and `README.md`.

| Original theorem | New Prop |
|---|---|
| `CRN.horn_jackson` | `Crn.Problems.HornJackson` |
| `CRN.gac_finrank_le_three` | `Crn.Problems.GlobalAttractorConjectureFinrankLeThree` |
| `CRN.global_attractor_conjecture` | `Crn.Problems.GlobalAttractorConjecture` |
| `CRN.persistence_conjecture` | `Crn.Problems.PersistenceConjecture` |
| `CRN.boundedness_conjecture` | `Crn.Problems.BoundednessConjecture` |

How the text changed, and why the meaning did not:

- The theorem's arguments became `∀` binders. `S` and `R` stay universe-polymorphic
  (`Type u`, `Type v`, as `Type*` was), and `[Fintype S] [Fintype R]` are kept.
- Named hypotheses such as `(hk : ∀ r, 0 < k r)` became plain implications
  (`(∀ r, 0 < k r) → …`). Lean's unused-variable linter flags names that a `def` body never
  uses, and in a `Prop` the name carries no meaning.
- Machine-checked: `audit/OriginalStatements.lean` copies the five original statements
  verbatim (with the Phase 1 removal of `[DecidableEq S]`) and proves each one is
  equivalent to its new Prop by `Iff.rfl`, i.e. they are *definitionally the same
  proposition*. Run it with `lake env lean audit/OriginalStatements.lean`. Against the
  original draft including `[DecidableEq S]`, the equivalence also holds (proved
  separately with `classical`).

`Crn/Sanity.lean`: two doc comments now refer to `Crn.Problems.GlobalAttractorConjecture`
instead of the old theorem name. No proof changed.

`Crn.Problems.TestProblem` (`∀ a b : ℕ, a + b = b + a`) was added for testing the checker.
It is not a real problem.

## November 2026 expansion: 64 new problems

No existing statement or definition was changed. `Crn/ReactionNetworks.lean` is unchanged.
New definition files: `Crn/Structure.lean`, `Crn/Dynamics.lean`, `Crn/Stochastic.lean`,
`Crn/Families.lean`, `Crn/Endotactic.lean`, each with a fully proved `Crn/Sanity*.lean`
file. The site and the agent briefs now quote all definition and sanity files; the
definitions page explains every new definition.

One statement was reworded before it was first committed, without changing its meaning:
in `two-reaction-multistationarity` the bound variable `λ` (a Lean keyword) is named `l`.

## December 2026: status corrections

`sequestration-conjecture` is now `known`, not `open`. X. Tang and J. Wang, "Bistability of
sequestration networks" (DCDS-B, doi:10.3934/dcdsb.2020165; arXiv:1906.00162), prove it.
The Lean statement is unchanged.

`boundedness-conjecture`, `persistence-conjecture`, `persistence-conjecture-strong`,
`persistence-dim-three`, `permanence-conjecture`, `extended-persistence-conjecture` and
`extended-permanence-conjecture` are now `proposed proof`, not `open`: proofs are claimed in
OpenAI's openai/math family 149 (September and October 2026) and in Mislan's Hexagon preprint
2610.00321 (October 2026). None is refereed. The Lean statements are unchanged.

## December 2026: six new problems

New definition file `Crn/StochasticDynamics.lean` with proved sanity checks
(`Crn/SanityStochasticDynamics.lean`), and a new network `bbhPlanar` in
`Crn/Families.lean`. No existing statement or definition changed. The reviewer note of
`n-site-bound-attained-small` now points to the new general problem `n-site-bound-attained`.

## December 2026: stability and oscillation problems

New definition file `Crn/Stability.lean` with proved sanity checks
(`Crn/SanityStability.lean`), and a new network `mixedPhospho` in `Crn/Families.lean` (its
sanity file now also imports `Crn/Structure.lean`, for the conservation-law checks). Five new
problems; no existing statement or definition changed.

## December 2026: Left to Solve proof of the order-3 explosion question

`endotactic-explosive-order-three-no` and `endotactic-explosive-order-three` are now
`proposed proof`, not `open`. On 26 December 2026 Left to Solve accepted a Lean proof, written
with an AI agent, that no endotactic stochastic mass-action system of order at most 3 explodes
(lefttosolve2/open-math-agents PR 375781). It is checked against Left to Solve's statement, not
ours, and is not refereed. The Lean statements are unchanged.
