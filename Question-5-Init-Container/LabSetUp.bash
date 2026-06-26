#!/usr/bin/env bash
set -e
kubectl create namespace init-lab --dry-run=client -o yaml | kubectl apply -f -
echo "Namespace 'init-lab' is ready."
