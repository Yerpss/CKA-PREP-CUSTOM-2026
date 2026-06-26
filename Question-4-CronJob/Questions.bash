#!/usr/bin/env bash
cat << 'TASK'
QUESTION 4 — CronJob
Reference: https://kubernetes.io/docs/concepts/workloads/controllers/cron-jobs/

In namespace 'batch', create a CronJob named  cleanup-job:
  - schedule: every 5 minutes  ("*/5 * * * *")
  - image: busybox:1.36
  - command: sh -c "date; echo cleanup done"
  - restartPolicy: OnFailure
  - successfulJobsHistoryLimit: 3
  - failedJobsHistoryLimit: 1
TASK
