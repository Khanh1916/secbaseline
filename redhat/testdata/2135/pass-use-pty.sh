#!/bin/bash
# sudoers.d sets use_pty.
pkg_install sudo
sed -i '/use_pty/d' /etc/sudoers
echo 'Defaults use_pty' >/etc/sudoers.d/cis
chmod 0440 /etc/sudoers.d/cis
