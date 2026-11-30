#!/bin/bash
# /etc/cron.allow is readable by everyone.
cron_install
echo root >/etc/cron.allow
chown root:root /etc/cron.allow
chmod 0644 /etc/cron.allow
rm -f /etc/cron.deny
