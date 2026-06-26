#!/usr/bin/env bash
source "$(dirname "$0")/../scripts/_check.bash"
NS=netpol-lab
assert "default-deny-ingress exists" kubectl -n $NS get netpol default-deny-ingress
assert "allow-frontend exists" kubectl -n $NS get netpol allow-frontend
SEL=$(kubectl -n $NS get netpol allow-frontend -o jsonpath='{.spec.podSelector.matchLabels.app}' 2>/dev/null)
assert_eq "allow-frontend targets app=api" "api" "$SEL"
FROM=$(kubectl -n $NS get netpol allow-frontend -o jsonpath='{.spec.ingress[0].from[0].podSelector.matchLabels.role}' 2>/dev/null)
assert_eq "allow-frontend allows role=frontend" "frontend" "$FROM"
PORT=$(kubectl -n $NS get netpol allow-frontend -o jsonpath='{.spec.ingress[0].ports[0].port}' 2>/dev/null)
assert_eq "allow-frontend port 80" "80" "$PORT"
DTYPE=$(kubectl -n $NS get netpol default-deny-ingress -o jsonpath='{.spec.policyTypes[0]}' 2>/dev/null)
assert_eq "default-deny is Ingress type" "Ingress" "$DTYPE"
finish
