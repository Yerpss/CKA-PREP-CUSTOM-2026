#!/usr/bin/env bash
set -e
kubectl create namespace netpol-lab --dry-run=client -o yaml | kubectl apply -f -
kubectl -n netpol-lab run api --image=nginx:1.27 --labels=app=api --port=80 \
  --dry-run=client -o yaml | kubectl apply -f -
kubectl -n netpol-lab run frontend --image=busybox:1.36 --labels=role=frontend \
  --command --dry-run=client -o yaml -- sleep 3600 | kubectl apply -f -
kubectl -n netpol-lab run attacker --image=busybox:1.36 --labels=role=other \
  --command --dry-run=client -o yaml -- sleep 3600 | kubectl apply -f -
echo "Namespace 'netpol-lab' ready with pods: api(app=api), frontend(role=frontend), attacker(role=other)."
echo "NOTE: requires a CNI that enforces NetworkPolicy (Calico/Cilium)."
