#!/bin/bash

# No account may have an empty password field in /etc/shadow: it would log in
# without a password.
if [ ! -r /etc/shadow ]; then
  echo "FAIL: /etc/shadow cannot be read; run as root"
  exit 1
fi

bad=$(awk -F: '$2 == "" {print $1}' /etc/shadow)

if [ -n "$bad" ]; then
  echo "$bad" | head -n 20 | sed 's/^/INFO: empty password: /'
  echo "FAIL: $(echo "$bad" | wc -l) accounts have an empty password"
  exit 1
fi

echo "PASS: no account in /etc/shadow has an empty password"
exit 0
