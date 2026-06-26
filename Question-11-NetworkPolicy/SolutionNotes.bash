#!/usr/bin/env bash
cat << 'SOL'
cat <<'YAML' | kubectl -n netpol-lab apply -f -
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: default-deny-ingress
spec:
  podSelector: {}
  policyTypes: ["Ingress"]
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-frontend
spec:
  podSelector:
    matchLabels: { app: api }
  policyTypes: ["Ingress"]
  ingress:
  - from:
    - podSelector:
        matchLabels: { role: frontend }
    ports:
    - protocol: TCP
      port: 80
YAML

# Test (with an enforcing CNI):
kubectl -n netpol-lab exec frontend -- wget -qO- --timeout=3 api    # works
kubectl -n netpol-lab exec attacker -- wget -qO- --timeout=3 api    # times out
SOL
