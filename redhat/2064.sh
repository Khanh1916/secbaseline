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

if rpm -q tcp_wrappers &> /dev/null; then
  echo "PASS: TCP Wrappers (tcp_wrappers) is installed"
  exit 0
fi

echo "FAIL: TCP Wrappers (tcp_wrappers) is not installed"
exit 1
