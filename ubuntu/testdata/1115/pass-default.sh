#!/bin/bash
# The host keys made by ssh-keygen -A are 0600 root:root.
chown root:root /etc/ssh/ssh_host_*_key
chmod 0600 /etc/ssh/ssh_host_*_key
