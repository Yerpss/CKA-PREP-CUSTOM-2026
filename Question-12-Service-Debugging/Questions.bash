#!/usr/bin/env bash
cat << 'TASK'
QUESTION 12 — Troubleshoot a Service with no Endpoints
Reference: https://kubernetes.io/docs/concepts/services-networking/service/

In namespace 'svc-lab' the Service 'store-svc' returns no endpoints, so traffic
to it fails. The deployment 'store' is healthy with 3 running pods.

  1. Diagnose why store-svc has 0 endpoints.
  2. Fix it so the Service selects the deployment's pods.
Final state: store-svc has 3 endpoint addresses.
TASK
