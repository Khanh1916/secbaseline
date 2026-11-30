#!/bin/bash
# Two accounts share UID 1600.
echo 'one:x:1600:0::/:/bin/sh' >>/etc/passwd
echo 'two:x:1600:0::/:/bin/sh' >>/etc/passwd
