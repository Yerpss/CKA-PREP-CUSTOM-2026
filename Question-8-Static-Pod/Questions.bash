#!/usr/bin/env bash
cat << 'TASK'
QUESTION 8 — Static Pod
Reference: https://kubernetes.io/docs/tasks/configure-pod-container/static-pod/

On the control-plane node, create a STATIC POD (managed by the kubelet, not the
API server) named  static-web:
  - manifest placed in the kubelet static pod path (/etc/kubernetes/manifests)
  - image: nginx:1.27
  - container port 80
Once created, a mirror pod  static-web-<nodename>  will appear in the API.
TASK
