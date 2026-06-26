#!/usr/bin/env bash
cat << 'SOL'
kubectl -n web set image deploy/frontend nginx=nginx:1.26
kubectl -n web rollout status deploy/frontend

kubectl -n web rollout history deploy/frontend
kubectl -n web rollout undo deploy/frontend          # back to previous revision
kubectl -n web rollout status deploy/frontend

kubectl -n web get deploy frontend -o jsonpath='{.spec.template.spec.containers[0].image}'
SOL
