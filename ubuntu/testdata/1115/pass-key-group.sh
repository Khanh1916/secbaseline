#!/bin/bash
# The host keys are 0640 with the ssh_keys group.
getent group ssh_keys >/dev/null || groupadd -r ssh_keys
chgrp ssh_keys /etc/ssh/ssh_host_*_key
chmod 0640 /etc/ssh/ssh_host_*_key
