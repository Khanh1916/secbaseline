#!/bin/bash

# No regular file on a local filesystem may be writable by everyone (the
# sticky bit check covers world-writable directories). Scan every local
# filesystem (network mounts are skipped by df --local; -xdev keeps each find
# on its own filesystem so nothing is scanned twice). Symbolic links, sockets
# and device nodes are not regular files. Like the CIS audit, the scan leaves
# out per-user runtime directories, snaps and the trees of container runtimes.
files=$(df --local -P 2>/dev/null | awk 'NR > 1 {print $6}' | while read -r mnt; do
  find "$mnt" -xdev \( -path /proc -o -path /sys -o -path /run/user -o -path /snap \
    -o -path '*/containerd' -o -path '*/kubelet/pods' -o -path '*/kubelet/plugins' \) -prune \
    -o -type f -perm -0002 -print 2>/dev/null
done | sort -u)

if [ -n "$files" ]; then
  echo "$files" | head -n 20 | sed 's/^/INFO: /'
  echo "FAIL: Found $(echo "$files" | wc -l) world-writable files"
  exit 1
fi

echo "PASS: no regular file on local filesystems is writable by everyone"
exit 0
