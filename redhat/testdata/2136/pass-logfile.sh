#!/bin/bash
# sudoers.d sets a log file.
pkg_install sudo
echo 'Defaults logfile="/var/log/sudo.log"' >/etc/sudoers.d/cis
