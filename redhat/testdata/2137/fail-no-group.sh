#!/bin/bash
# pam_wheel names no group, so it allows the members of wheel.
{ echo 'auth required pam_wheel.so use_uid'; cat /etc/pam.d/su 2>/dev/null || true; } >/tmp/su
mv /tmp/su /etc/pam.d/su
