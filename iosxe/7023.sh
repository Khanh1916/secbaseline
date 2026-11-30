#!/bin/bash

# Unicast reverse path forwarding (uRPF) must drop packets with spoofed source
# addresses: an interface has ip (or ipv6) verify unicast source reachable-via
# rx (strict) or any (loose), or the older ip verify unicast reverse-path. The
# configuration does not say which interfaces face untrusted networks, so at
# least one interface must verify sources; set CHECKLIST_URPF_INTERFACES to
# the interfaces that must (names as in the configuration, space- or
# comma-separated, for example "GigabitEthernet0/0/0 GigabitEthernet0/0/1").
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

if awk -v want="${CHECKLIST_URPF_INTERFACES:-}" '
  { sub(/[ \t\r]+$/, "") }
  /^interface[ \t]/ { iface = $2; next }
  /^[^ \t]/ { iface = ""; next }
  iface != "" && ($1 == "ip" || $1 == "ipv6") && $2 == "verify" && $3 == "unicast" &&
    (($4 == "source" && $5 == "reachable-via" && ($6 == "rx" || $6 == "any")) || $4 == "reverse-path") {
    on[iface] = 1
  }
  END {
    n = split(want, w, /[ ,]+/)
    named = 0
    for (i = 1; i <= n; i++) {
      if (w[i] == "") continue
      named++
      if (!(w[i] in on)) exit 1
    }
    if (named > 0) exit 0
    for (i in on) exit 0
    exit 1
  }
' "$CONFIG"; then
  echo "PASS"
  exit 0
fi

echo "FAIL"
exit 1
