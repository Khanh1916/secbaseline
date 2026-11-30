#!/bin/bash
# The clock is synchronized by chrony, so the ntp control does not apply.
pkg_remove ntp ntpsec
timesync_none
pkg_install chrony
systemctl enable chrony
