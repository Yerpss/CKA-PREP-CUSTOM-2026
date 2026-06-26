#!/usr/bin/env bash
source "$(dirname "$0")/../scripts/_check.bash"
if sudo test -f /etc/kubernetes/manifests/static-web.yaml; then
  pass "static manifest exists"
else
  fail "manifest /etc/kubernetes/manifests/static-web.yaml missing"
fi
# Mirror pod is named static-web-<nodename> across all namespaces
LINE=$(kubectl get pods -A --no-headers 2>/dev/null | awk '$2 ~ /^static-web-/ {print; exit}')
if [ -n "$LINE" ]; then
  pass "mirror pod present ($(echo "$LINE" | awk '{print $2}'))"
  POD_NS=$(echo "$LINE" | awk '{print $1}')
  POD_NAME=$(echo "$LINE" | awk '{print $2}')
  PHASE=$(kubectl -n "$POD_NS" get pod "$POD_NAME" -o jsonpath='{.status.phase}' 2>/dev/null)
  assert_eq "mirror pod Running" "Running" "$PHASE"
else
  fail "mirror pod static-web-<node> not found"
fi
finish
