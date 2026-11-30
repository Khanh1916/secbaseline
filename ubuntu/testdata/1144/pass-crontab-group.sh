#!/bin/bash
# /etc/cron.allow is 0640 root:crontab (the group of crontab on Debian and Ubuntu).
cron_install
echo root >/etc/cron.allow
chown root:crontab /etc/cron.allow
chmod 0640 /etc/cron.allow
rm -f /etc/cron.deny
