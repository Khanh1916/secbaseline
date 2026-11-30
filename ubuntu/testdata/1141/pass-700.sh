#!/bin/bash
# /etc/cron.weekly is 0700 root:root.
cron_install
chown root:root /etc/cron.weekly
chmod 0700 /etc/cron.weekly
