#!/bin/bash
# /etc/at.allow lists root and is 0640 root:root; there is no at.deny.
pkg_install at
echo root >/etc/at.allow
chown root:root /etc/at.allow
chmod 0640 /etc/at.allow
rm -f /etc/at.deny
