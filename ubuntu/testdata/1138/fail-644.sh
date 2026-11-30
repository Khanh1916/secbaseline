#!/bin/bash
# /etc/crontab is readable by everyone.
cron_install
chown root:root /etc/crontab
chmod 0644 /etc/crontab
