#!/usr/bin/env bash
# Tiny assertion helpers sourced by each question's validate.bash.
FAILS=0
pass() { echo "PASS: $1"; }
fail() { echo "FAIL: $1"; FAILS=$((FAILS+1)); }
# assert <description> <command...>  (command exit 0 => pass)
assert() { local d="$1"; shift; if "$@" >/dev/null 2>&1; then pass "$d"; else fail "$d"; fi; }
# assert_eq <description> <expected> <actual>
assert_eq() { if [ "$2" = "$3" ]; then pass "$1 (=$2)"; else fail "$1 (expected '$2', got '$3')"; fi; }
# assert_contains <description> <needle> <haystack>
assert_contains() { case "$3" in *"$2"*) pass "$1";; *) fail "$1 (missing '$2')";; esac; }
finish() {
  echo "---------------------------------"
  if [ "$FAILS" -eq 0 ]; then echo "RESULT: ALL CHECKS PASSED"; exit 0
  else echo "RESULT: $FAILS CHECK(S) FAILED"; exit 1; fi
}
