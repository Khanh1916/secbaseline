#!/bin/bash
# /etc/hosts.allow holds only comments.
libwrap_ensure
echo '# /etc/hosts.allow: list of hosts that are allowed to access the system.' >/etc/hosts.allow
