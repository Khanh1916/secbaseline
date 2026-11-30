#!/bin/bash
# chrony is installed and enabled, and no other time daemon is.
timesync_none
pkg_install chrony
systemctl enable chronyd
