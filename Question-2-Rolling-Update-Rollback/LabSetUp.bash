#!/usr/bin/env bash
set -e
kubectl create namespace web --dry-run=client -o yaml | kubectl apply -f -
kubectl -n web create deployment frontend --image=nginx:1.25 --replicas=3 \
  --dry-run=client -o yaml | kubectl apply -f -
kubectl -n web rollout status deploy/frontend
echo "Deployment 'frontend' running nginx:1.25 in namespace 'web'."
