#!/bin/bash
# /etc/gshadow- is 0640 root:root.
touch /etc/gshadow-
chown root:root /etc/gshadow-
chmod 0640 /etc/gshadow-
