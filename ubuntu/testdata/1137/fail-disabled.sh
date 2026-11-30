#!/bin/bash
# The cron daemon is installed but disabled.
cron_install
systemctl disable "$(cron_unit)"
