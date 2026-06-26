#!/usr/bin/env bash
set -e
kubectl create namespace quota-lab --dry-run=client -o yaml | kubectl apply -f -
echo "Namespace 'quota-lab' is ready."
