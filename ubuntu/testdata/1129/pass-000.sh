#!/bin/bash
# /etc/shadow- is 0000 root:root.
cp /etc/shadow /etc/shadow-
chown root:root /etc/shadow-
chmod 0000 /etc/shadow-
