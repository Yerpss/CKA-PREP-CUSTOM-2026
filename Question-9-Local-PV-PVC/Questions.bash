#!/usr/bin/env bash
cat << 'TASK'
QUESTION 9 — PersistentVolume + PersistentVolumeClaim (hostPath)
Reference: https://kubernetes.io/docs/concepts/storage/persistent-volumes/

  1. Create a PersistentVolume  data-pv:
       - capacity 1Gi, accessMode ReadWriteOnce
       - hostPath  /mnt/data-pv
       - persistentVolumeReclaimPolicy: Retain
       - storageClassName: manual
  2. In namespace 'storage-lab', create a PVC  data-pvc:
       - request 1Gi, ReadWriteOnce, storageClassName: manual
  3. Create a Pod  data-pod  (image nginx:1.27) mounting the PVC at
     /usr/share/nginx/html.
Final state: PVC must be Bound to data-pv and the Pod must be Running.
TASK
