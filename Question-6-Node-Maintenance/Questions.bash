#!/usr/bin/env bash
cat << 'TASK'
QUESTION 6 — Node Maintenance (cordon / drain / uncordon)
Reference: https://kubernetes.io/docs/tasks/administer-cluster/safely-drain-node/

You must take a worker node out of service for maintenance:
  1. Pick a worker node (NODE). Mark it unschedulable (cordon).
  2. Drain it, evicting workloads but ignoring DaemonSets and deleting pods
     that use emptyDir local data.
  3. After "maintenance", make the node schedulable again (uncordon).

Set the env var before validating, e.g.:  export NODE=node01
Final state: NODE must be Ready and SCHEDULABLE (no unschedulable taint).
TASK
