#!/usr/bin/env bash
source "$(dirname "$0")/../scripts/_check.bash"
NS=svc-lab
SEL=$(kubectl -n $NS get svc store-svc -o jsonpath='{.spec.selector.app}' 2>/dev/null)
assert_eq "selector fixed to app=store" "store" "$SEL"
CNT=$(kubectl -n $NS get endpoints store-svc -o jsonpath='{.subsets[0].addresses[*].ip}' 2>/dev/null | wc -w | tr -d ' ')
if [ "${CNT:-0}" -ge 3 ]; then pass "store-svc has $CNT endpoints"; else fail "expected >=3 endpoints, got ${CNT:-0}"; fi
finish
