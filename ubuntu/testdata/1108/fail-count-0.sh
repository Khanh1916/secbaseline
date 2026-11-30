#!/bin/bash
# ClientAliveCountMax 0 disconnects nobody.
sshd_first 'ClientAliveInterval 300' 'ClientAliveCountMax 0'
