#!/usr/bin/env bash
source "$(dirname "$0")/../scripts/_check.bash"
NODE="${NODE:-$(kubectl get nodes --no-headers | awk '$3 !~ /control-plane|master/ {print $1; exit}')}"
if [ -z "$NODE" ]; then NODE=$(kubectl get nodes --no-headers | awk 'NR==1{print $1}'); fi
echo "Validating node: $NODE"
READY=$(kubectl get node "$NODE" -o jsonpath='{.status.conditions[?(@.type=="Ready")].status}' 2>/dev/null)
assert_eq "node Ready" "True" "$READY"
UNSCHED=$(kubectl get node "$NODE" -o jsonpath='{.spec.unschedulable}' 2>/dev/null)
if [ -z "$UNSCHED" ] || [ "$UNSCHED" = "false" ]; then pass "node is schedulable"; else fail "node still cordoned"; fi
finish
