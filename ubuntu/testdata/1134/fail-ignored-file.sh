#!/bin/bash
# use_pty is in a sudoers.d file whose name has a dot, which sudo skips.
pkg_install sudo
sed -i '/use_pty/d' /etc/sudoers
rm -f /etc/sudoers.d/*
echo 'Defaults use_pty' >/etc/sudoers.d/cis.conf
