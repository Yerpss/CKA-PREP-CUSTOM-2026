#!/usr/bin/env bash
cat << 'TASK'
QUESTION 11 — NetworkPolicy (default-deny + selective allow)
Reference: https://kubernetes.io/docs/concepts/services-networking/network-policies/

In namespace 'netpol-lab':
  1. Create a default-deny ingress policy named  default-deny-ingress  that
     selects ALL pods and denies all incoming traffic.
  2. Create a policy named  allow-frontend  that allows ingress to pods
     labeled  app=api  ONLY from pods labeled  role=frontend, on TCP port 80.

Result: 'frontend' can reach 'api' on 80; 'attacker' cannot.
TASK
