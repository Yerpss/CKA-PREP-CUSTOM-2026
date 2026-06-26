#!/usr/bin/env bash
set -e
kubectl create namespace sched-lab --dry-run=client -o yaml | kubectl apply -f -
echo "Namespace 'sched-lab' ready. You will label a node and schedule a pod onto it."
kubectl get nodes
