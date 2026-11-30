#!/bin/bash
# ClientAliveInterval 300 and ClientAliveCountMax 3.
sshd_first 'ClientAliveInterval 300' 'ClientAliveCountMax 3'
