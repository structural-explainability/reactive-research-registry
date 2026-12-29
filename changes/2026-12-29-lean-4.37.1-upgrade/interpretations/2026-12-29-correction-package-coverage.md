# Correction: What Is Read in Nested Packages

2026-12-29. Corrects two sentences under "Missed" in
`2026-12-29-lean-4.37.1-upgrade.md`, which is unchanged.

| It says | More precisely |
| ------- | -------------- |
| The tool does not read `compatibility/lakefile.toml`, "so Mathlib is not in the graph" | Mathlib is in the graph, as an unresolved dependency of `se-verification-self-similarity`, whose root `lakefile.toml` names it. `mathlib-mini` has no relation to it |
| "The `lint/` package is not read either" | Every file in `lint/` and `compatibility/` is hashed, so edits are detected. The dependencies they declare are not read |

The conclusion is the same: the compatibility break, the missing Batteries
tag, and the deprecation were not predicted.
