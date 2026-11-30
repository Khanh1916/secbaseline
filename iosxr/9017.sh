#!/bin/bash

# NTP must be authenticated: authenticate, and every NTP server or peer names
# a key (key <n>) that is defined (authentication-key) and trusted (trusted-key).
# IOS XR keeps NTP settings in an ntp block; single-line ntp commands count too.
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
  function stmt(   i, k) {
    if (w[1] == "authenticate") auth = 1
    else if (w[1] == "authentication-key") defined[w[2]] = 1
    else if (w[1] == "trusted-key") {
      for (i = 2; i <= n; i++) {
        if (w[i] == "-" && i > 2 && i < n) { for (k = w[i - 1] + 0; k <= w[i + 1] + 0; k++) trusted[k] = 1 }
        else trusted[w[i]] = 1
      }
    } else if (w[1] == "server" || w[1] == "peer") {
      servers++; k = ""
      for (i = 2; i < n; i++) if (w[i] == "key") k = w[i + 1]
      if (k == "") bad = 1; else used[k] = 1
    }
  }
  { sub(/[ \t\r]+$/, "") }
  $0 == "ntp" { inblock = 1; next }
  inblock && /^[ \t]/ { n = 0; for (i = 1; i <= NF; i++) w[++n] = $i; stmt(); next }
  { inblock = 0 }
  $1 == "ntp" { n = 0; for (i = 2; i <= NF; i++) w[++n] = $i; stmt() }
  END { if (!auth) exit 1 }
  END {
    if (servers == 0 || bad) exit 1
    for (k in used) if (!(k in defined) || !(k in trusted)) exit 1
    exit 0
  }
' "$CONFIG"; then
  echo "PASS"
  exit 0
fi

echo "FAIL"
exit 1
