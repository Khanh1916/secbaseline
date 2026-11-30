#!/bin/bash
# /etc/cron.monthly is readable by everyone.
cron_install
chown root:root /etc/cron.monthly
chmod 0755 /etc/cron.monthly
