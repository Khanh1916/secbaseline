#!/bin/bash

# root must be the only account with UID 0.
uid0=$(awk -F: '$3 == "0" {print $1}' /etc/passwd)
echo "INFO: UID 0 accounts: $(echo $uid0)"

if [ "$uid0" = root ]; then
  echo "PASS: root is the only UID 0 account"
  exit 0
fi

echo "FAIL: UID 0 accounts other than root, or no root: $(echo $uid0)"
exit 1
