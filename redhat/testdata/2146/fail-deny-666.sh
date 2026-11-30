#!/bin/bash
# /etc/at.allow is protected, but /etc/at.deny is writable by everyone.
pkg_install at
echo root >/etc/at.allow
chown root:root /etc/at.allow
chmod 0640 /etc/at.allow
: >>/etc/at.deny
chmod 0666 /etc/at.deny
