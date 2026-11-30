#!/bin/bash
# The clock is synchronized by ntpd, so the chrony control does not apply.
pkg_remove chrony
timesync_none
pkg_install ntp
systemctl enable ntpd
