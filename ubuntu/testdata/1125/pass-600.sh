#!/bin/bash
# /etc/passwd- is 0600 root:root.
cp /etc/passwd /etc/passwd-
chown root:root /etc/passwd-
chmod 0600 /etc/passwd-
