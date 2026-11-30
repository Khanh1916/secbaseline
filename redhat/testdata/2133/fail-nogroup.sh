#!/bin/bash
# A file belongs to root and GID 4243, which does not exist.
touch /var/tmp/orphan
chown root:4243 /var/tmp/orphan
