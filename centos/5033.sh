#!/bin/bash

# ntp must be enabled, unless the clock is synchronized by another daemon
# (chrony, systemd-timesyncd): a host runs one time synchronization daemon, and
# only the control of that daemon applies. Unit names differ between
# distributions, and aliases report "alias", so the real names are listed.
UNITS="ntpsec.service ntpd.service ntp.service"
OTHERS="chrony.service chronyd.service systemd-timesyncd.service"

for unit in $UNITS; do
  state=$(systemctl is-enabled "$unit" 2>/dev/null)
  echo "INFO: $unit: ${state:-not-found}"
  case "$state" in
    enabled | enabled-runtime)
      echo "PASS: ntp is enabled ($unit)"
      exit 0
      ;;
  esac
done

for unit in $OTHERS; do
  state=$(systemctl is-enabled "$unit" 2>/dev/null)
  case "$state" in
    enabled | enabled-runtime)
      echo "INFO: $unit: $state"
      echo "NA: the clock is synchronized by $unit, not by ntp"
      exit 0
      ;;
  esac
done

echo "FAIL: ntp is not installed or not enabled, and no other time synchronization daemon is enabled"
exit 1
