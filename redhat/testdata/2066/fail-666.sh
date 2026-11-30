#!/bin/bash
# /etc/hosts.allow is writable by everyone.
libwrap_ensure
touch /etc/hosts.allow
chown root:root /etc/hosts.allow
chmod 666 /etc/hosts.allow
