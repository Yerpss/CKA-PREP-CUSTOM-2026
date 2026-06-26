#!/usr/bin/env bash
cat << 'SOL'
NODE=$(kubectl get nodes --no-headers | awk 'NR==1{print $1}')
kubectl label node "$NODE" disktype=ssd --overwrite

cat <<'YAML' | kubectl -n sched-lab apply -f -
apiVersion: v1
kind: Pod
metadata:
  name: ssd-pod
spec:
  affinity:
    nodeAffinity:
      requiredDuringSchedulingIgnoredDuringExecution:
        nodeSelectorTerms:
        - matchExpressions:
          - key: disktype
            operator: In
            values: ["ssd"]
  containers:
  - name: app
    image: nginx:1.27
YAML
SOL
