#!/usr/bin/env bash
cat << 'SOL'
kubectl -n dns-lab expose deployment web --name=web-svc --port=80 --target-port=80

# Verify endpoints
kubectl -n dns-lab get endpoints web-svc

# Verify DNS resolution
kubectl -n dns-lab run dnsutils --rm -it --restart=Never \
  --image=busybox:1.36 -- nslookup web-svc.dns-lab.svc.cluster.local
SOL
