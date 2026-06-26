#!/usr/bin/env bash
source "$(dirname "$0")/../scripts/_check.bash"
SNAP=/opt/etcd-backup/snapshot.db
if sudo test -f "$SNAP"; then pass "snapshot file exists"; else fail "snapshot file $SNAP missing"; fi
if sudo test -s "$SNAP"; then pass "snapshot file is non-empty"; else fail "snapshot file is empty"; fi
if ETCDCTL_API=3 sudo etcdctl snapshot status "$SNAP" >/dev/null 2>&1; then
  pass "snapshot status valid"
else
  fail "etcdctl snapshot status failed (check etcdctl is installed)"
fi
finish
