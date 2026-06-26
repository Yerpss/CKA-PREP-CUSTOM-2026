#!/usr/bin/env bash
cat << 'TASK'
QUESTION 2 — Rolling Update & Rollback
Reference: https://kubernetes.io/docs/concepts/workloads/controllers/deployment/

The deployment 'frontend' in namespace 'web' runs nginx:1.25.
  1. Update the deployment image to  nginx:1.26  and wait for the rollout.
  2. Then ROLL BACK the deployment to the previous revision (nginx:1.25).
  3. Ensure all replicas are available after the rollback.

Final state: image must be nginx:1.25, and the revision history must show that
an update happened (revision >= 2).
TASK
