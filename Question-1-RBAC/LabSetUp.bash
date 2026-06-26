#!/usr/bin/env bash
set -e
kubectl create namespace rbac-lab --dry-run=client -o yaml | kubectl apply -f -
echo "Namespace 'rbac-lab' is ready."
