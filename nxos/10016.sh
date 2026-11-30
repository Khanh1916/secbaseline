#!/bin/bash

# AAA accounting must send records to a server: "aaa accounting default"
# names a server group (NX-OS has one accounting method list).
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

if grep -qE '^aaa accounting default[[:space:]]+group[[:space:]]+[^[:space:]]+' "$CONFIG"; then
  echo "PASS"
  exit 0
fi

echo "FAIL"
exit 1
