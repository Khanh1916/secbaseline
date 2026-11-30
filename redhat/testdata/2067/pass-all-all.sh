#!/bin/bash
# /etc/hosts.deny denies everything.
libwrap_ensure
echo 'ALL: ALL' >>/etc/hosts.deny
