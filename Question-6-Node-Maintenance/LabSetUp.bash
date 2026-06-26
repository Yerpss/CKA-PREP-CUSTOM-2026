#!/usr/bin/env bash
set -e
echo "Current nodes:"
kubectl get nodes -o wide
echo
echo "This task operates on an existing worker node. No resources are pre-created."
echo "If your cluster has only one node, drain may evict system pods; practice"
echo "cordon/uncordon only in that case."
