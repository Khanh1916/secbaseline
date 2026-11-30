#!/bin/bash
# An account has an empty password.
echo 'nopass:x:1502:0::/:/bin/sh' >>/etc/passwd
echo 'nopass::19000:0:99999:7:::' >>/etc/shadow
