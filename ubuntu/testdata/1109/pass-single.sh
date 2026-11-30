#!/bin/bash
# MaxStartups 10 refuses every connection past 10.
sshd_first 'MaxStartups 10'
