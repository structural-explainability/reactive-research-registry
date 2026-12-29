# Interpretation: Persistence Relations to Mathlib Mini

2026-12-29. Written after snapshot 03. The edits in Persistence were uncommitted.

## Preserved

| What | Established by |
| ---- | -------------- |
| Names and research IDs, including `PS.TYPE.REACH`, `PS.TYPE.GENERATED`, and `PS.DEF.SYMM_STEP` | Inspection of the tables; test: strict reference validation, and the same 924 declarations in snapshots 02 and 03 |
| Which pairs are related | Proof: `evidence/OldNewClosures.lean`, for every type and every relation, against both released versions, with no axioms |
| Agreement with Mathlib | Proof: the compatibility package of `mathlib-mini` v0.3.0, against Mathlib v4.37.1 |
| The type of every remaining Persistence declaration | Test: comparison of the compiled declarations |
| Names, arguments, and dot notation of the rules | Test: `SETest/Persistence/Generated.lean` |
| Permitted axioms | Axiom audit |
| Results of the bounded models | Test: Alloy, Refinery, and Z3, 0 failures. The models are separate encodings, so they do not depend on this change |

## Changed

- **Proof and induction behavior.** `Reach` and `Generated` are no longer
  inductive types of Persistence. Cases on `Generated` take the related elements
  first, and 20 generated names such as `Generated.rec` are gone.
  Cases on `Reach` did not change.
- **Ownership.** `mathlib-mini` owns the definitions of the closures. Persistence
  owns its names, its research IDs, and the theorems stated with them.
- **Attribution.** The module in `mathlib-mini` keeps the copyright, author, and
  license notice of the Mathlib file it was adapted from, and says it was modified.
  Persistence says where its definitions come from.
- **What the documentation means.** The descriptions in the reference tables are
  still true. The capability map said that Persistence owns the definition
  `Generated`. That became false, and the map now gives the name to Persistence
  and the definition to `mathlib-mini`. The generated reading of `SymmStep` is
  less clear than before.

## Predicted and Found

- The reports named `se-theory-individuation`, `se-theory-transformation-persistence`,
  and `se-theory-structural-assurability`. These are the three repositories
  that need source changes when they move to the new versions.
- The report for `mathlib-mini` listed Persistence as a mechanical candidate,
  because its pin was behind. After the move that entry is gone,
  and the 84 obligations are 83.

## Predicted but Not Affected

The other repositories that were built, seven in all, passed without source
changes. The reports gave no way to tell them from the three above.

## Missed

- **The cause.** No report mentioned constructor arguments, induction, or notation scope.
- **The objects.** The reports for `PS.TYPE.REACH` and `PS.TYPE.GENERATED` list no
  obligations, before or after, although other definitions, theorems, and
  repositories depend on both.
- **The new relation.** The graph has the same 2522 relations before and after.
  It does not record that `Generated` is now defined by a `mathlib-mini` closure.
- **The capability map, the reference tables, and the readings.** Nothing predicted
  that a sentence, three table entries, and three readings would have to change
  or would change.

## A Property of the Comparison

Between snapshots 02 and 03, 33 research objects of Persistence differ. Only
three of them have a changed definition: `Reach`, `Generated`, and `SymmStep`.
The other 30 are in the same four files. The `content_digest` of an object is
the digest of its file, so every object in an edited file is reported as changed.

This also limits what the interpretation of the Lean upgrade says about that
field. An equal digest shows that the content is the same. A different digest
does not show that the object changed.

## Not Checked

- A released Persistence that contains the move, and consumers built against it.
- GitHub Actions for Persistence, because nothing was committed.
- The change to the capability map in a snapshot. The workspace observes that
  repository at its last commit, and the edit is not committed.
- `se-verification-self-similarity`, which uses earlier releases of the theories.
