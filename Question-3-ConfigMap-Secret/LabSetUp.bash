#!/usr/bin/env bash
set -e
kubectl create namespace config-lab --dry-run=client -o yaml | kubectl apply -f -
echo "Namespace 'config-lab' is ready."
