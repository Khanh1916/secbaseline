#!/bin/bash

# Idle or dead TCP sessions to and from the device must be detected and
# closed: service tcp-keepalives-in and service tcp-keepalives-out.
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

if grep -qE '^service tcp-keepalives-in[[:space:]]*$' "$CONFIG" &&
  grep -qE '^service tcp-keepalives-out[[:space:]]*$' "$CONFIG"; then
  echo "PASS"
  exit 0
fi

echo "FAIL"
exit 1
