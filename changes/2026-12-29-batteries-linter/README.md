# Batteries Linter Migration

Record begun 2026-12-29. Observation, not approval: the edits described here
were uncommitted when they were observed.

## Purpose

Replace the deprecated `Batteries.Tactic.Lint` in the lint drivers, show that
the linters detect violations, and give the other repositories one way to migrate.

## Scope

- `mathlib-mini`: `lint/MathlibMiniLint.lean`.
- `se-theory-persistence`: `lint/SELint.lean`.

No other repository was changed. The others were migrated in temporary clones only.

## Snapshots

| File | ID | Observed |
| ---- | -- | -------- |
| `snapshots/2026-12-29-02a-relation-module.json` | `sha256:5300ba7d128549a3e38194f05e0abad9ad5a0ef81043f0a158c24c39284be441` | Relation module added, lint drivers not yet migrated |
| `snapshots/2026-12-29-02b-batteries-linter.json` | `sha256:9d85eb2e2aeb621d878f4327e96416e7b9d02548cae24b0548208f086880e58d` | Lint drivers migrated |

The relation module was added to `mathlib-mini` after snapshot 02 and before
this change. Snapshot 02a separates the two. Number 03 stays reserved for the
state after the relations move.

Snapshot 02a is a reconstruction. It was taken after the lint edits, on a
workspace where `during/evidence/prelint.py` had put back the earlier lint
drivers and changelog text. All other files are the working files.
Each snapshot was taken twice, and the two copies were identical.

| Comparison | Files that differ |
| ---------- | ----------------- |
| 02 to 02a | The relation modules, their tests, the compatibility module, and the files in `mathlib-mini` that list or describe them |
| 02a to 02b | The two lint drivers and the two changelogs |

The `mathlib-mini` changelog in 02b also has the entry for scoped set-builder
notation. That notation was already on main, so only its description is new.

## Commands

```shell
reactive-research impact ID --snapshot SNAPSHOT_02A --format text --output before/impact-ID.md
reactive-research impact ID --from-snapshot SNAPSHOT_02A --to-snapshot SNAPSHOT_02B --format text --output after/impact-ID-02a-to-02b.md
```

Each report was also saved with `--format json`.
Reports are kept exactly as produced.

## Tool and Workspace

The Reactive Research version, scope, workspace script, and source revisions
are those listed in `changes/2026-12-29-lean-4.37.1-upgrade/README.md`.
The revisions were compared again before these snapshots and had not changed.
