#!/usr/bin/env bash
set -e
kubectl create namespace batch --dry-run=client -o yaml | kubectl apply -f -
echo "Namespace 'batch' is ready."
