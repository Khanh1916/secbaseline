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

PACKAGES="tcpd"

# A package counts as installed unless dpkg knows it only by its leftover
# configuration files (removed, not purged) or not at all.
installed() {
  case "$(dpkg-query -W -f='${db:Status-Status}' "$1" 2>/dev/null)" in
    "" | not-installed | config-files) return 1 ;;
  esac
  return 0
}

missing=""
for p in $PACKAGES; do
  installed "$p" || missing="$missing $p"
done

if [ -n "$missing" ]; then
  echo "FAIL: TCP Wrappers is not installed; missing:$missing"
  exit 1
fi

echo "PASS: TCP Wrappers is installed ($PACKAGES)"
exit 0
