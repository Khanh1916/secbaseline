#!/bin/bash
# sshd -T cannot run (no host keys), and Ciphers is an explicit strong list.
rm -f /etc/ssh/ssh_host_*
sshd_first 'Ciphers aes256-gcm@openssh.com,aes128-ctr'
