#!/bin/bash
# /etc/cron.daily is readable by everyone.
cron_install
chown root:root /etc/cron.daily
chmod 0755 /etc/cron.daily
