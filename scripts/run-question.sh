#!/usr/bin/env bash
# Set up a question's environment and print the task.
# Usage: scripts/run-question.sh <number|dir-name>
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$DIR/scripts/_resolve.sh"

if [ $# -lt 1 ]; then echo "Usage: $0 <number|dir-name>"; exit 1; fi
Q="$(resolve_question "$1")" || { echo "No question matches '$1'"; exit 1; }

echo "=== Setting up: $Q ==="
bash "$DIR/$Q/LabSetUp.bash"
echo
echo "=== Task ==="
bash "$DIR/$Q/Questions.bash"
