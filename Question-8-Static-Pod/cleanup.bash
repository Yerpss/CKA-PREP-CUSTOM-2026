#!/usr/bin/env bash
sudo rm -f /etc/kubernetes/manifests/static-web.yaml
echo "Removed static-web manifest (kubelet will delete the mirror pod)."
