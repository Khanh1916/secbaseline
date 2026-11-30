#!/bin/bash
# su is not restricted (the distribution's pam_wheel line, if any, is commented out).
sed -i '/pam_wheel/d' /etc/pam.d/su 2>/dev/null || true
