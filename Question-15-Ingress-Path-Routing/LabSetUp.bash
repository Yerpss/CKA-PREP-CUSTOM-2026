#!/usr/bin/env bash
set -e
kubectl create namespace ingress-lab --dry-run=client -o yaml | kubectl apply -f -
for app in app1 app2; do
  kubectl -n ingress-lab create deployment $app --image=nginx:1.27 \
    --dry-run=client -o yaml | kubectl apply -f -
  kubectl -n ingress-lab expose deployment $app --name=$app --port=80 --target-port=80 \
    --dry-run=client -o yaml | kubectl apply -f -
done
kubectl -n ingress-lab rollout status deploy/app1
kubectl -n ingress-lab rollout status deploy/app2
echo "Namespace 'ingress-lab' ready with services app1 and app2."
echo "NOTE: an Ingress controller (e.g. ingress-nginx) must be installed for traffic to flow."
