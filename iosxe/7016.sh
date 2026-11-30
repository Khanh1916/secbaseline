#!/bin/bash

# AAA accounting must send records to a server: aaa new-model, an
# "aaa accounting exec" method list and an "aaa accounting commands 15" method
# list (default or named) that record start-stop or stop-only to a server group
# (tacacs+, radius or a named group).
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

METHOD='[^[:space:]]+[[:space:]]+(start-stop|stop-only)([[:space:]]+broadcast)?[[:space:]]+group[[:space:]]+[^[:space:]]+'
if grep -qE '^aaa new-model([[:space:]]|$)' "$CONFIG" &&
  grep -qE "^aaa accounting exec[[:space:]]+$METHOD" "$CONFIG" &&
  grep -qE "^aaa accounting commands 15[[:space:]]+$METHOD" "$CONFIG"; then
  echo "PASS"
  exit 0
fi

echo "FAIL"
exit 1
