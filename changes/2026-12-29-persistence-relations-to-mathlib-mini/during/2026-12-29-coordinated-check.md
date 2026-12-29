# Coordinated Check of the Downstream Fixes

Adds to `2026-12-29-effects.md`, which is unchanged. Made in temporary clones.
No repository named here was edited.

## Fixes

| Repository | Fix | Patch |
| ---------- | --- | ----- |
| se-theory-structural-assurability | `open scoped MathlibMini` in 13 files | `evidence/structural-assurability.patch` |
| se-theory-individuation | 3 case lines in `BoundaryCompatibility.lean` | `evidence/individuation.patch` |
| se-theory-transformation-persistence | 3 case lines in `Observer.lean` | `evidence/transformation-persistence.patch` |

The earlier record counts 9 failing modules in Structural Assurability. The
other 4 files use the same notation, but the build stopped before it reached them.

The Structural Assurability patch also builds and passes its tests with
`mathlib-mini` v0.2.0, so it does not have to wait for a release.
The other two patches go with the Persistence release that contains the move.

## Results

All on Lean v4.37.1, with the working files of `mathlib-mini` and with
Persistence as rehearsed (`evidence/persistence-rehearsal.patch`).
Each ran `lake build --wfail`, `lake test`, and `lake lint` with the migrated
driver, and each passed without warnings.

| Repository | Depends on |
| ---------- | ---------- |
| se-theory-persistence | mathlib-mini |
| se-theory-structural-assurability | mathlib-mini |
| se-theory-identity-regimes | Persistence, Neutral Substrate |
| se-theory-operational-identity | Persistence |
| se-theory-individuation | mathlib-mini, Persistence, Neutral Substrate |
| se-theory-transformation-persistence | Persistence, Transformation |
| **se-theory-structural-explainability** | **All of Persistence, Structural Assurability, Identity Regimes, Operational Identity, and Neutral Substrate**, 257 jobs |

Structural Explainability needed no source changes. Every dependency came from
the coordinated clones, so none was the older released version.

## Not Checked

- Released versions. The check should be repeated when each dependency has a tag.
- `leanchecker` and the axiom audit for Structural Explainability. Its release
  procedure skips both, because several packages share the `SE` module root.
