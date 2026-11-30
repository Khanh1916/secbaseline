#!/bin/bash
# sshd -T cannot run (no host keys), and Ciphers only adds to the default.
rm -f /etc/ssh/ssh_host_*
sshd_first 'Ciphers +aes128-ctr'
