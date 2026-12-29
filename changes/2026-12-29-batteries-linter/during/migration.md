# Migrating a Lint Driver

For a repository that still imports `Batteries.Tactic.Lint`.
Do it together with the move to Lean v4.37.1. The linter names that the new
driver uses were checked with Batteries v4.37.0 only.

1. Set `leanprover/lean4:v4.37.1` in `lean-toolchain` and `lint/lean-toolchain`.
2. Set Batteries to `v4.37.0` in `lint/lakefile.toml`.
3. Run the script. It changes only the lint driver, and running it again changes nothing.

   ```shell
   uv run --no-project python migrate_lint.py PATH_TO_REPOSITORY
   ```

4. Build, test, and lint. There should be no warnings.

   ```shell
   lake update
   lake build --wfail
   lake test
   cd lint
   lake update
   lake lint
   ```

5. Check detection. Add a theorem with an unused argument to any module other
   than the root, run `lake lint` again, and confirm that it fails and names
   the theorem. Then remove the theorem.

   ```lean
   theorem planted (n m : Nat) : n + 0 = n := rfl
   ```

6. Add the change to the changelog.

The script is `evidence/migrate_lint.py`. It keeps the list of linters of each
repository. Structural Assurability leaves out `checkType` on purpose, and
`se-explore-jigsaw` leaves out the documentation linter on purpose.

## Order

A repository moves after the packages it depends on.

1. `mathlib-mini`
2. Persistence, Neutral Substrate, Transformation, Structural Assurability,
   Common Ground, Interpretive Kernel, Jigsaw
3. Coreference, Identity Regimes, Individuation, Operational Identity,
   Transformation Persistence, `se-identity-ops`
4. Structural Explainability

Structural Assurability needs `open scoped MathlibMini` in 13 files before it
moves past `mathlib-mini` v0.2.0. The patch also builds on v0.2.0, so it can go first.
