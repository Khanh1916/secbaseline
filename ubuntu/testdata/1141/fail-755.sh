#!/bin/bash
# /etc/cron.weekly is readable by everyone.
cron_install
chown root:root /etc/cron.weekly
chmod 0755 /etc/cron.weekly
