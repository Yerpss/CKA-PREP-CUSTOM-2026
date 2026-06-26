#!/usr/bin/env bash
cat << 'SOL'
cat <<'YAML' | kubectl -n batch apply -f -
apiVersion: batch/v1
kind: CronJob
metadata:
  name: cleanup-job
spec:
  schedule: "*/5 * * * *"
  successfulJobsHistoryLimit: 3
  failedJobsHistoryLimit: 1
  jobTemplate:
    spec:
      template:
        spec:
          restartPolicy: OnFailure
          containers:
          - name: cleanup
            image: busybox:1.36
            command: ["sh","-c","date; echo cleanup done"]
YAML
SOL
