#!/bin/bash
# /etc/at.allow and /etc/at.deny are 0640 root:daemon.
pkg_install at
getent group daemon >/dev/null || skip "there is no group daemon"
echo root >/etc/at.allow
: >>/etc/at.deny
chown root:daemon /etc/at.allow /etc/at.deny
chmod 0640 /etc/at.allow /etc/at.deny
