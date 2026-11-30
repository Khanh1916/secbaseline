#!/bin/bash
# use_pty is one of several options.
pkg_install sudo
sed -i '/use_pty/d' /etc/sudoers
echo 'Defaults env_reset, use_pty, timestamp_timeout=15' >>/etc/sudoers
