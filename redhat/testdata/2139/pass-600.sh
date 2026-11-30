#!/bin/bash
# /etc/crontab is 0600 root:root.
cron_install
chown root:root /etc/crontab
chmod 0600 /etc/crontab
