#!/bin/bash

# Every file and directory on a local filesystem must belong to an existing
# user and group. Scan every local filesystem (network mounts are skipped by df
# --local; -xdev keeps each find on its own filesystem so nothing is scanned
# twice). Device nodes are left out: the kernel and udev own them, and in a
# container they keep the groups of the host.
files=$(df --local -P 2>/dev/null | awk 'NR > 1 {print $6}' | while read -r mnt; do
  find "$mnt" -xdev ! -type b ! -type c \( -nouser -o -nogroup \) -print 2>/dev/null
done | sort -u)

if [ -n "$files" ]; then
  echo "$files" | head -n 20 | sed 's/^/INFO: /'
  echo "FAIL: Found $(echo "$files" | wc -l) files or directories without an existing owner or group"
  exit 1
fi

echo "PASS: every file and directory on local filesystems has an existing owner and group"
exit 0
