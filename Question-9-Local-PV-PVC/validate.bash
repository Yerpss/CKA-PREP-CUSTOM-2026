#!/usr/bin/env bash
source "$(dirname "$0")/../scripts/_check.bash"
NS=storage-lab
assert "PV data-pv exists" kubectl get pv data-pv
PVPHASE=$(kubectl get pv data-pv -o jsonpath='{.status.phase}' 2>/dev/null)
assert_eq "PV is Bound" "Bound" "$PVPHASE"
PVCPHASE=$(kubectl -n $NS get pvc data-pvc -o jsonpath='{.status.phase}' 2>/dev/null)
assert_eq "PVC is Bound" "Bound" "$PVCPHASE"
BOUNDTO=$(kubectl -n $NS get pvc data-pvc -o jsonpath='{.spec.volumeName}' 2>/dev/null)
assert_eq "PVC bound to data-pv" "data-pv" "$BOUNDTO"
PHASE=$(kubectl -n $NS get pod data-pod -o jsonpath='{.status.phase}' 2>/dev/null)
assert_eq "Pod data-pod Running" "Running" "$PHASE"
finish
