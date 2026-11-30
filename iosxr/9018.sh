#!/bin/bash

# Log and debug messages must carry the date and time: service timestamps log
# datetime and service timestamps debug datetime (uptime stamps cannot be
# correlated with other devices).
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

if grep -qE '^service timestamps log datetime([[:space:]]|$)' "$CONFIG" &&
  grep -qE '^service timestamps debug datetime([[:space:]]|$)' "$CONFIG"; then
  echo "PASS"
  exit 0
fi

echo "FAIL"
exit 1
