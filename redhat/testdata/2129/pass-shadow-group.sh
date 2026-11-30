#!/bin/bash
# /etc/shadow is 0640 root:shadow.
getent group shadow >/dev/null || groupadd -r shadow
chown root:shadow /etc/shadow
chmod 0640 /etc/shadow
