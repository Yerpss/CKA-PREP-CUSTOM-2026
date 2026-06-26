#!/usr/bin/env bash
source "$(dirname "$0")/../scripts/_check.bash"
NS=quota-lab
assert "ResourceQuota team-quota exists" kubectl -n $NS get resourcequota team-quota
PODS=$(kubectl -n $NS get resourcequota team-quota -o jsonpath='{.spec.hard.pods}' 2>/dev/null)
assert_eq "quota pods=5" "5" "$PODS"
RCPU=$(kubectl -n $NS get resourcequota team-quota -o jsonpath='{.spec.hard.requests\.cpu}' 2>/dev/null)
assert_eq "quota requests.cpu=2" "2" "$RCPU"
RMEM=$(kubectl -n $NS get resourcequota team-quota -o jsonpath='{.spec.hard.requests\.memory}' 2>/dev/null)
assert_eq "quota requests.memory=2Gi" "2Gi" "$RMEM"
assert "LimitRange default-limits exists" kubectl -n $NS get limitrange default-limits
DCPU=$(kubectl -n $NS get limitrange default-limits -o jsonpath='{.spec.limits[0].default.cpu}' 2>/dev/null)
assert_eq "limitrange default cpu=500m" "500m" "$DCPU"
DRMEM=$(kubectl -n $NS get limitrange default-limits -o jsonpath='{.spec.limits[0].defaultRequest.memory}' 2>/dev/null)
assert_eq "limitrange defaultRequest memory=128Mi" "128Mi" "$DRMEM"
finish
