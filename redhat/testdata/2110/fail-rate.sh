#!/bin/bash
# MaxStartups 10:20:60 drops too few connections.
sshd_first 'MaxStartups 10:20:60'
