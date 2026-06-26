#!/usr/bin/env bash
cat << 'TASK'
QUESTION 10 — Service DNS Resolution (CoreDNS)
Reference: https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/

Namespace 'dns-lab' has a deployment 'web' but no Service.
  1. Expose 'web' with a ClusterIP Service named  web-svc  on port 80
     (targetPort 80).
  2. Launch a temporary client pod and confirm DNS resolves
     web-svc.dns-lab.svc.cluster.local
  3. The Service must have at least one endpoint (the running web pods).
Final state: Service web-svc exists with >=1 endpoint address.
TASK
