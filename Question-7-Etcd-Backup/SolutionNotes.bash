#!/usr/bin/env bash
cat << 'SOL'
ETCDCTL_API=3 sudo etcdctl snapshot save /opt/etcd-backup/snapshot.db \
  --endpoints=https://127.0.0.1:2379 \
  --cacert=/etc/kubernetes/pki/etcd/ca.crt \
  --cert=/etc/kubernetes/pki/etcd/server.crt \
  --key=/etc/kubernetes/pki/etcd/server.key

# Verify
ETCDCTL_API=3 sudo etcdctl snapshot status /opt/etcd-backup/snapshot.db -w table
SOL
