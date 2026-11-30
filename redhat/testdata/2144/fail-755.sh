#!/bin/bash
# /etc/cron.d is readable by everyone.
cron_install
chown root:root /etc/cron.d
chmod 0755 /etc/cron.d
