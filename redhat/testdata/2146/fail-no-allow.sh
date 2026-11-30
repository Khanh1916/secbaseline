#!/bin/bash
# There is no /etc/at.allow: every user not in at.deny may use at.
pkg_install at
rm -f /etc/at.allow
