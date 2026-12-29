# Interpretation: Batteries Linter Migration

2026-12-29. Written after snapshot 02b.

## Preserved

| What | Established by |
| ---- | -------------- |
| Every definition, statement, and proof in both repositories | Inspection: only the lint drivers and changelogs differ between 02a and 02b |
| The list of linters in each driver | Inspection |
| Every violation the old driver reported | Test: planted violations |

## Changed

- The drivers import `Batteries.Linter`, so `lake lint` gives no warning.
- The linters now check theorem proofs and bodies that are not exposed.

## Predicted and Found

None. Neither change affects a consumer, because a lint driver is not part of
the package that consumers import.

## Predicted but Not Affected

- For `mathlib-mini`, 84 obligations on 15 repositories.
- For `se-theory-persistence`, 45 obligations on 10 repositories.

These are the counts reported for the Lean upgrade. The report does not
distinguish a change to a lint driver from a change to a theorem.

## Missed

- The 14 other repositories that use the deprecated import. They share a
  convention, not a declared relation, so nothing in the graph connects them.
- The skipped declarations. No tool reported them before the planted violations.

## Not Checked

- `se-verification-self-similarity`, beyond applying the script.
- GitHub Actions, because nothing was committed.
