#!/usr/bin/env bash
# Resolve a question argument (number or directory name) to a folder path.
# Usage: resolve_question <arg>   -> prints folder name on stdout, or empty.
resolve_question() {
  local arg="$1"
  local root
  root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
  if [ -d "$root/$arg" ]; then
    echo "$arg"; return 0
  fi
  # numeric -> Question-<n>-*
  if [[ "$arg" =~ ^[0-9]+$ ]]; then
    local match
    match="$(ls -d "$root"/Question-"$arg"-* 2>/dev/null | head -n1)"
    if [ -n "$match" ]; then basename "$match"; return 0; fi
  fi
  return 1
}
