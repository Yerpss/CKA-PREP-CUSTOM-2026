#!/usr/bin/env bash
cat << 'TASK'
QUESTION 7 — etcd Snapshot Backup
Reference: https://kubernetes.io/docs/tasks/administer-cluster/configure-upgrade-etcd/

On the control-plane node, take a snapshot backup of etcd:
  1. Save the snapshot to  /opt/etcd-backup/snapshot.db
  2. Use the etcd v3 API with the correct endpoint and TLS certs:
       --endpoints=https://127.0.0.1:2379
       --cacert=/etc/kubernetes/pki/etcd/ca.crt
       --cert=/etc/kubernetes/pki/etcd/server.crt
       --key=/etc/kubernetes/pki/etcd/server.key
  3. Confirm the snapshot is valid with  etcdctl snapshot status.
Final state: /opt/etcd-backup/snapshot.db exists and reports a valid status.
TASK
