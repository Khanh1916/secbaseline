#!/bin/bash
# /etc/group- belongs to another user.
cp /etc/group /etc/group-
chown 1700 /etc/group-
