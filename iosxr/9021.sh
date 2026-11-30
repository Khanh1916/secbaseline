#!/bin/bash

# CDP must be off: no cdp line, globally or under an interface. IOS XR leaves
# CDP off until cdp turns it on; it then advertises the platform, software
# version and addresses to every neighbor. Global parameters such as
# cdp timer or cdp log adjacency changes do not turn it on.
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

if grep -qE '^[[:space:]]*cdp[[:space:]]*$' "$CONFIG"; then
  echo "FAIL"
  exit 1
fi

echo "PASS"
exit 0
