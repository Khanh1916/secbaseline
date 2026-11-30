#!/bin/bash
# /etc/hosts.deny is 0644 root:root.
libwrap_ensure
touch /etc/hosts.deny
chown root:root /etc/hosts.deny
chmod 644 /etc/hosts.deny
