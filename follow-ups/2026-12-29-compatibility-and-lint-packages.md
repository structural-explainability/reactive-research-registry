# Observation Coverage of Compatibility and Lint Packages

Research task, recorded 2026-12-29. Not started.

## Question

Should the packages in `compatibility/` and `lint/` be observed as packages,
with their own dependencies?

## Observation

A snapshot records a hash of every file in these folders, so an edit there is
detected as a change to the repository. The dependencies declared in their
`lakefile.toml` files are not read. Batteries is therefore not in the graph, and
`mathlib-mini` has no relation to Mathlib. These effects were not predicted:

- the compatibility package broke when Mathlib's `Set` became a structure;
- Batteries has no v4.37.1 tag;
- 16 repositories share a deprecated Batteries import.

Evidence: `changes/2026-12-29-lean-4.37.1-upgrade/interpretations/2026-12-29-lean-4.37.1-upgrade.md`
and `changes/2026-12-29-batteries-linter/during/2026-12-29-effects.md`.

## Done When

- It is decided whether nested packages are separate nodes or part of their repository.
- For the three effects above, it is stated which ones the chosen design would predict.
