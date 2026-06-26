#!/usr/bin/env bash
set -e
kubectl create namespace dns-lab --dry-run=client -o yaml | kubectl apply -f -
kubectl -n dns-lab create deployment web --image=nginx:1.27 --replicas=2 \
  --dry-run=client -o yaml | kubectl apply -f -
kubectl -n dns-lab rollout status deploy/web
echo "Namespace 'dns-lab' has deployment 'web' (no Service yet)."
