#!/usr/bin/env bash
source "$(dirname "$0")/../scripts/_check.bash"
NS=init-lab
PHASE=$(kubectl -n $NS get pod app-with-init -o jsonpath='{.status.phase}' 2>/dev/null)
assert_eq "Pod Running" "Running" "$PHASE"
INITC=$(kubectl -n $NS get pod app-with-init -o jsonpath='{.spec.initContainers[0].name}' 2>/dev/null)
assert "has an init container" test -n "$INITC"
CONTENT=$(kubectl -n $NS exec app-with-init -c app -- cat /work/status 2>/dev/null | tr -d '[:space:]')
assert_eq "/work/status content" "ready" "$CONTENT"
finish
