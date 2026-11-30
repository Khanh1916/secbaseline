#!/bin/bash
# Group root may read the host keys.
chown root:root /etc/ssh/ssh_host_*_key
chmod 0640 /etc/ssh/ssh_host_*_key
