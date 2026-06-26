#!/usr/bin/env bash
cat << 'SOL'
NODE=$(kubectl get nodes --no-headers | awk '$3 !~ /control-plane|master/ {print $1; exit}')
echo "Using node: $NODE"

kubectl cordon "$NODE"
kubectl drain "$NODE" --ignore-daemonsets --delete-emptydir-data --force --timeout=120s
# ... perform maintenance ...
kubectl uncordon "$NODE"

kubectl get node "$NODE"   # should be Ready, not SchedulingDisabled
SOL
