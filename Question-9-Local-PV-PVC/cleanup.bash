#!/usr/bin/env bash
kubectl delete namespace storage-lab --ignore-not-found
kubectl delete pv data-pv --ignore-not-found
sudo rm -rf /mnt/data-pv
