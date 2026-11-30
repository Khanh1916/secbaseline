#!/bin/bash
# /etc/cron.daily is 0700 root:root.
cron_install
chown root:root /etc/cron.daily
chmod 0700 /etc/cron.daily
