#!/bin/bash

# TCP Wrappers protects only the services linked against libwrap. Without the
# library (RHEL 8 and later no longer ship it) no service reads /etc/hosts.allow
# or /etc/hosts.deny, so the control does not apply.
LIBWRAP="/lib/libwrap.so.0 /lib64/libwrap.so.0 /usr/lib/libwrap.so.0 /usr/lib64/libwrap.so.0 /lib/*-linux-gnu/libwrap.so.0 /usr/lib/*-linux-gnu/libwrap.so.0"

libwrap=""
for f in $LIBWRAP; do
  if [ -e "$f" ]; then
    libwrap=$f
    break
  fi
done
if [ -z "$libwrap" ]; then
  echo "NA: libwrap is not installed, so no service uses TCP Wrappers"
  exit 0
fi
echo "INFO: libwrap: $libwrap"

# /etc/hosts.allow must hold at least one rule (a line that is not a comment).
FILE=/etc/hosts.allow

if [ -f "$FILE" ] && grep -v '^[[:space:]]*#' "$FILE" | grep -q '[a-zA-Z0-9]'; then
  echo "PASS: $FILE exists and contains at least one allow rule"
  exit 0
fi

echo "FAIL: $FILE does not exist or contains no allow rules"
exit 1
