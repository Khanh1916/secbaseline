#!/bin/bash
# A file in /tmp (a sticky directory) is writable by everyone.
: >/tmp/scratch
chmod 0666 /tmp/scratch
