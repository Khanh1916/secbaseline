#!/bin/bash
# UsePAM is not set anywhere: the default is no.
sshd_config_set 'PermitRootLogin no'
rm -f /etc/ssh/sshd_config.d/*.conf
