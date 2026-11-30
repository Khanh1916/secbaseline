#!/bin/bash
# ntpd is installed and enabled, and no other time daemon is.
timesync_none
pkg_install ntp
systemctl enable ntpd
