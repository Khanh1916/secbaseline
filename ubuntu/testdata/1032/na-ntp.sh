#!/bin/bash
# The clock is synchronized by ntp, so the chrony control does not apply.
pkg_remove chrony
timesync_none
pkg_install ntpsec
systemctl enable ntpsec
