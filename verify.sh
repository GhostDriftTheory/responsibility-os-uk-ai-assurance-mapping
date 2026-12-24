#!/usr/bin/env bash
# Copyright (c) 2026 AI Assurance, Inc. All rights reserved. See README.md.
# Reproduce the verification; does not write to any remote repository.
# Requires Lean 4.26.0 (lake/lean on PATH; elan is fine), Git, Python 3, Internet.
# Fetch immutable upstream commits into a fresh temporary directory.
set -euo pipefail
here="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# The new public model is independently verifiable without Mathlib or private
# sources. The full data-source check uses only immutable public snapshots.
verify_liveness() (
  set -euo pipefail
  local dst
  dst="$(mktemp -d)"
  trap 'rm -rf -- "$dst"' EXIT
  lean --version | tee "$dst/lean.log"
  grep -Eq 'version 4\.26\.0,.*commit d8204c9fd894f91bbb2cdfec5912ec8196fd8562,' "$dst/lean.log"
  lean -DwarningAsError=true --root="$here" -o "$dst/AssuranceLiveness.olean" "$here/AssuranceLiveness.lean" 2>&1 | tee "$dst/liveness.log"
  # Fetch only the pinned upstream formal core, not a bundled copy or runtime.
  mkdir -p "$dst/PC2"
  curl --fail --location --retry 3 --silent --show-error \
    https://raw.githubusercontent.com/consequential-ai/proof-carrying-contracts/5d0b54505fa15f175bf0142dc9dd30eda767cdca/lean/PC2/Basic.lean \
    --output "$dst/PC2/Basic.lean"
  echo "284be3abe66a925e43fa0bd534dd2ce04cf4839a720a55bf22a9ce788957056f  $dst/PC2/Basic.lean" | sha256sum -c -
  lean --root="$dst" -o "$dst/PC2/Basic.olean" "$dst/PC2/Basic.lean"
  LEAN_PATH="$dst" lean -DwarningAsError=true --root="$here" -o "$dst/LivenessPC2.olean" "$here/LivenessPC2.lean" 2>&1 | tee "$dst/pc2.log"
  python3 -E -B - "$here/AssuranceLiveness.lean" "$dst/liveness.log" "$here/LivenessPC2.lean" "$dst/pc2.log" <<'PY_AUDIT'
import re, sys
from pathlib import Path
for source, log in zip(sys.argv[1::2], sys.argv[2::2], strict=True):
    src, output = (Path(x).read_text() for x in (source, log))
    assert not re.search(r'\b(sorry|admit|native_decide)\b|^\s*(axiom|constant)\s', src, re.M)
    namespace, = re.findall(r'^namespace (\w+)\s*$', src, re.M)
    declared = re.findall(r'^theorem\s+(\w+)\b', src, re.M)
    expected = {namespace + '.' + name for name in declared}
    entries = re.findall(r"'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)", output, re.S)
    assert len(expected) == len(declared) == len(entries) and len(expected) > 0
    assert {name for name, _ in entries} == expected
    for name, axioms in entries:
        assert {x.strip() for x in axioms.split(',') if x.strip()} <= {"propext", "Classical.choice", "Quot.sound"}, (name, axioms)
    print(f"{namespace} axiom audit: {len(entries)} / {len(expected)} declarations")
PY_AUDIT
  python3 -E -B "$here/check_liveness.py" --verify
  python3 -E -B "$here/check_public_liveness_data.py" --fetch
  sha256sum "$here/AssuranceLiveness.lean" "$here/LivenessPC2.lean" "$here/check_liveness.py" "$here/liveness_results.json" "$here/check_public_liveness_data.py"
)
if [[ $# == 1 && "$1" == "--liveness-only" ]]; then
  verify_liveness
  exit 0
fi
baseline_only=0
if [[ $# == 1 && "$1" == "--baseline-only" ]]; then
  baseline_only=1
  shift
fi
review=0
if [[ $# == 0 ]]; then
  tmp="$(mktemp -d)"
  trap 'rm -rf -- "$tmp"' EXIT
elif [[ $# == 2 && "$1" == "--review-dir" && -n "$2" ]]; then
  # Never replace or delete an existing caller-owned directory.
  # mkdir (without -p) atomically fails if the requested path exists.
  mkdir -- "$2"
  tmp="$(cd -- "$2" && pwd -P)"
  review=1
  trap 'rc=$?; if [[ $rc != 0 ]]; then printf "Review preparation failed; incomplete workspace retained: %s\n" "$tmp" >&2; fi' EXIT
else
  echo "Usage: $0 [--review-dir NEW_DIRECTORY | --baseline-only | --liveness-only]" >&2
  exit 2
fi
export MATHLIB_NO_CACHE_ON_UPDATE=1
jprev=3664d5cd7cadf6419d321503e5a98bac3285bb23
grayrev=d42fc3034bf409eab84012c73bc8de2a8235f2fc
fetch() {
  git init -q "$1"
  git -C "$1" remote add origin "$2"
  git -C "$1" fetch --depth=1 origin "$3"
  git -C "$1" checkout -q --detach FETCH_HEAD
}
jp="$tmp/jp"; gray="$tmp/gray"
fetch "$jp" https://github.com/GhostDriftTheory/responsibility-os-jp-ai-guidelines-mapping.git "$jprev"
fetch "$gray" https://github.com/GhostDriftTheory/beacon-gray-zone-assurance.git "$grayrev"
test "$(git -C "$jp" rev-parse HEAD)" = "$jprev"
test "$(git -C "$gray" rev-parse HEAD)" = "$grayrev"
# Reject modified tracked upstream source.
git -C "$jp" diff --exit-code HEAD -- .
git -C "$gray" diff --exit-code HEAD -- .
cd "$jp"
test "$(cat lean-toolchain)" = "leanprover/lean4:v4.26.0"
lean --version | tee "$tmp/lean.log"
grep -Eq 'version 4\.26\.0,.*commit d8204c9fd894f91bbb2cdfec5912ec8196fd8562,' "$tmp/lean.log"
lake update
python3 -E -B - <<'PY'
import json, subprocess
from pathlib import Path
expected = {
    'responsibility_os_kernel': '9b4e7d25572f3a1e114508bdf1a2d62349e83993',
    'mathlib': '2df2f0150c275ad53cb3c90f7c98ec15a56a1a67',
    'plausible': '160af9e8e7d4ae448f3c92edcc5b6a8522453f11',
    'LeanSearchClient': '3591c3f664ac3719c4c86e4483e21e228707bfa2',
    'importGraph': 'e9f31324f15ead11048b1443e62c5deaddd055d2',
    'proofwidgets': 'b4fb2aa5290ebf61bc5f80a5375ba642f0a49192',
    'aesop': '2f6d238744c4cb07fdc91240feaf5d4221a27931',
    'Qq': '9312503909aa8e8bb392530145cc1677a6298574',
    'batteries': '24241822ef9d3e7f6a3bcc53ad136e12663db8f3',
    'Cli': '933fce7e893f65969714c60cdb4bd8376786044e',
}
actual = {p['name']: p['rev'] for p in json.loads(Path('lake-manifest.json').read_text())['packages']}
assert actual == expected, actual
for name, rev in expected.items():
    d = Path('.lake/packages') / name
    assert subprocess.check_output(['git','rev-parse','HEAD'], cwd=d, text=True).strip() == rev, name
    subprocess.run(['git','diff','--exit-code','HEAD','--','.'], cwd=d, check=True)
print(f"Dependency revisions: {len(expected)} exact matches")
PY
echo "db1bc2c9de89cf8f7581c6e148d48d12a17ea17e60f82a6918385a0eaf043dcc  JPAIGuidelinesMapping.lean" | sha256sum -c -
echo "c04317c34ae7aebe649e4ea42a997f9fd934cbd20642c555bc74745140b0c786  AISICompositionalAssuranceCase.lean" | sha256sum -c -
echo "a01cdd8b050c5166465eecd308bf6cdc94f1bb828a38367fe8d6b272ee04e4fd  .lake/packages/responsibility_os_kernel/ResponsibilityOS.lean" | sha256sum -c -
echo "b64d35ef8c28a4fbfae449ab2736698cfce32610eb80b840bf8c923893b2c708  $gray/GrayZone/Core.lean" | sha256sum -c -
lake exe cache get Mathlib.CategoryTheory.Grothendieck Mathlib.CategoryTheory.Adjunction.Basic Mathlib.CategoryTheory.Functor.FullyFaithful Mathlib.Data.Set.Basic Mathlib.Data.Finset.Card
lake build JPAIGuidelinesMapping
lake env lean -DwarningAsError=true JPAIGuidelinesMapping.lean
mkdir -p .lake/build/lib/lean/GrayZone
lake env lean -DwarningAsError=true --root="$gray" -o .lake/build/lib/lean/GrayZone/Core.olean -i .lake/build/lib/lean/GrayZone/Core.ilean "$gray/GrayZone/Core.lean"
lake env lean -DwarningAsError=true -o .lake/build/lib/lean/AISICompositionalAssuranceCase.olean -i .lake/build/lib/lean/AISICompositionalAssuranceCase.ilean AISICompositionalAssuranceCase.lean
lake env lean -DwarningAsError=true --root="$here" -o "$tmp/UKAssuranceCase.olean" "$here/UKAssuranceCase.lean" 2>&1 | tee "$tmp/axioms.log"
python3 -E -B - "$here/UKAssuranceCase.lean" "$tmp/axioms.log" <<'PY'
import re, sys
from pathlib import Path
src, output = (Path(x).read_text() for x in sys.argv[1:])
assert not re.search(r'\b(sorry|admit|native_decide)\b|^\s*(axiom|constant)\s', src, re.M)
expected = {"UKAssuranceCase."+m for m in re.findall(r"^theorem\s+(\w+)\b", src, re.M)}
entries = re.findall(r"'([^']+)' depends on axioms: \[([^\]]*)\]", output, re.S)
assert len(entries) == len(expected) == 14, (len(entries), len(expected))
assert {k for k,_ in entries} == expected
for k, v in entries:
    axioms = {x.strip() for x in v.split(",") if x.strip()}
    assert axioms <= {"propext", "Classical.choice", "Quot.sound"}, (k, axioms)
print(f"Axiom audit: {len(entries)} checked declarations; allowed axioms only")
PY
python3 -E -B "$here/check_finite.py"
sha256sum "$here/UKAssuranceCase.lean" "$here/check_finite.py"
if [[ "$review" == 1 ]]; then
  # Source-only copies for local navigation and experimentation, never pushed.
  # The upstream Git checkouts and the original UK module are not modified.
  [[ ! -e "$jp/UKAssuranceCase.lean" && ! -L "$jp/UKAssuranceCase.lean" ]]
  [[ ! -e "$jp/GrayZone" && ! -L "$jp/GrayZone" ]]
  mkdir -- "$jp/GrayZone"
  cp -- "$here/UKAssuranceCase.lean" "$jp/UKAssuranceCase.lean"
  cp -- "$gray/GrayZone/Core.lean" "$jp/GrayZone/Core.lean"
  cmp -- "$here/UKAssuranceCase.lean" "$jp/UKAssuranceCase.lean"
  cmp -- "$gray/GrayZone/Core.lean" "$jp/GrayZone/Core.lean"
  # Re-check the actual editable copy in its Lake project (not the original path).
  lake env lean -DwarningAsError=true UKAssuranceCase.lean
  git -C "$jp" diff --exit-code HEAD -- .
  git -C "$gray" diff --exit-code HEAD -- .
  printf 'Review workspace (verified baseline; not a separate published project): %s\n' "$jp"
  printf 'Open %s in a Lean-enabled editor; or: cd %q && lake env lean -DwarningAsError=true UKAssuranceCase.lean\n' "$jp" "$jp"
  printf 'Review edits are local and must be re-verified separately.\n'
fi
if [[ "$baseline_only" == 0 ]]; then
  verify_liveness
fi
echo "Verification completed."
