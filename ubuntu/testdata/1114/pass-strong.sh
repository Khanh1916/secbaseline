#!/bin/bash
# KexAlgorithms lists no SHA-1 method.
sshd_first 'KexAlgorithms curve25519-sha256,diffie-hellman-group16-sha512'
