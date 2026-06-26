#!/usr/bin/env bash
kubectl delete namespace sched-lab --ignore-not-found
NODE=$(kubectl get nodes -l disktype=ssd -o jsonpath='{.items[0].metadata.name}' 2>/dev/null)
[ -n "$NODE" ] && kubectl label node "$NODE" disktype- 2>/dev/null || true
