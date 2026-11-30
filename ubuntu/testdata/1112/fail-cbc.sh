#!/bin/bash
# Ciphers includes a CBC cipher.
sshd_first 'Ciphers aes128-ctr,aes256-cbc'
