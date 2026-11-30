#!/bin/bash
# /etc/cron.monthly is 0700 root:root.
cron_install
chown root:root /etc/cron.monthly
chmod 0700 /etc/cron.monthly
