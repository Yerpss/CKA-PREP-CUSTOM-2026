#!/usr/bin/env bash
cat << 'SOL'
sudo tee /etc/kubernetes/manifests/static-web.yaml >/dev/null <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: static-web
spec:
  containers:
  - name: web
    image: nginx:1.27
    ports:
    - containerPort: 80
YAML

# kubelet picks it up within ~20s
kubectl get pods -A | grep static-web
SOL
