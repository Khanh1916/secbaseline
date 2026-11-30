#!/bin/bash
# /etc/cron.hourly is readable by everyone.
cron_install
chown root:root /etc/cron.hourly
chmod 0755 /etc/cron.hourly
