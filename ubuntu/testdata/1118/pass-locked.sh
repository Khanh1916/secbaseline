#!/bin/bash
# No account has an empty password; one has a locked one.
echo 'svc:x:1501:0::/:/sbin/nologin' >>/etc/passwd
echo 'svc:!:19000:0:99999:7:::' >>/etc/shadow
