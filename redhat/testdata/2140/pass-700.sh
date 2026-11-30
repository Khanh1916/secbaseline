#!/bin/bash
# /etc/cron.hourly is 0700 root:root.
cron_install
chown root:root /etc/cron.hourly
chmod 0700 /etc/cron.hourly
