#!/bin/bash
# su is restricted to sugroup, which has a member.
groupadd sugroup
useradd -M -G sugroup suuser
{ echo 'auth required pam_wheel.so use_uid group=sugroup'; cat /etc/pam.d/su 2>/dev/null || true; } >/tmp/su
mv /tmp/su /etc/pam.d/su
