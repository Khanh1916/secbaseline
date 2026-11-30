#!/bin/bash
# /etc/cron.d belongs to another user than root.
cron_install
useradd -M -r cronowner
chown cronowner:root /etc/cron.d
chmod 0700 /etc/cron.d
