#!/bin/bash
# /etc/hosts.deny denies everything, written without a space.
libwrap_ensure
echo 'ALL:ALL' >>/etc/hosts.deny
