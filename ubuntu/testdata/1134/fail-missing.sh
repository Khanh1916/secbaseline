#!/bin/bash
# sudoers does not set use_pty.
pkg_install sudo
sed -i '/use_pty/d' /etc/sudoers
rm -f /etc/sudoers.d/*
