#!/bin/bash
# ntp is not installed, and no other time daemon is enabled.
pkg_remove ntp ntpsec
timesync_none
