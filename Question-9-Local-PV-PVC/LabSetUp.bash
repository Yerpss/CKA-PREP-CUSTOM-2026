#!/usr/bin/env bash
set -e
kubectl create namespace storage-lab --dry-run=client -o yaml | kubectl apply -f -
sudo mkdir -p /mnt/data-pv
echo "Namespace 'storage-lab' ready; hostPath dir /mnt/data-pv created."
