#!/bin/bash
# /etc/cron.allow lists root and is 0640 root:root; there is no cron.deny.
cron_install
echo root >/etc/cron.allow
chown root:root /etc/cron.allow
chmod 0640 /etc/cron.allow
rm -f /etc/cron.deny
