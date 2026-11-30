#!/bin/bash
# Ciphers lists only AEAD and CTR ciphers.
sshd_first 'Ciphers aes256-gcm@openssh.com,aes128-ctr'
