#!/bin/bash
# sudoers sets use_pty and then turns it off.
pkg_install sudo
echo 'Defaults use_pty' >>/etc/sudoers
echo 'Defaults !use_pty' >/etc/sudoers.d/legacy
