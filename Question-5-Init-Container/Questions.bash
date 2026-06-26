#!/usr/bin/env bash
cat << 'TASK'
QUESTION 5 — Init Container
Reference: https://kubernetes.io/docs/concepts/workloads/pods/init-containers/

In namespace 'init-lab', create a Pod named  app-with-init:
  - a shared emptyDir volume named  workdir  mounted at /work in both containers
  - an init container (busybox:1.36) that writes the text  ready  into
    /work/status  and then exits
  - a main container (nginx:1.27) that mounts the same volume at /work
Pod must reach Running, and /work/status in the main container must contain "ready".
TASK
