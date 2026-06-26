#!/usr/bin/env bash
# Remove resources created by a question (or all).
# Usage: scripts/cleanup-question.sh <number|dir-name|all>
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$DIR/scripts/_resolve.sh"

if [ $# -lt 1 ]; then echo "Usage: $0 <number|dir-name|all>"; exit 1; fi

if [ "$1" = "all" ]; then
  for d in "$DIR"/Question-*; do
    [ -d "$d" ] || continue
    echo "=== Cleaning $(basename "$d") ==="
    bash "$d/cleanup.bash" || true
  done
  exit 0
fi
Q="$(resolve_question "$1")" || { echo "No question matches '$1'"; exit 1; }
echo "=== Cleaning $Q ==="
bash "$DIR/$Q/cleanup.bash"
