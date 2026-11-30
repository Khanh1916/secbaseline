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

# /etc/hosts.allow must belong to root:root with mode 0644 or stricter.
FILE=/etc/hosts.allow
MAX_MODE=0644

if [ ! -e "$FILE" ]; then
  echo "FAIL: $FILE does not exist"
  exit 1
fi

read -r mode owner group < <(stat -Lc '%a %U %G' "$FILE")
echo "INFO: $FILE: mode $mode, owner $owner:$group"

if [ "$owner" != root ] || [ "$group" != root ]; then
  echo "FAIL: $FILE must belong to root:root, not $owner:$group"
  exit 1
fi

if [ $((8#$mode & ~8#$MAX_MODE & 8#7777)) -ne 0 ]; then
  echo "FAIL: $FILE has mode $mode; it must be $MAX_MODE or stricter"
  exit 1
fi

echo "PASS: $FILE is $mode root:root ($MAX_MODE or stricter)"
exit 0
