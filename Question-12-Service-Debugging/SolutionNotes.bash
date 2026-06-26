#!/usr/bin/env bash
cat << 'SOL'
# Diagnose: the Service selector (app=storeapp) does not match the pod labels (app=store)
kubectl -n svc-lab get endpoints store-svc           # <none>
kubectl -n svc-lab get pods --show-labels            # app=store
kubectl -n svc-lab get svc store-svc -o yaml | grep -A2 selector

# Fix the selector
kubectl -n svc-lab patch svc store-svc --type=merge \
  -p '{"spec":{"selector":{"app":"store"}}}'

kubectl -n svc-lab get endpoints store-svc           # 3 addresses
SOL
