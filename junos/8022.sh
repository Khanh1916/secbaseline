#!/bin/bash

# LLDP must be off: it advertises the system name, description and management
# addresses to every neighbor. Junos runs LLDP on the interfaces named under
# protocols lldp interface (all for every interface; EX switches ship with
# that). It counts as off when it is disabled or deactivated globally, or when
# every interface it is configured on is disabled or deactivated.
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
  /^set protocols lldp disable$/ { off = 1 }
  /^deactivate protocols( lldp)?$/ { off = 1 }
  /^set protocols lldp interface [^ ]+ disable$/ { dis[$5] = 1; next }
  /^set protocols lldp interface / { on[$5] = 1 }
  /^deactivate protocols lldp interface [^ ]+$/ { dis[$5] = 1 }
  END {
    if (off) exit 0
    for (i in on) if (!(i in dis)) exit 1
    exit 0
  }
' "$CONFIG"; then
  echo "PASS"
  exit 0
fi

echo "FAIL"
exit 1
