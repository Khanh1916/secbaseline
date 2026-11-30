#!/bin/bash
# sudoers sets no log file.
pkg_install sudo
sed -i '/logfile/d' /etc/sudoers
rm -f /etc/sudoers.d/*
