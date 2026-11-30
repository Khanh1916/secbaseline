#!/bin/bash

# No two entries in /etc/passwd may share a UID.
dups=$(cut -d: -f3 /etc/passwd | sort | uniq -d)

if [ -n "$dups" ]; then
  for d in $dups; do
    echo "INFO: UID $d: $(awk -F: -v d="$d" '$3 == d {print $1}' /etc/passwd | tr '\n' ' ')"
  done
  echo "FAIL: duplicate UIDs in /etc/passwd: $(echo $dups)"
  exit 1
fi

echo "PASS: no duplicate UIDs in /etc/passwd"
exit 0
