#!/bin/bash

# AAA accounting must send records to a server: an "aaa accounting exec" and an
# "aaa accounting commands" method list (default or named) that record
# start-stop or stop-only to a server group (tacacs+, radius or a named group).
if [ $# -ne 1 ]; then
  echo "FAIL"
  exit 1
fi

CONFIG="$1"
if [ ! -f "$CONFIG" ]; then
  echo "FAIL"
  exit 1
fi

if ! grep -qvE '^[[:space:]]*([!#].*)?$' "$CONFIG"; then
  echo "FAIL"
  exit 1
fi

METHOD='[^[:space:]]+[[:space:]]+(start-stop|stop-only)[[:space:]]+group[[:space:]]+[^[:space:]]+'
if grep -qE "^aaa accounting exec[[:space:]]+$METHOD" "$CONFIG" &&
  grep -qE "^aaa accounting commands[[:space:]]+$METHOD" "$CONFIG"; then
  echo "PASS"
  exit 0
fi

echo "FAIL"
exit 1
