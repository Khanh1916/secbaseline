#!/bin/bash

# NTP must be authenticated: every system ntp server names a key that is
# defined (authentication-key) and trusted (trusted-key). In set format a
# server's options may be on separate lines.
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
  /^set system ntp authentication-key / { defined[$5] = 1 }
  /^set system ntp trusted-key / { for (i = 5; i <= NF; i++) if ($i != "[" && $i != "]") trusted[$i] = 1 }
  /^set system ntp (server|peer) / {
    s = $5; servers[s] = 1
    for (i = 6; i < NF; i++) if ($i == "key") key[s] = $(i + 1)
  }
  /^deactivate system ntp/ { off = 1 }
  END {
    n = 0
    for (s in servers) {
      n++
      if (!(s in key)) exit 1
      if (!(key[s] in defined) || !(key[s] in trusted)) exit 1
    }
    exit !(n > 0 && !off)
  }
' "$CONFIG"; then
  echo "PASS"
  exit 0
fi

echo "FAIL"
exit 1
