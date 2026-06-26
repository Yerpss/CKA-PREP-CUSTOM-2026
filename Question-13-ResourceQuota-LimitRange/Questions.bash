#!/usr/bin/env bash
cat << 'TASK'
QUESTION 13 — ResourceQuota & LimitRange
Reference: https://kubernetes.io/docs/concepts/policy/resource-quotas/

In namespace 'quota-lab':
  1. Create a ResourceQuota  team-quota:
       - pods: 5
       - requests.cpu: "2"
       - requests.memory: 2Gi
       - limits.cpu: "4"
       - limits.memory: 4Gi
  2. Create a LimitRange  default-limits  that sets default container
     limits cpu=500m, memory=256Mi and defaultRequest cpu=250m, memory=128Mi.
TASK
