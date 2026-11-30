#!/bin/bash

# No two entries in /etc/passwd may share a user name.
dups=$(cut -d: -f1 /etc/passwd | sort | uniq -d)

if [ -n "$dups" ]; then
  for d in $dups; do
    echo "INFO: user name $d: $(awk -F: -v d="$d" '$1 == d {print $1}' /etc/passwd | tr '\n' ' ')"
  done
  echo "FAIL: duplicate user names in /etc/passwd: $(echo $dups)"
  exit 1
fi

echo "PASS: no duplicate user names in /etc/passwd"
exit 0
