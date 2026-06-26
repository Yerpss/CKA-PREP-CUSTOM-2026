#!/usr/bin/env bash
source "$(dirname "$0")/../scripts/_check.bash"
NS=config-lab
CM=$(kubectl -n $NS get cm app-config -o jsonpath='{.data.APP_MODE}' 2>/dev/null)
assert_eq "ConfigMap APP_MODE" "production" "$CM"
assert "Secret app-secret exists" kubectl -n $NS get secret app-secret
PHASE=$(kubectl -n $NS get pod configured-app -o jsonpath='{.status.phase}' 2>/dev/null)
assert_eq "Pod configured-app Running" "Running" "$PHASE"
ENVREF=$(kubectl -n $NS get pod configured-app -o jsonpath='{.spec.containers[0].env[?(@.name=="APP_MODE")].valueFrom.configMapKeyRef.name}' 2>/dev/null)
assert_eq "APP_MODE env from configmap" "app-config" "$ENVREF"
MNT=$(kubectl -n $NS get pod configured-app -o jsonpath='{.spec.containers[0].volumeMounts[?(@.mountPath=="/etc/app-secret")].name}' 2>/dev/null)
assert "secret mounted at /etc/app-secret" test -n "$MNT"
finish
