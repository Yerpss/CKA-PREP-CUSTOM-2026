#!/usr/bin/env bash
cat << 'TASK'
QUESTION 15 — Ingress with path-based routing
Reference: https://kubernetes.io/docs/concepts/services-networking/ingress/

In namespace 'ingress-lab' there are two Services: app1 and app2 (port 80).
Create an Ingress named  apps-ingress  for host  apps.local  that routes:
  - path  /app1  (Prefix)  ->  service app1:80
  - path  /app2  (Prefix)  ->  service app2:80
Use ingressClassName  nginx.
TASK
