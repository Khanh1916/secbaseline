#!/bin/bash
# /etc/shadow belongs to another group.
groupadd -f casegrp
chgrp casegrp /etc/shadow
chmod 0640 /etc/shadow
