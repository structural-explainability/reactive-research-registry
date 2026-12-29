# Working State and Object-Level Change

Research task, recorded 2026-12-29. Not started.

## Question

How should a comparison tell a changed research object from an unchanged
object in a repository that has other uncommitted edits?

## Observation

From snapshot 01 to 02, all 179 Persistence objects differ. The only field that
differs is `state`, from `committed` to `working`. Their content digests are equal.
From 02a to 02b, where the repository was already in a working state, a further
edit changed no object.

Evidence: `changes/2026-12-29-lean-4.37.1-upgrade/interpretations/2026-12-29-lean-4.37.1-upgrade.md`
and the four snapshots of 2026-12-29.

## Done When

- The two meanings, "content changed" and "observed in an uncommitted repository", are defined separately.
- Comparing snapshots 01 and 02 gives an answer for each of the 179 objects that agrees with inspection.
