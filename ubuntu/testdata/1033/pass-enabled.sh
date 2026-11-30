#!/bin/bash
# ntp is installed and enabled, and no other time daemon is.
timesync_none
pkg_install ntpsec
systemctl enable ntpsec
