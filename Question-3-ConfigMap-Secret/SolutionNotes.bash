#!/usr/bin/env bash
cat << 'SOL'
kubectl -n config-lab create configmap app-config \
  --from-literal=APP_MODE=production --from-literal=LOG_LEVEL=info
kubectl -n config-lab create secret generic app-secret \
  --from-literal=DB_PASSWORD=s3cr3t

cat <<'YAML' | kubectl -n config-lab apply -f -
apiVersion: v1
kind: Pod
metadata:
  name: configured-app
spec:
  containers:
  - name: app
    image: nginx:1.27
    env:
    - name: APP_MODE
      valueFrom:
        configMapKeyRef: { name: app-config, key: APP_MODE }
    volumeMounts:
    - name: sec
      mountPath: /etc/app-secret
      readOnly: true
  volumes:
  - name: sec
    secret:
      secretName: app-secret
YAML
SOL
