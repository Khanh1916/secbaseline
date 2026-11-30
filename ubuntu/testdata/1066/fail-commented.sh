#!/bin/bash
# The deny-all rule in /etc/hosts.deny is commented out.
libwrap_ensure
echo '# ALL: ALL' >>/etc/hosts.deny
