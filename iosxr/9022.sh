#!/bin/bash

# LLDP must be off. IOS XR leaves LLDP off until the global lldp block turns
# it on everywhere, or lldp enable (shown as an lldp block holding enable)
# turns it on for one interface; it then advertises the system name,
# description and management addresses to every neighbor.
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
  /^lldp( |$)/ { on = 1 }
  /^interface[ \t]/ { iface = 1; sub_lldp = 0; next }
  /^[^ \t]/ { iface = 0; sub_lldp = 0; next }
  iface && $1 == "lldp" && $2 == "enable" { on = 1 }
  iface && $1 == "lldp" && NF == 1 { sub_lldp = 1; next }
  iface && sub_lldp && $1 == "enable" && NF == 1 { on = 1 }
  iface && $1 == "!" { sub_lldp = 0 }
  END { exit on }
' "$CONFIG"; then
  echo "PASS"
  exit 0
fi

echo "FAIL"
exit 1
