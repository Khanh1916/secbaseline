#!/bin/bash
# The clock is synchronized by systemd-timesyncd, so the chrony control does not apply.
pkg_remove chrony
timesync_none
pkg_install systemd-timesyncd
systemctl enable systemd-timesyncd
