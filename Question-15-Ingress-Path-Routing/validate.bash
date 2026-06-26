#!/usr/bin/env bash
source "$(dirname "$0")/../scripts/_check.bash"
NS=ingress-lab
assert "Ingress apps-ingress exists" kubectl -n $NS get ingress apps-ingress
HOST=$(kubectl -n $NS get ingress apps-ingress -o jsonpath='{.spec.rules[0].host}' 2>/dev/null)
assert_eq "host apps.local" "apps.local" "$HOST"
CLASS=$(kubectl -n $NS get ingress apps-ingress -o jsonpath='{.spec.ingressClassName}' 2>/dev/null)
assert_eq "ingressClassName nginx" "nginx" "$CLASS"
P1=$(kubectl -n $NS get ingress apps-ingress -o jsonpath='{.spec.rules[0].http.paths[?(@.path=="/app1")].backend.service.name}' 2>/dev/null)
assert_eq "/app1 -> app1" "app1" "$P1"
P2=$(kubectl -n $NS get ingress apps-ingress -o jsonpath='{.spec.rules[0].http.paths[?(@.path=="/app2")].backend.service.name}' 2>/dev/null)
assert_eq "/app2 -> app2" "app2" "$P2"
finish
