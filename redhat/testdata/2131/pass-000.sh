#!/bin/bash
# /etc/gshadow is 0000 root:root.
touch /etc/gshadow
chown root:root /etc/gshadow
chmod 0000 /etc/gshadow
