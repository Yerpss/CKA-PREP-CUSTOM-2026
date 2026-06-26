#!/usr/bin/env bash
source "$(dirname "$0")/../scripts/_check.bash"
NS=dns-lab
assert "Service web-svc exists" kubectl -n $NS get svc web-svc
TYPE=$(kubectl -n $NS get svc web-svc -o jsonpath='{.spec.type}' 2>/dev/null)
assert_eq "Service type ClusterIP" "ClusterIP" "$TYPE"
PORT=$(kubectl -n $NS get svc web-svc -o jsonpath='{.spec.ports[0].port}' 2>/dev/null)
assert_eq "Service port" "80" "$PORT"
EP=$(kubectl -n $NS get endpoints web-svc -o jsonpath='{.subsets[0].addresses[0].ip}' 2>/dev/null)
assert "Service has >=1 endpoint" test -n "$EP"
finish
