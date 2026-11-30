#!/bin/bash
# An account's primary group 4242 does not exist.
echo 'orphan:x:1603:4242::/:/bin/sh' >>/etc/passwd
