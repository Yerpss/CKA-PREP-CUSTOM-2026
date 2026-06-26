#!/usr/bin/env bash
source "$(dirname "$0")/../scripts/_check.bash"
NS=sched-lab
SSDNODE=$(kubectl get nodes -l disktype=ssd -o jsonpath='{.items[0].metadata.name}' 2>/dev/null)
assert "a node is labeled disktype=ssd" test -n "$SSDNODE"
PHASE=$(kubectl -n $NS get pod ssd-pod -o jsonpath='{.status.phase}' 2>/dev/null)
assert_eq "ssd-pod Running" "Running" "$PHASE"
KEY=$(kubectl -n $NS get pod ssd-pod -o jsonpath='{.spec.affinity.nodeAffinity.requiredDuringSchedulingIgnoredDuringExecution.nodeSelectorTerms[0].matchExpressions[0].key}' 2>/dev/null)
assert_eq "pod uses required node affinity on disktype" "disktype" "$KEY"
SCHEDULED=$(kubectl -n $NS get pod ssd-pod -o jsonpath='{.spec.nodeName}' 2>/dev/null)
assert_eq "ssd-pod scheduled on labeled node" "$SSDNODE" "$SCHEDULED"
finish
