#!/bin/bash
# ClientAliveInterval 5m; ClientAliveCountMax keeps its default of 3.
sshd_first 'ClientAliveInterval 5m'
