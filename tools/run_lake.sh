#!/bin/bash
# Build the CzLaw Lean package, retrying up to 3 passes (lake resumes).
# Usage: ./tools/run_lake.sh [lake build args...]
# Optional env: LAKE_WRAP (command prefix), LAKE_LOG (log file path).
set -uo pipefail
cd "$(dirname "$0")/.."
export PATH="$HOME/.elan/bin:$PATH"

rc=1
for pass in 1 2 3; do
  if [ -n "${LAKE_LOG:-}" ]; then
    echo "PASS $pass $(date +%T)" >> "$LAKE_LOG"
    ${LAKE_WRAP:-} lake build "$@" >> "$LAKE_LOG" 2>&1
    rc=$?
    echo "EXIT $rc" >> "$LAKE_LOG"
  else
    ${LAKE_WRAP:-} lake build "$@"
    rc=$?
  fi
  [ "$rc" -eq 0 ] && break
done
exit "$rc"
