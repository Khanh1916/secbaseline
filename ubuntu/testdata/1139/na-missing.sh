#!/bin/bash
# The cron daemon is installed, but there is no /etc/cron.hourly.
cron_install
rm -rf /etc/cron.hourly
