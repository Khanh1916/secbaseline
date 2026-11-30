#!/bin/bash
# The clock is synchronized by chrony, so the ntp control does not apply.
pkg_remove ntp
timesync_none
pkg_install chrony
systemctl enable chronyd
