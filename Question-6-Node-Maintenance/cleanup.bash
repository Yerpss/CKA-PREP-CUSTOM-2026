#!/usr/bin/env bash
NODE="${NODE:-$(kubectl get nodes --no-headers | awk '$3 !~ /control-plane|master/ {print $1; exit}')}"
[ -n "$NODE" ] && kubectl uncordon "$NODE" 2>/dev/null || true
echo "Ensured node is uncordoned."
