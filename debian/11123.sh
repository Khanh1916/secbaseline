#!/bin/bash

# The primary group (GID) of every account in /etc/passwd must exist in /etc/group.
bad=$(awk -F: 'NR == FNR {gid[$3] = 1; next} !($4 in gid) {print $1 " (GID " $4 ")"}' /etc/group /etc/passwd)

if [ -n "$bad" ]; then
  echo "$bad" | head -n 20 | sed 's/^/INFO: group does not exist: /'
  echo "FAIL: $(echo "$bad" | wc -l) accounts have a primary group missing from /etc/group"
  exit 1
fi

echo "PASS: every primary group in /etc/passwd exists in /etc/group"
exit 0
