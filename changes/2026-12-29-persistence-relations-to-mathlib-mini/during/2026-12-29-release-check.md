# Persistence Release Check

Continues `2026-12-29-move.md`, which is unchanged. It covers what that record
and the interpretation listed as not checked, because Persistence had no release then.

## Release

Persistence v0.11.0, commit `0c3067e4899dc080d823d144f8bc9fbe10a57fd2`.
Its workflows for Lean, formal models, Python, SBOM, and documentation passed on that
commit before it was tagged.

Its Lean sources are the same as those observed in snapshot 03. The release also
sets the version and date, and updates `uv.lock` and one pinned GitHub Action.

## Dependents

Each repository that depends on Persistence was built again in a temporary clone,
with Persistence v0.11.0 and `mathlib-mini` v0.3.0 from their released tags, on Lean v4.37.1.
Each ran `lake build --wfail`, `lake test`, and `lake lint`, and passed without warnings.

- se-theory-coreference
- se-theory-identity-regimes
- se-theory-individuation, with its patch
- se-theory-operational-identity
- se-theory-transformation-persistence, with its patch
- se-identity-ops
- se-theory-structural-explainability

Neutral Substrate, Transformation, Structural Assurability, Identity Regimes, and
Operational Identity were still local copies where another repository depends on
them, because their upgrades are not released.

## Still Not Checked

- The capability map change in a snapshot.
- `se-verification-self-similarity` against the released tag. It was tried
  with the same Lean sources of Persistence, as a local copy.
