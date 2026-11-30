#!/bin/bash
# /etc/cron.allow is 0640 and /etc/cron.deny 0600, both root:root.
cron_install
echo root >/etc/cron.allow
chown root:root /etc/cron.allow
chmod 0640 /etc/cron.allow
: >/etc/cron.deny
chown root:root /etc/cron.deny
chmod 0600 /etc/cron.deny
