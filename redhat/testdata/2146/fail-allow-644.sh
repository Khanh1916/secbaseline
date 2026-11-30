#!/bin/bash
# /etc/at.allow is readable by everyone.
pkg_install at
echo root >/etc/at.allow
chown root:root /etc/at.allow
chmod 0644 /etc/at.allow
rm -f /etc/at.deny
