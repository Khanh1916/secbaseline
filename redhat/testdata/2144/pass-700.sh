#!/bin/bash
# /etc/cron.d is 0700 root:root.
cron_install
chown root:root /etc/cron.d
chmod 0700 /etc/cron.d
