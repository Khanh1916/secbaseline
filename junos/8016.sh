#!/bin/bash

# AAA accounting must send records to a server: system accounting records
# login and interactive-commands events to a tacplus or radius destination, and
# is not deactivated.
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

if awk '
  { sub(/[ \t\r]+$/, "") }
  /^set system accounting events / { events[$5] = 1 }
  /^set system accounting destination (tacplus|radius)( |$)/ { dest = 1 }
  /^deactivate system( accounting)?$/ { off = 1 }
  END { exit !(events["login"] && events["interactive-commands"] && dest && !off) }
' "$CONFIG"; then
  echo "PASS"
  exit 0
fi

echo "FAIL"
exit 1
