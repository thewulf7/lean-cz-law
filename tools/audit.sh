#!/bin/bash
# Audit all Lean files in CzLaw:
# 1. Fail if any .lean file contains sorry, native_decide, axiom, implemented_by, or @[extern.
# 2. Run `#print axioms` on kernel and generated layer theorems and reject non-standard axioms.
set -euo pipefail
cd "$(dirname "$0")/.."
export PATH="$HOME/.elan/bin:$PATH"

if grep -rnE '\bsorry\b|native_decide|^\s*axiom\s|implemented_by|@\[extern' --include='*.lean' CzLaw CzLaw.lean; then
  echo "FAIL: forbidden construct found"
  exit 1
fi

count=$(find CzLaw -name '*.lean' | wc -l | tr -d ' ')
echo "OK: no sorry, native_decide, axiom, implemented_by, or @[extern in $count files (+ CzLaw.lean)"

imports="CzLaw.Kernel.Basic CzLaw.Kernel.SelfTest"
prints="#print axioms CzLaw.Ref.ok_sound
#print axioms CzLaw.Ref.all_sound
#print axioms CzLaw.SelfTest.sampleRef_ok
#print axioms CzLaw.SelfTest.sampleDanglingSub_ok
#print axioms CzLaw.SelfTest.sampleDanglingSec_ok
#print axioms CzLaw.SelfTest.sampleRefToInactive_ok
#print axioms CzLaw.SelfTest.sampleDuplicate_ok
#print axioms CzLaw.SelfTest.sampleParens_ok
#print axioms CzLaw.SelfTest.sampleParens_counted"

for d in Acts Const Faults Rules; do
  if [ -d "CzLaw/$d" ]; then
    f=$(grep -l '^theorem ' $(find "CzLaw/$d" -name '*.lean' 2>/dev/null | sort) 2>/dev/null | head -1 || true)
    [ -z "$f" ] && continue
    ns=$(grep -m1 '^namespace ' "$f" | cut -d' ' -f2)
    th=$(grep -m1 -oE '^theorem [A-Za-z0-9_]+' "$f" | cut -d' ' -f2)
    imports="$imports $(echo "${f%.lean}" | tr / .)"
    prints="$prints
#print axioms $ns.$th"
  fi
done

out=$(mktemp "${TMPDIR:-/tmp}/czlaw_audit.XXXXXX.lean")
trap 'rm -f "$out"' EXIT
{
  for m in $imports; do
    echo "import $m"
  done
  echo "$prints"
} > "$out"

echo "Checking axioms:"
sed 's/^/  /' "$out"
axiom_out=$(lake env lean "$out" 2>&1)
echo "$axiom_out"

if echo "$axiom_out" | grep -qE 'sorryAx|Lean\.ofReduceBool|Lean\.trustCompiler'; then
  echo "FAIL: disallowed axiom detected"
  exit 1
fi
echo "AUDIT PASS"
