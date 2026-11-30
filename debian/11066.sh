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

# /etc/hosts.deny must deny every service to every client with an active
# "ALL: ALL" rule (spacing is free; options may follow).
FILE=/etc/hosts.deny

if [ ! -f "$FILE" ]; then
  echo "FAIL: $FILE does not exist"
  exit 1
fi

if grep -Eq '^[[:space:]]*ALL[[:space:]]*:[[:space:]]*ALL[[:space:]]*(:|$)' "$FILE"; then
  echo "PASS: $FILE denies all services to all clients (ALL: ALL)"
  exit 0
fi

echo "FAIL: $FILE has no active ALL: ALL rule"
exit 1
