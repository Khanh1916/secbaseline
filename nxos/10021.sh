#!/bin/bash

# CDP must be off: no cdp enable, globally. NX-OS runs CDP on every interface
# unless it is turned off globally, and it advertises the platform, software
# version and addresses to every neighbor; the running configuration shows
# only the "no" form.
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

if grep -qE '^no cdp enable[[:space:]]*$' "$CONFIG"; then
  echo "PASS"
  exit 0
fi

echo "FAIL"
exit 1
