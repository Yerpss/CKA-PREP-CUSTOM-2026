#!/usr/bin/env bash
cat << 'TASK'
QUESTION 1 — RBAC (Role / RoleBinding / ServiceAccount)
Reference: https://kubernetes.io/docs/reference/access-authn-authz/rbac/

In namespace 'rbac-lab':
  1. Create a ServiceAccount named  deploy-bot
  2. Create a Role named  pod-reader  that allows  get, list, watch
     on  pods  (core API group) AND on  deployments  (apps API group).
  3. Bind the Role to the ServiceAccount with a RoleBinding named  read-deploy.

The ServiceAccount must be able to LIST pods but MUST NOT be able to DELETE pods.
Verify with: kubectl auth can-i ...
TASK
