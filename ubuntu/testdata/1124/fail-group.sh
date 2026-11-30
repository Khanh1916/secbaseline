#!/bin/bash
# /etc/passwd belongs to another group.
groupadd -f casegrp
chgrp casegrp /etc/passwd
