#!/usr/bin/env bash
set -e
kubectl create namespace svc-lab --dry-run=client -o yaml | kubectl apply -f -
# Deployment pods labelled app=store
kubectl -n svc-lab create deployment store --image=nginx:1.27 --replicas=3 \
  --dry-run=client -o yaml | kubectl apply -f -
kubectl -n svc-lab patch deployment store --type=json \
  -p='[{"op":"add","path":"/spec/template/metadata/labels/app","value":"store"}]' >/dev/null 2>&1 || true
# Broken Service: selector points to a wrong label -> 0 endpoints
cat <<'YAML' | kubectl -n svc-lab apply -f -
apiVersion: v1
kind: Service
metadata:
  name: store-svc
spec:
  selector:
    app: storeapp        # WRONG on purpose
  ports:
  - port: 80
    targetPort: 80
YAML
kubectl -n svc-lab rollout status deploy/store
echo "Namespace 'svc-lab': Service 'store-svc' has the WRONG selector and 0 endpoints."
