#!/usr/bin/env bash
cat << 'TASK'
QUESTION 3 — ConfigMap & Secret injection
Reference: https://kubernetes.io/docs/concepts/configuration/configmap/

In namespace 'config-lab':
  1. Create a ConfigMap  app-config  with: APP_MODE=production, LOG_LEVEL=info
  2. Create a Secret  app-secret  with: DB_PASSWORD=s3cr3t
  3. Create a Pod  configured-app  (image nginx:1.27) that:
       - sets env var APP_MODE from the ConfigMap key APP_MODE
       - mounts the Secret as a volume at  /etc/app-secret
  Pod must reach Running.
TASK
