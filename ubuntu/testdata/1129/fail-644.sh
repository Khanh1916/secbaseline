#!/bin/bash
# /etc/shadow- is readable by everyone.
cp /etc/shadow /etc/shadow-
chmod 0644 /etc/shadow-
