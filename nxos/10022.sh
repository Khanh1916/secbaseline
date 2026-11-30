#!/bin/bash

# LLDP must be off: no feature lldp line. NX-OS runs LLDP once feature lldp
# turns it on; it then advertises the system name, description and management
# addresses to every neighbor.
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

if grep -qE '^feature lldp[[:space:]]*$' "$CONFIG"; then
  echo "FAIL"
  exit 1
fi

echo "PASS"
exit 0
