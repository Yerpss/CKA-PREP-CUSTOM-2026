#!/usr/bin/env bash
cat << 'SOL'
kubectl -n rbac-lab create serviceaccount deploy-bot

kubectl -n rbac-lab create role pod-reader \
  --verb=get,list,watch \
  --resource=pods,deployments.apps

kubectl -n rbac-lab create rolebinding read-deploy \
  --role=pod-reader \
  --serviceaccount=rbac-lab:deploy-bot

# Verify
kubectl auth can-i list pods   -n rbac-lab --as=system:serviceaccount:rbac-lab:deploy-bot   # yes
kubectl auth can-i delete pods -n rbac-lab --as=system:serviceaccount:rbac-lab:deploy-bot   # no
SOL
