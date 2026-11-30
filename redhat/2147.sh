#!/bin/bash

# systemd-journald must be enabled and, on a running systemd, active: it
# collects the messages of the kernel, early boot and every service. It is a
# static unit that systemd starts itself, so masking it is what turns it off.
UNIT=systemd-journald.service

state=$(systemctl is-enabled "$UNIT" 2>/dev/null)
echo "INFO: $UNIT: ${state:-not-found}"
case "$state" in
  static | enabled | enabled-runtime | indirect) ;;
  *)
    echo "FAIL: systemd-journald is not enabled ($UNIT is ${state:-not-found})"
    exit 1
    ;;
esac

# Without a running systemd (a container, a chroot) only the boot-time state
# can be read.
if [ -d /run/systemd/system ]; then
  active=$(systemctl is-active "$UNIT" 2>/dev/null)
  echo "INFO: $UNIT is ${active:-unknown}"
  if [ "$active" != active ]; then
    echo "FAIL: systemd-journald is enabled but not running ($UNIT is ${active:-unknown})"
    exit 1
  fi
fi

echo "PASS: systemd-journald is enabled ($UNIT is $state)"
exit 0
