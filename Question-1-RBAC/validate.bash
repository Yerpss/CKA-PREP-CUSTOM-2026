#!/usr/bin/env bash
source "$(dirname "$0")/../scripts/_check.bash"
NS=rbac-lab
assert "ServiceAccount deploy-bot exists" kubectl -n $NS get sa deploy-bot
assert "Role pod-reader exists" kubectl -n $NS get role pod-reader
assert "RoleBinding read-deploy exists" kubectl -n $NS get rolebinding read-deploy
CAN_LIST=$(kubectl auth can-i list pods -n $NS --as=system:serviceaccount:$NS:deploy-bot 2>/dev/null)
assert_eq "SA can list pods" "yes" "$CAN_LIST"
CAN_DEL=$(kubectl auth can-i delete pods -n $NS --as=system:serviceaccount:$NS:deploy-bot 2>/dev/null)
assert_eq "SA cannot delete pods" "no" "$CAN_DEL"
CAN_DEP=$(kubectl auth can-i list deployments.apps -n $NS --as=system:serviceaccount:$NS:deploy-bot 2>/dev/null)
assert_eq "SA can list deployments" "yes" "$CAN_DEP"
finish
