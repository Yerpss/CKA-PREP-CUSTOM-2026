#!/usr/bin/env bash
# Validate one question, or all of them.
# Usage: scripts/validate-question.sh <number|dir-name|all>
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$DIR/scripts/_resolve.sh"

run_one() {
  local q="$1"
  echo "########## $q ##########"
  bash "$DIR/$q/validate.bash"
  local rc=$?
  echo
  return $rc
}

if [ $# -lt 1 ]; then echo "Usage: $0 <number|dir-name|all>"; exit 1; fi

if [ "$1" = "all" ]; then
  total=0; passed=0
  for d in "$DIR"/Question-*; do
    [ -d "$d" ] || continue
    q="$(basename "$d")"
    total=$((total+1))
    if run_one "$q"; then passed=$((passed+1)); fi
  done
  echo "================================="
  echo "QUESTIONS PASSED: $passed / $total"
  [ "$passed" -eq "$total" ] && exit 0 || exit 1
else
  Q="$(resolve_question "$1")" || { echo "No question matches '$1'"; exit 1; }
  run_one "$Q"
  exit $?
fi
