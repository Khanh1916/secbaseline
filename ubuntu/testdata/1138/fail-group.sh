#!/bin/bash
# /etc/crontab belongs to a group other than root.
cron_install
groupadd -f cronjobs
chown root:cronjobs /etc/crontab
chmod 0600 /etc/crontab
