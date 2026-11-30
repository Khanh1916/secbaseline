#!/bin/bash
# Two groups share GID 1600.
echo 'gone:x:1600:' >>/etc/group
echo 'gtwo:x:1600:' >>/etc/group
