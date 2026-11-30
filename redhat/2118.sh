#!/bin/bash

# Every account in /etc/passwd must keep its password in /etc/shadow: the
# password field of /etc/passwd is "x".
bad=$(awk -F: '$2 != "x" {print $1}' /etc/passwd)

if [ -n "$bad" ]; then
  echo "$bad" | head -n 20 | sed 's/^/INFO: password field is not x: /'
  echo "FAIL: $(echo "$bad" | wc -l) accounts do not use shadowed passwords"
  exit 1
fi

echo "PASS: every account in /etc/passwd uses a shadowed password"
exit 0
