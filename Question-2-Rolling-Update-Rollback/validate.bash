#!/usr/bin/env bash
source "$(dirname "$0")/../scripts/_check.bash"
NS=web
IMG=$(kubectl -n $NS get deploy frontend -o jsonpath='{.spec.template.spec.containers[0].image}' 2>/dev/null)
assert_eq "frontend image rolled back" "nginx:1.25" "$IMG"
REV=$(kubectl -n $NS get deploy frontend -o jsonpath='{.metadata.annotations.deployment\.kubernetes\.io/revision}' 2>/dev/null)
if [ "${REV:-0}" -ge 2 ] 2>/dev/null; then pass "an update occurred (revision=$REV)"; else fail "revision >= 2 (got '$REV')"; fi
AVAIL=$(kubectl -n $NS get deploy frontend -o jsonpath='{.status.availableReplicas}' 2>/dev/null)
assert_eq "all replicas available" "3" "$AVAIL"
finish
