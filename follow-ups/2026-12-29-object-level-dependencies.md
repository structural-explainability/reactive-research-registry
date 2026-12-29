# Missing Object-Level Dependency Predictions

Research task, recorded 2026-12-29. Not started.

## Question

What would it take to predict which definitions and theorems are affected
when one definition changes?

## Observation

The impact reports for `PS.TYPE.REACH` and `PS.TYPE.GENERATED` list no
obligations. The graph records where Persistence defines and cites them, and
has no edges from the definitions and theorems that use them. In the
rehearsal, three `Generated` case lines failed in each of two other repositories.
The repository-level report named both repositories, among 10.

Evidence: `changes/2026-12-29-persistence-relations-to-mathlib-mini/before/`
and `during/2026-12-29-effects.md` in the same folder.

## Done When

- A source for use relations is chosen, for example the compiled Lean environment, with its limits stated.
- For this change, the prediction is compared with the lines that failed, including false predictions.
