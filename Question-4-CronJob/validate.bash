#!/usr/bin/env bash
source "$(dirname "$0")/../scripts/_check.bash"
NS=batch
assert "CronJob cleanup-job exists" kubectl -n $NS get cronjob cleanup-job
SCH=$(kubectl -n $NS get cronjob cleanup-job -o jsonpath='{.spec.schedule}' 2>/dev/null)
assert_eq "schedule" "*/5 * * * *" "$SCH"
IMG=$(kubectl -n $NS get cronjob cleanup-job -o jsonpath='{.spec.jobTemplate.spec.template.spec.containers[0].image}' 2>/dev/null)
assert_eq "image" "busybox:1.36" "$IMG"
SH=$(kubectl -n $NS get cronjob cleanup-job -o jsonpath='{.spec.successfulJobsHistoryLimit}' 2>/dev/null)
assert_eq "successfulJobsHistoryLimit" "3" "$SH"
FH=$(kubectl -n $NS get cronjob cleanup-job -o jsonpath='{.spec.failedJobsHistoryLimit}' 2>/dev/null)
assert_eq "failedJobsHistoryLimit" "1" "$FH"
RP=$(kubectl -n $NS get cronjob cleanup-job -o jsonpath='{.spec.jobTemplate.spec.template.spec.restartPolicy}' 2>/dev/null)
assert_eq "restartPolicy" "OnFailure" "$RP"
finish
