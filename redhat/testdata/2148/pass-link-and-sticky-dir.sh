#!/bin/bash
# Symbolic links (always 0777) and a sticky world-writable directory are not
# world-writable files.
ln -s /etc/hostname /usr/local/hostname-link
mkdir -p /srv/drop
chmod 1777 /srv/drop
