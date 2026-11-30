#!/bin/bash

# The cron daemon must be enabled and, on a running systemd, active, so that
# scheduled jobs (log rotation, updates, integrity checks) run. Its unit is
# crond.service on Red Hat and cron.service on Debian and SUSE. A host without
# a cron daemon schedules jobs another way (systemd timers): the control does
# not apply.
DAEMONS="/usr/sbin/crond /usr/sbin/cron /sbin/crond /sbin/cron"
UNITS="crond.service cron.service"

daemon=""
for f in $DAEMONS; do
  if [ -x "$f" ]; then
    daemon=$f
    break
  fi
done
if [ -z "$daemon" ]; then
  echo "NA: no cron daemon is installed"
  exit 0
fi
echo "INFO: cron daemon: $daemon"

enabled=""
for unit in $UNITS; do
  state=$(systemctl is-enabled "$unit" 2>/dev/null)
  case "$state" in
    "" | not-found) continue ;;
  esac
  echo "INFO: $unit: $state"
  case "$state" in
    enabled | enabled-runtime) enabled=$unit ;;
  esac
done

if [ -z "$enabled" ]; then
  echo "FAIL: the cron daemon is installed but not enabled"
  exit 1
fi

# Without a running systemd (a container, a chroot) only the boot-time state
# can be read.
if [ -d /run/systemd/system ]; then
  active=$(systemctl is-active "$enabled" 2>/dev/null)
  echo "INFO: $enabled is ${active:-unknown}"
  if [ "$active" != active ]; then
    echo "FAIL: the cron daemon is enabled but not running ($enabled is ${active:-unknown})"
    exit 1
  fi
fi

echo "PASS: the cron daemon is enabled ($enabled)"
exit 0
