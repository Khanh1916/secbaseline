#!/bin/bash
# /etc/cron.allow is protected, but /etc/cron.deny is writable by everyone.
cron_install
echo root >/etc/cron.allow
chown root:root /etc/cron.allow
chmod 0640 /etc/cron.allow
: >/etc/cron.deny
chmod 0666 /etc/cron.deny
