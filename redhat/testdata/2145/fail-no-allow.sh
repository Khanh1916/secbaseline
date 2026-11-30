#!/bin/bash
# There is only a /etc/cron.deny: every other user may use crontab.
cron_install
rm -f /etc/cron.allow
: >/etc/cron.deny
chmod 0600 /etc/cron.deny
