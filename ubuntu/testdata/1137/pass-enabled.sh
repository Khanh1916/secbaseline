#!/bin/bash
# The cron daemon is installed and enabled.
cron_install
systemctl enable "$(cron_unit)"
