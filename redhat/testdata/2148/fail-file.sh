#!/bin/bash
# A configuration file is writable by everyone.
: >/srv/shared.conf
chmod 0666 /srv/shared.conf
