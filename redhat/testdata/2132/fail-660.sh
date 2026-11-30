#!/bin/bash
# /etc/gshadow- is writable by its group.
touch /etc/gshadow-
chmod 0660 /etc/gshadow-
