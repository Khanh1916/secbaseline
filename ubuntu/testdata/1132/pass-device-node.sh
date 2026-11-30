#!/bin/bash
# A device node with a group that does not exist is not reported: udev owns devices.
mknod /dev/case-null c 1 3
chown root:4244 /dev/case-null
