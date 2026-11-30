#!/bin/bash

# chrony must be enabled, unless the clock is synchronized by another daemon
# (ntpd, systemd-timesyncd): a host runs one time synchronization daemon, and
# only the control of that daemon applies. Unit names differ between
# distributions, and aliases report "alias", so the real names are listed.
UNITS="chrony.service chronyd.service"
OTHERS="ntpsec.service ntpd.service ntp.service systemd-timesyncd.service"

for unit in $UNITS; do
  state=$(systemctl is-enabled "$unit" 2>/dev/null)
  echo "INFO: $unit: ${state:-not-found}"
  case "$state" in
    enabled | enabled-runtime)
      echo "PASS: chrony is enabled ($unit)"
      exit 0
      ;;
  esac
done

for unit in $OTHERS; do
  state=$(systemctl is-enabled "$unit" 2>/dev/null)
  case "$state" in
    enabled | enabled-runtime)
      echo "INFO: $unit: $state"
      echo "NA: the clock is synchronized by $unit, not by chrony"
      exit 0
      ;;
  esac
done

echo "FAIL: chrony is not installed or not enabled, and no other time synchronization daemon is enabled"
exit 1
