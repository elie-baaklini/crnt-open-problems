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
