#!/bin/bash
# /etc/group- is 0644 root:root.
cp /etc/group /etc/group-
chown root:root /etc/group-
chmod 0644 /etc/group-
