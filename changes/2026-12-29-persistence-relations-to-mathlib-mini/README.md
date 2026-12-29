# Persistence Relations to Mathlib Mini

Record begun 2026-12-29 and completed the same day.
`mathlib-mini` v0.3.0 is released. The edits in Persistence were uncommitted
when they were observed. Observation, not approval.

## Purpose

Move the standard closures of a relation from `se-theory-persistence` to
`mathlib-mini`, keep Persistence's names and research IDs, and compare what
our tools predict with what the move touches.

## Scope

- `mathlib-mini`: add `ReflTransGen`, `SymmGen`, and `EqvGen`, with proofs of agreement with Mathlib.
- `se-theory-persistence`: make `Reach`, `SymmStep`, and `Generated` aliases of them.
- `Dynamics` and `freeDynamics` stay in Persistence.

## Snapshots

| File | ID | Observed |
| ---- | -- | -------- |
| `snapshots/2026-12-29-02-lean-4.37.1.json` | `sha256:93739946b1397699d48c11983a3dd3fb7d70a6a62b3580b8246dfa1306bd1124` | Before any relation edits |
| `snapshots/2026-12-29-03-relations-moved.json` | `sha256:511203430d01b0da69eccad08ed87be24215f1ed7a2d1aae2c1119c040128fbd` | After the move |

## Commands

```shell
reactive-research impact ID --snapshot SNAPSHOT_02 --format text --output before/impact-ID.md
reactive-research impact ID --from-snapshot SNAPSHOT_02 --to-snapshot SNAPSHOT_03 --format text --output after/impact-ID-02-to-03.md
```

`ID` was `PS.TYPE.REACH`, `PS.TYPE.GENERATED`, `se-theory-persistence`, and `mathlib-mini`.
Each report was also saved with `--format json`.
Reports are kept exactly as produced.

## Tool and Workspace

- Reactive Research `0.4.1.dev1+gd7c2aaa7e` (commit `d7c2aaa`), Python 3.15.0, uv 0.14.0.
- The observed workspace is a folder of clones outside this registry, one per
  repository below, each at the revision shown.
  It is needed because `mathlib-mini` is not in the folder that holds the
  Structural Explainability repositories, and this registry is.
- `mathlib-mini` and `se-theory-persistence` also carry their uncommitted
  working files, because the edits are observed before they are committed.
  Uncommitted files in the other repositories are not observed.
- The script that builds the workspace is
  `changes/2026-12-29-lean-4.37.1-upgrade/during/evidence/sync-workspace.sh`.
- Scope: public repositories that mention Persistence or Mathlib Mini, the
  other theory repositories, and `se-explore-jigsaw`, which shares their Lean setup.
  `se-pilot-executable-identity-obligations` mentions Persistence but has no
  commits, so it is not included.

### Source Revisions

These are the revisions at snapshot 02. At snapshot 03 only `mathlib-mini`
differed. It was committed at `86202540e81b`, tagged v0.3.0.

| Repository | Revision |
| ---------- | -------- |
| `.github/` | `64fd4b9ac1e5` |
| `mathlib-mini/` | `02b917ab13a7` |
| `paper-210-operational-identity/` | `bd9989162276` |
| `reactive-research/` | `d7c2aaa7ebd8` |
| `se-explore-jigsaw/` | `524ef2f7bf14` |
| `se-explore-sbom/` | `86ccfc9eb0a2` |
| `se-identity-ops/` | `17bbc2b8add6` |
| `se-illuminator-partial-evidence/` | `b2762e2e92cc` |
| `se-leanguish-kit/` | `76b76f50ff38` |
| `se-manifest-schema/` | `7bae80045366` |
| `se-pilot-identity-preservation-supply-chain-software/` | `86fd0e71d4a6` |
| `se-theory-common-ground/` | `55afdfd09346` |
| `se-theory-coreference/` | `c5537923dd54` |
| `se-theory-identity-regimes/` | `f66271c484ef` |
| `se-theory-individuation/` | `603f87033764` |
| `se-theory-interpretive-kernel/` | `6b71e8ea11f5` |
| `se-theory-neutral-substrate/` | `38018de57a88` |
| `se-theory-operational-identity/` | `fae59ae3433e` |
| `se-theory-persistence/` | `92cfdc0913ee` |
| `se-theory-reference-kit/` | `f988f2553942` |
| `se-theory-structural-assurability/` | `e462060f328a` |
| `se-theory-structural-explainability/` | `aa7ef1bb2917` |
| `se-theory-transformation/` | `0a37be272e33` |
| `se-theory-transformation-persistence/` | `a8fea2696795` |
| `se-verification-operational-identity/` | `063e004fedc7` |
| `se-verification-self-similarity/` | `6416f2d25c45` |
