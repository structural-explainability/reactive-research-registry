#!/usr/bin/env bash
# Build or refresh the observed workspace.
# Every repository is a clone at the checkout's HEAD. The repositories being
# edited also get their working files (tracked and untracked, not ignored).
# usage: sync-workspace.sh WORKSPACE_DIR
set -euo pipefail
ws=$1
mkdir -p "$ws"
SE=/c/Repos/se
edited="mathlib-mini se-theory-persistence"
paths="
/c/Repos/mathlib-mini
$SE/.github
$SE/papers/paper-210-operational-identity
$SE/se-explores/se-explore-jigsaw
$SE/se-explores/se-explore-sbom
$SE/se-identity-ops
$SE/se-illuminators/se-illuminator-partial-evidence
$SE/se-kits/se-leanguish-kit
$SE/se-kits/se-theory-reference-kit
$SE/se-manifest-schema
$SE/se-pilots/se-pilot-identity-preservation-supply-chain-software
$SE/se-rr/reactive-research
$SE/se-theory/se-theory-common-ground
$SE/se-theory/se-theory-coreference
$SE/se-theory/se-theory-identity-regimes
$SE/se-theory/se-theory-individuation
$SE/se-theory/se-theory-interpretive-kernel
$SE/se-theory/se-theory-neutral-substrate
$SE/se-theory/se-theory-operational-identity
$SE/se-theory/se-theory-persistence
$SE/se-theory/se-theory-structural-assurability
$SE/se-theory/se-theory-structural-explainability
$SE/se-theory/se-theory-transformation
$SE/se-theory/se-theory-transformation-persistence
$SE/se-verifications/se-verification-operational-identity
$SE/se-verifications/se-verification-self-similarity
"
sync_one() {
  src=$1; name=$(basename "$src"); dst="$ws/$name"
  if [ ! -d "$dst/.git" ]; then
    git clone -q --no-hardlinks "$src" "$dst"
  fi
  head=$(git -C "$src" rev-parse HEAD)
  git -C "$dst" fetch -q --tags --force origin
  git -C "$dst" reset -q --hard "$head"
  git -C "$dst" clean -qfdx
  case " $edited " in *" $name "*)
    # deletions in the working tree, then changed and new files
    git -C "$src" ls-files -z --deleted | (cd "$dst" && xargs -0 -r rm -f --)
    (cd "$src" && git ls-files -z -m -o --exclude-standard |
      while IFS= read -r -d '' f; do [ -f "$f" ] && printf '%s\0' "$f"; done |
      tar --null -T - -cf - 2>/dev/null) | tar -xf - -C "$dst" 2>/dev/null || true
  ;; esac
  echo "$name $head changed=$(git -C "$dst" status --porcelain | wc -l) source_changed=$(git -C "$src" status --porcelain | wc -l)"
}
for p in $paths; do sync_one "$p" & done
wait
