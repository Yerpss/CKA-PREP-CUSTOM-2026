#!/usr/bin/env bash
set -e
sudo mkdir -p /opt/etcd-backup
echo "Backup directory /opt/etcd-backup created."
echo "etcdctl certs are typically under /etc/kubernetes/pki/etcd/ on the control plane."
