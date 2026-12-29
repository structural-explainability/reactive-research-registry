# Lean 4.37.1 Upgrade

Record begun 2026-12-29. Observation, not approval: the edits described here
were uncommitted when they were observed.

## Purpose

Upgrade Lean without changing any mathematics, and compare what
Reactive Research predicts with what the upgrade touches.

## Scope

- `mathlib-mini`: the library, `compatibility/`, and `lint/`, from Lean v4.34.0 to v4.37.1.
- `se-theory-persistence`: the library and `lint/`, from Lean v4.35.0 to v4.37.1.

No other repository was changed.

## Snapshots

| File | ID | Observed |
| ---- | -- | -------- |
| `snapshots/2026-12-29-01-lean-4.35.0.json` | `sha256:ce7b1d880ccf57aadaf982699c958fe7e0e0ed045bcb1334b2751b013ecf9122` | Before the upgrade |
| `snapshots/2026-12-29-02-lean-4.37.1.json` | `sha256:93739946b1397699d48c11983a3dd3fb7d70a6a62b3580b8246dfa1306bd1124` | After both repositories passed |

Snapshot 01 is named for the version of the theories.
In that snapshot `mathlib-mini` was on v4.34.0.
Each snapshot was taken twice, and the two copies were identical.

## Commands

Run from the folder that holds the workspace `ws`:

```shell
bash sync-workspace.sh ws
reactive-research snapshot --path ws --format json --output SNAPSHOT
reactive-research impact ID --snapshot SNAPSHOT_01 --format text --output before/impact-ID.md
reactive-research impact ID --from-snapshot SNAPSHOT_01 --to-snapshot SNAPSHOT_02 --format text --output after/impact-ID-01-to-02.md
```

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
