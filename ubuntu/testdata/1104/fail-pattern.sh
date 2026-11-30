#!/bin/bash
# PermitUserEnvironment allows some variables.
sshd_first 'PermitUserEnvironment LANG,LC_*'
