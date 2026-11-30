#!/bin/bash
# sudo is not installed.
pkg_remove sudo
rm -f /usr/bin/sudo /bin/sudo /etc/sudoers
