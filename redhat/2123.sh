#!/bin/bash

# No two entries in /etc/group may share a group name.
dups=$(cut -d: -f1 /etc/group | sort | uniq -d)

if [ -n "$dups" ]; then
  for d in $dups; do
    echo "INFO: group name $d: $(awk -F: -v d="$d" '$1 == d {print $1}' /etc/group | tr '\n' ' ')"
  done
  echo "FAIL: duplicate group names in /etc/group: $(echo $dups)"
  exit 1
fi

echo "PASS: no duplicate group names in /etc/group"
exit 0
