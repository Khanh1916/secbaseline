#!/bin/bash
# /etc/gshadow is readable by everyone.
touch /etc/gshadow
chmod 0644 /etc/gshadow
