#!/bin/bash
# Banner /etc/issue.net, which holds a warning.
echo 'Authorized uses only. All activity may be monitored and reported.' >/etc/issue.net
sshd_first 'Banner /etc/issue.net'
