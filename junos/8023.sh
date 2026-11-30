#!/bin/bash

# Unicast reverse path forwarding (uRPF) must drop packets with spoofed source
# addresses: a logical interface has family inet (or inet6) rpf-check, strict
# or mode loose, and neither it nor its interface is deactivated. The
# configuration does not say which interfaces face untrusted networks, so at
# least one interface must verify sources; set CHECKLIST_URPF_INTERFACES to
# the interfaces that must (ge-0/0/0 for any of its units, ge-0/0/0.0 for one
# unit; space- or comma-separated).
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
  $1 == "set" && $2 == "interfaces" && $4 == "unit" && $6 == "family" &&
    ($7 == "inet" || $7 == "inet6") && $8 == "rpf-check" { on[$3 "." $5] = 1 }
  $1 == "deactivate" && $2 == "interfaces" && NF == 3 { offif[$3] = 1 }
  $1 == "deactivate" && $2 == "interfaces" && $4 == "unit" && NF == 5 { off[$3 "." $5] = 1 }
  $1 == "deactivate" && $2 == "interfaces" && $4 == "unit" && $6 == "family" &&
    ($7 == "inet" || $7 == "inet6") && (NF == 7 || $8 == "rpf-check") { off[$3 "." $5] = 1 }
  END {
    for (u in on) {
      split(u, p, ".")
      if (!(u in off) && !(p[1] in offif)) { ok[u] = 1; ok[p[1]] = 1 }
    }
    n = split(want, w, /[ ,]+/)
    named = 0
    for (i = 1; i <= n; i++) {
      if (w[i] == "") continue
      named++
      if (!(w[i] in ok)) exit 1
    }
    if (named > 0) exit 0
    for (i in ok) exit 0
    exit 1
  }
' "$CONFIG"; then
  echo "PASS"
  exit 0
fi

echo "FAIL"
exit 1
