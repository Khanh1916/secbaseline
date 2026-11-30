#!/bin/bash
# MACs lists only SHA-2 MACs.
sshd_first 'MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256'
