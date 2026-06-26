#!/usr/bin/env bash
cat << 'SOL'
cat <<'YAML' | kubectl -n init-lab apply -f -
apiVersion: v1
kind: Pod
metadata:
  name: app-with-init
spec:
  volumes:
  - name: workdir
    emptyDir: {}
  initContainers:
  - name: setup
    image: busybox:1.36
    command: ["sh","-c","echo ready > /work/status"]
    volumeMounts:
    - name: workdir
      mountPath: /work
  containers:
  - name: app
    image: nginx:1.27
    volumeMounts:
    - name: workdir
      mountPath: /work
YAML
SOL
