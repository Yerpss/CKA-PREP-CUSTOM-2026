#!/usr/bin/env bash
cat << 'TASK'
QUESTION 14 — Scheduling with Node Affinity
Reference: https://kubernetes.io/docs/tasks/configure-pod-container/assign-pods-nodes-using-node-affinity/

  1. Label one node with  disktype=ssd
  2. In namespace 'sched-lab', create a Pod  ssd-pod  (image nginx:1.27) that
     uses requiredDuringSchedulingIgnoredDuringExecution node affinity to run
     ONLY on a node where  disktype=ssd.
Final state: ssd-pod is Running and scheduled on the labeled node.
TASK
