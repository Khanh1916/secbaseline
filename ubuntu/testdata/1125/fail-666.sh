#!/bin/bash
# /etc/passwd- is writable by everyone.
cp /etc/passwd /etc/passwd-
chmod 0666 /etc/passwd-
