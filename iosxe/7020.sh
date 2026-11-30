#!/bin/bash

# IP source routing must be off: no ip source-route (IOS XE accepts source-routed
# packets unless it is turned off).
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

if grep -qE '^no ip source-route[[:space:]]*$' "$CONFIG"; then
  echo "PASS"
  exit 0
fi

echo "FAIL"
exit 1
