#!/bin/bash
# A file belongs to UID and GID 4242, which do not exist.
touch /var/tmp/orphan
chown 4242:4242 /var/tmp/orphan
