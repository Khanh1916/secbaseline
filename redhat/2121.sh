#!/bin/bash

# No two entries in /etc/group may share a GID.
dups=$(cut -d: -f3 /etc/group | sort | uniq -d)

if [ -n "$dups" ]; then
  for d in $dups; do
    echo "INFO: GID $d: $(awk -F: -v d="$d" '$3 == d {print $1}' /etc/group | tr '\n' ' ')"
  done
  echo "FAIL: duplicate GIDs in /etc/group: $(echo $dups)"
  exit 1
fi

echo "PASS: no duplicate GIDs in /etc/group"
exit 0
