#!/bin/bash
# The logfile line is commented out.
pkg_install sudo
sed -i '/logfile/d' /etc/sudoers
rm -f /etc/sudoers.d/*
echo '# Defaults logfile=/var/log/sudo.log' >>/etc/sudoers
